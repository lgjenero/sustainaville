/// One player turn in a meeting: the player's words or chip become a move,
/// the sim resolves it, and the character's reply is written, streamed and
/// stored beside the save. The sim never sees the AI's words.
library;

import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../ai/llm_client.dart';
import '../ai/llm_provider.dart';
import '../dialogue/classifier.dart';
import '../dialogue/debate_menu.dart';
import '../dialogue/move_menu.dart';
import '../dialogue/reply_facts.dart';
import '../dialogue/reply_prompt.dart';
import '../dialogue/spoken_part.dart';
import '../sim/content/content.dart';
import '../sim/model/action.dart';
import '../sim/model/career.dart';
import '../sim/model/move.dart';
import '../sim/rules/meeting.dart';
import '../voice/character_voice.dart';
import '../voice/speakable.dart';
import '../voice/voice_provider.dart';
import 'ai_status.dart';
import 'dialogue_store.dart';
import 'providers.dart';
import 'turn_gate.dart';

part 'meeting_turn.g.dart';

/// The meeting turn runner of the session, on the shared model.
@Riverpod(keepAlive: true)
Future<MeetingTurn> meetingTurn(Ref ref) async {
  final content = await ref.watch(contentPackProvider.future);
  final turn = MeetingTurn(
    llm: ref.watch(gemmaLlmProvider),
    content: content,
    career: ref.watch(careerProvider.notifier),
    dialogue: ref.watch(dialogueProvider.notifier),
    aiStatus: () => ref.read(aiStatusProvider),
    onModelFailed: () =>
        ref.read(aiStatusProvider.notifier).set(AiStatus.failed),
    speech: _VoiceSpeech(ref.watch(voiceProvider.notifier), content),
    turns: ref.watch(turnGateProvider),
  );
  ref.onDispose(turn.dispose);
  return turn;
}

/// Where a meeting's lines are said aloud.
abstract interface class MeetingSpeech {
  /// Says [sentence] in [speaker]'s voice, after anything already queued.
  void say(String sentence, SimCharacter speaker);

  /// Silences speech at once.
  void stop();
}

/// Meeting lines in the characters' voices; stage directions are not read.
class _VoiceSpeech implements MeetingSpeech {
  _VoiceSpeech(this.voice, this.content);
  final Voice voice;
  final ContentPack content;

  @override
  void say(String sentence, SimCharacter speaker) {
    final text = speakable(sentence);
    if (text != null) voice.say(text, voiceFor(speaker, content));
  }

  @override
  void stop() => unawaited(voice.stop());
}

/// What a spoken or typed turn came to.
class TurnOutcome {
  const TurnOutcome({
    this.understood,
    this.suggestions = const [],
    this.distress = false,
    this.line,
  });

  /// The move made, or null when nothing was dispatched.
  final Move? understood;

  /// "Did you mean…?" moves when nothing was dispatched.
  final List<Move> suggestions;

  /// The player's words suggested distress: show the help text.
  final bool distress;

  /// The character's line for the exchange: the AI's when it finished, else
  /// the hand-written one. Null when nothing was dispatched.
  final String? line;
}

/// Runs meeting turns against the career. One reply is in flight at a time:
/// a new turn, or [cancel], stops the previous one.
class MeetingTurn {
  MeetingTurn({
    required this.llm,
    required this.content,
    required this.career,
    required this.dialogue,
    required this.aiStatus,
    void Function()? onModelFailed,
    this.speech,
    TurnGate? turns,
  }) : turns = turns ?? TurnGate(),
       _health = _EngineHealth(onModelFailed);

  final LlmClient llm;
  final ContentPack content;
  final CareerNotifier career;
  final DialogueNotifier dialogue;
  final AiStatus Function() aiStatus;

  /// Says each line on [sentences] aloud; silenced by [cancel].
  final MeetingSpeech? speech;

  /// Busy while a turn runs, so background model work waits.
  final TurnGate turns;

  /// Engine failures in a row; gives the model up (onModelFailed) after
  /// two, so the game drops to no-model mode.
  final _EngineHealth _health;

  final _sentences = StreamController<String>.broadcast();
  _Cancellation? _inFlight;

  /// Each line as it may be said and shown: accepted reply sentences as they
  /// stream, or the hand-written line whole. Each is also said aloud through
  /// [speech].
  Stream<String> get sentences => _sentences.stream;

  /// The player's own words: classified, checked against the current state,
  /// dispatched, replied to. Unclear words and distress dispatch nothing,
  /// and neither does a turn cancelled before its move is dispatched.
  Future<TurnOutcome> say(String utterance) =>
      _watchingMemory(() => _say(utterance));

