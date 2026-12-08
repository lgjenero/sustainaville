/// Run-start flavour in the background: re-voiced bios for the council and
/// reworded news at the recap, stored beside the save. Pure decoration, and
/// never in a meeting's way: it runs only while the model is ready, one
/// item at a time, never while a meeting is open, a meeting turn is in
/// flight or the app is hidden, and gives up its call the moment a meeting
/// opens, a turn starts or the app is hidden.
library;

import 'dart:async';
import 'dart:collection';

import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../ai/llm_client.dart';
import '../ai/llm_provider.dart';
import '../dialogue/flavour.dart';
import '../dialogue/narration.dart';
import '../sim/content/content.dart';
import '../sim/model/career.dart';
import 'ai_status.dart';
import 'dialogue_store.dart';
import 'providers.dart';
import 'turn_gate.dart';

part 'flavour_runner.g.dart';

/// The model flavour runs on: the shared one (replaced in tests).
@Riverpod(keepAlive: true)
LlmClient flavourLlm(Ref ref) => ref.watch(gemmaLlmProvider);

/// The session's flavour runner, kept in step with the career and the
/// model. Started by the app beside the model's bootstrap.
@Riverpod(keepAlive: true)
Future<FlavourRunner> flavourRunner(Ref ref) async {
  final content = await ref.watch(contentPackProvider.future);
  final runner = FlavourRunner(
    llm: ref.watch(flavourLlmProvider),
    content: content,
    career: ref.watch(careerProvider.notifier),
    dialogue: ref.watch(dialogueProvider.notifier),
    aiStatus: () => ref.read(aiStatusProvider),
    turns: ref.watch(turnGateProvider),
  );
  // Hidden, the app leaves the model alone; shown, flavour picks up.
  final lifecycle = AppLifecycleListener(
    onHide: runner.pause,
    onShow: runner.resume,
  );
  ref
    ..listen(careerProvider, (_, _) => unawaited(runner.sync()))
    ..listen(aiStatusProvider, (_, _) => unawaited(runner.sync()))
    ..onDispose(() {
      lifecycle.dispose();
      runner.stop();
    });
  unawaited(runner.sync());
  return runner;
}

/// Whether flavour re-voices [ch]'s bio: the people the player deals with
/// (the bio heads a meeting). Councillors always; from tier 2 the journalist
/// and the donors (old colleagues among them); at tier 3 the media owners.
/// Never the retired, the player, the chief or the moderator.
bool _revoiced(CareerState s, SimCharacter ch) => switch (ch.role) {
  'councillor' || 'media' => true,
  'donor' => s.tier >= 2,
  _ => s.tier >= 2 && ch.id == s.journalistId && ch.role != 'retired',
};

/// One piece of flavour: what to ask, and what to store under [key].
class _Job {
  _Job(this.key, this.generation, this.epoch, this.write);
  final String key;
  final int generation;
  final int epoch;

  /// The text to store, or null when the model's answer fell back.
  final Future<String?> Function(LlmClient llm) write;
}

/// Queues and runs flavour for the active career.
class FlavourRunner {
  FlavourRunner({
    required this.llm,
    required this.content,
    required this.career,
    required this.dialogue,
    required this.aiStatus,
    required this.turns,
  });

  final LlmClient llm;
  final ContentPack content;
  final CareerNotifier career;
  final DialogueNotifier dialogue;
  final AiStatus Function() aiStatus;
  final TurnGate turns;

  final _queue = Queue<_Job>();

  /// Keys queued or tried for the career of [_generation].
  final _tried = <String>{};
  int? _generation;

  /// Bumped by [stop]: jobs from before it are dropped.
  int _epoch = 0;
  bool _pumping = false;
  bool _paused = false;
  Completer<void>? _yield;

