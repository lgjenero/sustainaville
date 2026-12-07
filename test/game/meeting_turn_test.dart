import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/dialogue/move_menu.dart';
import 'package:sustainaville/game/ai_status.dart';
import 'package:sustainaville/game/meeting_turn.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';

import '../sim/fixture.dart';

const _reply = 'That does speak to me, Councillor.';

/// Answers each request with the next reply of [script]; a reply may be a
/// function, run when the request arrives. Fails once the script runs out.
class _ScriptedLlm implements LlmClient {
  _ScriptedLlm([this.script = const []]);
  final List<Object> script;
  final requests = <LlmRequest>[];

  @override
  Future<String> generate(LlmRequest request) async {
    requests.add(request);
    if (requests.length > script.length) {
      throw const LlmException('script exhausted');
    }
    final next = script[requests.length - 1];
    return next is Future<String> Function() ? next() : next as String;
  }
}

/// Classifies by [classification]; streams the reply's first sentence,
/// then holds the stream open until it is cancelled.
class _HangingLlm implements StreamingLlmClient {
  _HangingLlm(this.classification);
  final String classification;
  bool streamCancelled = false;

  @override
  Future<String> generate(LlmRequest request) async => classification;

  @override
  Stream<String> generateStream(LlmRequest request) {
    late final StreamController<String> controller;
    controller = StreamController<String>(
      onListen: () => controller.add('{"reply": "$_reply '),
      onCancel: () => streamCancelled = true,
    );
    return controller.stream;
  }
}

String _choice(int n) => jsonEncode({'choice': n, 'alt': 0});

String _replyJson(String text) => jsonEncode({'reply': text});

ProviderContainer _container(MemorySaveStore store, ContentPack pack) =>
    ProviderContainer(
      overrides: [
        contentPackProvider.overrideWith((ref) async => pack),
        saveRepositoryProvider.overrideWith(
          (ref) async => SaveRepository(store),
        ),
      ],
    );

MeetingTurn _turn(ProviderContainer c, LlmClient llm, ContentPack pack) =>
    MeetingTurn(
      llm: llm,
      content: pack,
      career: c.read(careerProvider.notifier),
      dialogue: c.read(dialogueProvider.notifier),
      aiStatus: () => c.read(aiStatusProvider),
    );

/// A new career with a meeting open with the first council member offered.
Future<CareerState> _openMeeting(ProviderContainer c, ContentPack pack) async {
  await c.read(careerProvider.future);
  await c.read(dialogueProvider.future);
  final n = c.read(careerProvider.notifier);
  await n.newCareer(seed: 3);
  await n.dispatch(const PlayerAction.startWeek());
  final meet = legalActions(
    c.read(careerProvider).requireValue!,
    pack,
  ).whereType<Meet>().first;
  await n.dispatch(meet);
  return c.read(careerProvider).requireValue!;
}

int _menuNumber(CareerState s, ContentPack pack, Move m) =>
    buildMoveMenu(s, pack).firstWhere((i) => i.move == m).n;

/// The first exchange of the meeting opened in [before], wherever it is now.
Exchange _firstExchange(CareerState after) =>
    (after.meeting ?? after.lastMeeting)!.transcript.first;