  Future<TurnOutcome> _say(String utterance) async {
    if (aiStatus() != AiStatus.ready) throw StateError('AI not ready');
    final token = _begin();
    final generation = career.generation;
    final current = await career.loaded;
    if (current == null || current.meeting == null) {
      throw StateError('No open meeting');
    }
    final understanding = await understand(
      _CancellableLlm(llm, token, _health),
      current,
      content,
      utterance,
    );
    if (token.cancelled) return const TurnOutcome();
    final Move move;
    switch (understanding) {
      case Unclear(:final suggestions, :final distress):
        return TurnOutcome(suggestions: suggestions, distress: distress);
      case OutOfLineSpeech():
        move = const Move.outOfLine();
      case Understood(move: final m):
        move = m;
    }
    // The turn may have been cancelled, or the state moved on, while the
    // model was classifying; checked in the career's queue.
    final result = await career.dispatchWithResult(
      PlayerAction.move(move),
      precondition: (s) =>
          !token.cancelled &&
          career.generation == generation &&
          s.meeting != null &&
          legalMoves(s, content).contains(move),
    );
    if (result == null) {
      if (token.cancelled) return const TurnOutcome();
      final now = await career.loaded;
      return TurnOutcome(
        suggestions: now?.meeting == null
            ? const []
            : [
                for (final item in buildMoveMenu(
                  now!,
                  content,
                ).take(maxSuggestions))
                  item.move,
              ],
      );
    }
    final line = await _reply(
      result.$1,
      result.$2,
      token,
      generation,
      utterance: utterance.trim(),
    );
    return TurnOutcome(understood: move, line: line);
  }

  /// The player's spoken answer in the debate: classified
  /// ([understandDebate]) and dispatched as the answer to the question it
  /// was said to. Nothing is dispatched when it came to no move, the turn
  /// was cancelled, or the debate has moved on; the result's move is then
  /// null. The moderator's and rival's lines stay hand-written.
  Future<DebateHeard> debate(String utterance) =>
      _watchingMemory(() => _debate(utterance));

  Future<DebateHeard> _debate(String utterance) async {
    if (aiStatus() != AiStatus.ready) throw StateError('AI not ready');
    final token = _begin();
    final generation = career.generation;
    final current = await career.loaded;
    final d = current?.debate;
    if (current == null || current.phase != WeekPhase.debate || d == null) {
      throw StateError('No debate under way');
    }
    final question = content.debate
        .firstWhere((q) => q.id == d.questionIds[d.index])
        .text;
    final heard = await understandDebate(
      _CancellableLlm(llm, token, _health),
      utterance,
      question: question,
    );
    final move = heard.move;
    if (token.cancelled) return const DebateHeard();
    if (identical(_inFlight, token)) _inFlight = null;
    if (move == null) return heard;
    final result = await career.dispatchWithResult(
      PlayerAction.debate(move),
      precondition: (s) =>
          !token.cancelled &&
          career.generation == generation &&
          s.phase == WeekPhase.debate &&
          s.debate?.index == d.index,
    );
    return result == null ? const DebateHeard() : heard;
  }

  /// A chip: dispatched as is, then replied to like [say]. With the model
  /// not ready, the hand-written line is said. Ignored when the career it
  /// was tapped in has since been replaced.
  Future<void> chip(Move m) => _watchingMemory(() => _chip(m));

  Future<void> _chip(Move m) async {
    final token = _begin();
    final generation = career.generation;
    final result = await career.dispatchWithResult(
      PlayerAction.move(m),
      precondition: (_) => career.generation == generation,
    );
    if (result == null) return;
    await _reply(result.$1, result.$2, token, generation);
  }

  /// Runs [turn] through [turns], then in debug builds logs the process's
  /// memory: each model call has been seen to grow it by tens of megabytes.
  Future<T> _watchingMemory<T>(Future<T> Function() turn) async {
    try {
      return await turns.run(turn);
    } finally {
      assert(() {
        log(
          'after turn: RSS ${ProcessInfo.currentRss ~/ (1024 * 1024)} MB',
          name: 'MeetingTurn',
        );
        return true;
      }());
    }
  }

  /// Cancels the turn in flight and starts a new one.
  _Cancellation _begin() {
    cancel();
    return _inFlight = _Cancellation();
  }

  /// Stops the turn in flight and silences the voice. A spoken move not yet
  /// dispatched is dropped; a reply being written stops, and nothing is
  /// stored for it.
  void cancel() {
    _inFlight?.cancel();
    _inFlight = null;
    speech?.stop();
  }

  void dispose() {
    cancel();
    _sentences.close();
  }