  /// Brings the queue in step with the career: stops on a new, abandoned or
  /// ended career; while the model is ready, queues the bios ([_revoiced])
  /// with none stored and, at the recap, the week's news, to run once no
  /// meeting is open (an open meeting gives up the call in flight). Call
  /// on every career or model change.
  Future<void> sync() async {
    final generation = career.generation;
    final CareerState? s;
    final DialogueStore store;
    try {
      s = await career.loaded;
      store = await dialogue.loaded;
    } on Object {
      return;
    }
    if (career.generation != generation) return;
    final live = s != null && s.ending == null;
    if (!live || generation != _generation) {
      stop();
      _generation = generation;
    }
    if (!live || aiStatus() != AiStatus.ready) return;

    for (final ch in s.characters) {
      if (!_revoiced(s, ch)) continue;
      final key = bioKey(ch.id);
      if (store[key] != null) continue;
      final archetype = content.archetype(ch.archetypeId);
      Future<String?> write(LlmClient llm) async {
        final bio = await revoiceBio(llm, ch, archetype);
        return bio == ch.bio ? null : bio;
      }

      // A promotion that gives them a new role drops their bio: tried again
      // in the new role.
      _add(key, generation, write, tried: '$key:${ch.role}:${ch.archetypeId}');
    }
    final eventId = s.currentEventId;
    if (s.phase == WeekPhase.recap && eventId != null) {
      final key = newsKey(s.week, eventId, tier: s.tier);
      final text = content.event(eventId).text;
      if (store[key] == null) {
        _add(key, generation, (llm) async {
          final news = await rewordNews(llm, text, const {});
          return news == text ? null : news;
        });
      }
    }
    if (s.meeting != null) {
      _yieldNow();
      return;
    }
    unawaited(_pump());
  }

  /// Queues [write] for [key] unless [tried] (default [key]) was queued
  /// before for this career.
  void _add(
    String key,
    int generation,
    Future<String?> Function(LlmClient) write, {
    String? tried,
  }) {
    if (_tried.add(tried ?? key)) {
      _queue.add(_Job(key, generation, _epoch, write));
    }
  }

  /// Drops the queue and gives up the call in flight; nothing more is
  /// stored for it.
  void stop() {
    _epoch++;
    _queue.clear();
    _tried.clear();
    _yieldNow();
  }

  /// Gives up the call in flight (asked again on [resume]) and starts
  /// nothing until [resume]: the app is hidden, and the model's memory and
  /// battery are the player's when they come back.
  void pause() {
    _paused = true;
    _yieldNow();
  }

  /// Picks up where [pause] left off.
  void resume() {
    if (!_paused) return;
    _paused = false;
    unawaited(sync());
  }

  void _yieldNow() {
    final y = _yield;
    if (y != null && !y.isCompleted) y.complete();
  }

  Future<void> _pump() async {
    if (_pumping) return;
    _pumping = true;
    try {
      while (_queue.isNotEmpty) {
        if (_paused || aiStatus() != AiStatus.ready) return;
        // A meeting is the player's time with the model; [sync] starts
        // again once it closes.
        if ((await career.loaded)?.meeting != null) return;
        if (turns.busy) {
          await turns.idle;
          continue;
        }
        final job = _queue.removeFirst();
        if (job.epoch != _epoch || job.generation != career.generation) {
          continue;
        }
        final yielded = _yield = Completer<void>();
        final sub = turns.started.listen((_) => _yieldNow());
        final String? text;
        try {
          text = await job.write(_YieldingLlm(llm, yielded.future));
        } finally {
          await sub.cancel();
          _yield = null;
        }
        if (yielded.isCompleted) {
          // A meeting opened, a turn started or the app was hidden (asked
          // again once it is over), or [stop] ran.
          if (job.epoch == _epoch) _queue.addFirst(job);
          continue;
        }
        if (text != null) {
          await dialogue.put({job.key: text}, generation: job.generation);
        }
      }
    } finally {
      _pumping = false;
    }
  }
}

/// [inner], whose answer is cut off once [stop] completes: a streaming
/// answer's subscription is cancelled (the model stops writing) and the
/// stream ends at once.
class _YieldingLlm implements StreamingLlmClient {
  _YieldingLlm(this.inner, this.stop);
  final LlmClient inner;
  final Future<void> stop;

  @override
  Future<String> generate(LlmRequest request) => Future.any([
    inner.generate(request),
    stop.then((_) => throw const LlmException('yielded')),
  ]);

  @override
  Stream<String> generateStream(LlmRequest request) {
    late final StreamController<String> out;
    StreamSubscription<String>? sub;
    out = StreamController<String>(
      onListen: () {
        sub = streamReply(
          inner,
          request,
        ).listen(out.add, onError: out.addError, onDone: out.close);
        stop.then((_) {
          sub?.cancel();
          if (!out.isClosed) out.close();
        });
      },
      onPause: () => sub?.pause(),
      onResume: () => sub?.resume(),
      onCancel: () => sub?.cancel(),
    );
    return out.stream;
  }
}