void main() {
  final pack = loadFixturePack();

  test('typed appeal dispatches appeal and stores the reply', () async {
    final store = MemorySaveStore();
    final c = _container(store, pack);
    addTearDown(c.dispose);
    final before = await _openMeeting(c, pack);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    final llm = _ScriptedLlm([
      _choice(_menuNumber(before, pack, const Move.appeal())),
      _replyJson(_reply),
    ]);
    final turn = _turn(c, llm, pack);
    addTearDown(turn.dispose);
    final said = <String>[];
    turn.sentences.listen(said.add);

    const words = 'This bill is exactly what you care about';
    final outcome = await turn.say(words);

    expect(outcome.understood, const Move.appeal());
    expect(outcome.line, _reply);
    final after = c.read(careerProvider).requireValue!;
    expect(_firstExchange(after).move, const Move.appeal());
    final key = 'w${before.week}:${before.meeting!.characterId}:0';
    final dialogue = c.read(dialogueProvider).requireValue;
    expect(dialogue[key], _reply);
    expect(dialogue['you:$key'], words);
    expect(dialogue.displayLine(_firstExchange(after), key), _reply);
    expect(said, [_reply]);
    final saved = jsonDecode(store.files['dialogue.json']!) as Map;
    expect(saved[key], _reply);
  });

  test('unclear speech dispatches nothing and returns suggestions', () async {
    final store = MemorySaveStore();
    final c = _container(store, pack);
    addTearDown(c.dispose);
    final before = await _openMeeting(c, pack);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    final llm = _ScriptedLlm([_choice(0)]);
    final turn = _turn(c, llm, pack);
    addTearDown(turn.dispose);

    final outcome = await turn.say('What about the weather on the moon');

    expect(outcome.understood, isNull);
    expect(outcome.suggestions, isNotEmpty);
    expect(outcome.line, isNull);
    expect(c.read(careerProvider).requireValue, before);
    expect(llm.requests, hasLength(1));
    expect(store.files.containsKey('dialogue.json'), isFalse);
  });

  test('stale classification dispatches nothing', () async {
    final store = MemorySaveStore();
    final c = _container(store, pack);
    addTearDown(c.dispose);
    final before = await _openMeeting(c, pack);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    final n = c.read(careerProvider.notifier);
    // The meeting closes while the model is classifying.
    final llm = _ScriptedLlm([
      () async {
        await n.dispatch(const PlayerAction.move(Move.leave()));
        return _choice(_menuNumber(before, pack, const Move.appeal()));
      },
    ]);
    final turn = _turn(c, llm, pack);
    addTearDown(turn.dispose);
    final left = reduce(before, pack, const PlayerAction.move(Move.leave()));

    final outcome = await turn.say('This bill is what you care about');

    expect(outcome.understood, isNull);
    expect(outcome.suggestions, isEmpty);
    expect(c.read(careerProvider).requireValue, left);
    expect(llm.requests, hasLength(1));
  });

  test('resume after interrupted reply shows a whole line', () async {
    final store = MemorySaveStore();
    final c1 = _container(store, pack);
    final before = await _openMeeting(c1, pack);
    c1.read(aiStatusProvider.notifier).set(AiStatus.ready);
    final llm = _HangingLlm(
      _choice(_menuNumber(before, pack, const Move.appeal())),
    );
    final turn = _turn(c1, llm, pack);
    final said = <String>[];
    turn.sentences.listen((s) {
      said.add(s);
      turn.cancel(); // The player leaves mid-reply.
    });

    await turn.say('This bill is exactly what you care about');

    expect(said, [_reply]);
    expect(llm.streamCancelled, isTrue);
    final after = c1.read(careerProvider).requireValue!;
    turn.dispose();
    c1.dispose();

    final c2 = _container(store, pack);
    addTearDown(c2.dispose);
    expect(await c2.read(careerProvider.future), after);
    final key = 'w${before.week}:${before.meeting!.characterId}:0';
    final dialogue = await c2.read(dialogueProvider.future);
    expect(dialogue[key], isNull);
    expect(dialogue['you:$key'], isNull);
    final ex = _firstExchange(after);
    expect(dialogue.displayLine(ex, key), ex.line);
  });

  test('chip with model off uses the hand-written line', () async {
    final store = MemorySaveStore();
    final c = _container(store, pack);
    addTearDown(c.dispose);
    final before = await _openMeeting(c, pack);
    expect(c.read(aiStatusProvider), AiStatus.off);
    final llm = _ScriptedLlm();
    final turn = _turn(c, llm, pack);
    addTearDown(turn.dispose);
    final said = <String>[];
    turn.sentences.listen(said.add);

    await expectLater(turn.say('hello'), throwsA(isA<StateError>()));
    await turn.chip(const Move.appeal());

    expect(llm.requests, isEmpty);
    final after = c.read(careerProvider).requireValue!;
    final ex = _firstExchange(after);
    expect(ex.move, const Move.appeal());
    expect(said, [ex.line]);
    final key = 'w${before.week}:${before.meeting!.characterId}:0';
    final dialogue = c.read(dialogueProvider).requireValue;
    expect(dialogue[key], isNull);
    expect(dialogue.displayLine(ex, key), ex.line);
    expect(store.files.containsKey('dialogue.json'), isFalse);
  });

  test('abandon clears dialogue.json', () async {
    final store = MemorySaveStore();
    final c = _container(store, pack);
    addTearDown(c.dispose);
    await _openMeeting(c, pack);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    final turn = _turn(c, _ScriptedLlm([_replyJson(_reply)]), pack);
    addTearDown(turn.dispose);
    await turn.chip(const Move.appeal());
    expect(store.files.containsKey('dialogue.json'), isTrue);

    await c.read(careerProvider.notifier).abandon();

    expect(store.files.containsKey('dialogue.json'), isFalse);
    expect(store.files.containsKey('career.json'), isFalse);
    expect((await c.read(dialogueProvider.future)).lines, isEmpty);
  });

  test('ending clears dialogue.json', () async {
    final store = MemorySaveStore();
    final c = _container(store, pack);
    addTearDown(c.dispose);
    await _openMeeting(c, pack);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    final turn = _turn(c, _ScriptedLlm([_replyJson(_reply)]), pack);
    addTearDown(turn.dispose);
    await turn.chip(const Move.appeal());
    expect(store.files.containsKey('dialogue.json'), isTrue);

    final n = c.read(careerProvider.notifier);
    var steps = 0;
    while (c.read(careerProvider).requireValue!.ending == null) {
      if (++steps > 500) fail('career did not end within 500 steps');
      final acts = legalActions(c.read(careerProvider).requireValue!, pack);
      await n.dispatch(
        acts.firstWhere(
          (a) =>
              a is ToVote ||
              a is CastVote ||
              a is NextWeek ||
              a is HoldElection ||
              a is StartWeek ||
              (a is MakeMove && a.move is MoveLeave),
          orElse: () => acts.first,
        ),
      );
    }

    expect(store.files.containsKey('dialogue.json'), isFalse);
    expect(store.files.containsKey('career.json'), isFalse);
    expect((await c.read(dialogueProvider.future)).lines, isEmpty);
  });
}