  /// Says and stores the line for the first exchange [after] gained over
  /// [before], and stores the player's [utterance] for it; a closing line
  /// after it stays hand-written and only its speech is said. Returns the line
  /// to show, or null when the move produced no exchange.
  Future<String?> _reply(
    CareerState before,
    CareerState after,
    _Cancellation token,
    int generation, {
    String? utterance,
  }) async {
    final open = before.meeting!;
    final earlier = open.transcript;
    // A move that ends the meeting leaves its transcript in lastMeeting.
    final meeting = after.meeting ?? after.lastMeeting;
    if (meeting == null ||
        meeting.characterId != open.characterId ||
        meeting.transcript.length <= earlier.length) {
      return null;
    }
    final index = earlier.length;
    final ex = meeting.transcript[index];
    final key = exchangeKey(open.ordinal, index);
    final speaker = before.characters.firstWhere(
      (c) => c.id == open.characterId,
    );

    // The player's words belong to the move, now applied: kept even if the
    // reply is cut off, so the transcript still shows "You: <words>".
    if (utterance != null) {
      await dialogue.put({
        playerWordsKey(key): utterance,
      }, generation: generation);
    }
    // A closing exchange (patience ran out) is shown from the transcript;
    // its speech is said after the reply.
    final closing = meeting.transcript.length > index + 1
        ? meeting.transcript[index + 1]
        : null;
    void sayClosing() {
      if (closing == null || token.cancelled) return;
      final said = spokenPart(closing.line, speaker.name);
      if (said != null) speech?.say(said, speaker);
    }

    if (token.cancelled) return ex.line;
    if (aiStatus() != AiStatus.ready) {
      _emit(ex.line, speaker, handWritten: true);
      sayClosing();
      return ex.line;
    }
    final line = await writeReply(
      _CancellableLlm(llm, token, _health),
      buildReplyFacts(before, after, content, ex),
      earlier,
      // The reply falls back to the hand-written line (the gist) whole.
      onSentence: (s) {
        if (!token.cancelled) _emit(s, speaker, handWritten: s == ex.line);
      },
    );
    if (token.cancelled) return ex.line;
    sayClosing();
    if (identical(_inFlight, token)) _inFlight = null;
    await dialogue.put({key: line}, generation: generation);
    return line;
  }

  /// Shows [line] and says it; of a [handWritten] line only its speech is
  /// said ("{name} nods. 'Fine.'" says "Fine."), and narration alone is not.
  void _emit(String line, SimCharacter speaker, {bool handWritten = false}) {
    if (_sentences.isClosed) return;
    _sentences.add(line);
    final said = handWritten ? spokenPart(line, speaker.name) : line;
    if (said != null) speech?.say(said, speaker);
  }
}

/// Consecutive engine failures (crashes, not unusable answers); at
/// [_EngineHealth.limit] the model is given up for the session.
class _EngineHealth {
  _EngineHealth(this.onGiveUp);
  static const limit = 2;
  final void Function()? onGiveUp;
  int _failures = 0;

  void worked() => _failures = 0;

  void failed() {
    if (++_failures == limit) onGiveUp?.call();
  }
}

class _Cancellation {
  bool cancelled = false;
  final _onCancel = <void Function()>[];

  void cancel() {
    if (cancelled) return;
    cancelled = true;
    for (final f in _onCancel) {
      f();
    }
    _onCancel.clear();
  }
}

/// [inner], cut off when [token] is cancelled: a streaming reply's
/// subscription is cancelled (closing the model's session) and the stream
/// ends at once.
class _CancellableLlm implements StreamingLlmClient {
  _CancellableLlm(this.inner, this.token, this.health);
  final LlmClient inner;
  final _Cancellation token;
  final _EngineHealth health;

  /// Reports [error] to [health] unless it is the model's answer being
  /// unusable ([LlmException]) or comes after cancellation.
  void _failed(Object error) {
    if (error is! LlmException && !token.cancelled) health.failed();
  }

  @override
  Future<String> generate(LlmRequest request) async {
    if (token.cancelled) throw const LlmException('cancelled');
    try {
      final text = await inner.generate(request);
      health.worked();
      return text;
    } on Object catch (e) {
      _failed(e);
      rethrow;
    }
  }

  @override
  Stream<String> generateStream(LlmRequest request) {
    late final StreamController<String> out;
    StreamSubscription<String>? sub;
    void stop() {
      sub?.cancel();
      if (!out.isClosed) out.close();
    }

    out = StreamController<String>(
      onListen: () {
        if (token.cancelled) return stop();
        var erred = false;
        sub = streamReply(inner, request).listen(
          out.add,
          onError: (Object e, StackTrace s) {
            erred = true;
            _failed(e);
            out.addError(e, s);
          },
          onDone: () {
            if (!erred && !token.cancelled) health.worked();
            if (!out.isClosed) out.close();
          },
        );
        token._onCancel.add(stop);
      },
      onPause: () => sub?.pause(),
      onResume: () => sub?.resume(),
      onCancel: () => sub?.cancel(),
    );
    return out.stream;
  }
}
