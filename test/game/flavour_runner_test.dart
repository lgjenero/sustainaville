import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/game/ai_status.dart';
import 'package:sustainaville/game/dialogue_store.dart';
import 'package:sustainaville/game/flavour_runner.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/game/turn_gate.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/rules/journalist.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import '../sim/fixture.dart';
import 'tiers.dart';

/// Streams each answer whole once [release] lets it through (open by
/// default); records every request and whether its stream was dropped.
class _FlavourLlm implements StreamingLlmClient {
  final requests = <LlmRequest>[];
  var cancelled = 0;

  /// Holds each answer until completed; null lets answers through at once.
  Completer<void>? gate;

  /// Echoes the request's own text back as the answer, so it passes the
  /// guard.
  String _answer(LlmRequest r) {
    final original = RegExp(r'(?:Original bio|News item): (.*)')
        .firstMatch(r.prompt)!
        .group(1)!;
    final field = r.prompt.contains('Original bio') ? 'bio' : 'news';
    return jsonEncode({field: 'Reworded. $original'});
  }

  @override
  Future<String> generate(LlmRequest request) async {
    requests.add(request);
    await gate?.future;
    return _answer(request);
  }

  @override
  Stream<String> generateStream(LlmRequest request) {
    late final StreamController<String> out;
    out = StreamController<String>(
      onListen: () async {
        requests.add(request);
        await gate?.future;
        if (out.isClosed) return;
        out.add(_answer(request));
        await out.close();
      },
      onCancel: () => cancelled++,
    );
    return out.stream;
  }
}

/// Lets queued async work run.
Future<void> _settle() async {
  for (var i = 0; i < 40; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

ProviderContainer _container(MemorySaveStore store, ContentPack pack) =>
    ProviderContainer(
      overrides: [
        contentPackProvider.overrideWith((ref) async => pack),
        saveRepositoryProvider.overrideWith(
          (ref) async => SaveRepository(store),
        ),
      ],
    );

FlavourRunner _runner(
  ProviderContainer c,
  LlmClient llm,
  ContentPack pack,
  TurnGate turns,
) => FlavourRunner(
  llm: llm,
  content: pack,
  career: c.read(careerProvider.notifier),
  dialogue: c.read(dialogueProvider.notifier),
  aiStatus: () => c.read(aiStatusProvider),
  turns: turns,
);

List<SimCharacter> _councillors(CareerState s) => [
  for (final ch in s.characters)
    if (ch.role == 'councillor') ch,
];

Future<CareerState> _newCareer(ProviderContainer c) async {
  await c.read(careerProvider.future);
  await c.read(dialogueProvider.future);
  await c.read(careerProvider.notifier).newCareer(seed: 3);
  return c.read(careerProvider).requireValue!;
}

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  final pack = loadFixturePack();

  test('re-voiced bios are stored for every councillor', () async {
    final c = _container(MemorySaveStore(), pack);
    addTearDown(c.dispose);
    final s = await _newCareer(c);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    final llm = _FlavourLlm();
    final runner = _runner(c, llm, pack, TurnGate());
    addTearDown(runner.stop);

    await runner.sync();
    await _settle();

    final store = c.read(dialogueProvider).requireValue;
    for (final ch in _councillors(s)) {
      expect(store[bioKey(ch.id)], 'Reworded. ${ch.bio}');
      expect(store.bioOf(ch), 'Reworded. ${ch.bio}');
    }
    expect(llm.requests, hasLength(_councillors(s).length));
  });

  test('flavour waits while the model is not ready', () async {
    final c = _container(MemorySaveStore(), pack);
    addTearDown(c.dispose);
    await _newCareer(c);
    final llm = _FlavourLlm();
    final runner = _runner(c, llm, pack, TurnGate());
    addTearDown(runner.stop);

    await runner.sync();
    await _settle();
    expect(llm.requests, isEmpty);

    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    await runner.sync();
    await _settle();
    expect(llm.requests, isNotEmpty);
  });

  test('flavour waits while a meeting turn is in flight', () async {
    final c = _container(MemorySaveStore(), pack);
    addTearDown(c.dispose);
    final s = await _newCareer(c);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    final llm = _FlavourLlm()..gate = Completer<void>();
    final turns = TurnGate();
    final runner = _runner(c, llm, pack, turns);
    addTearDown(runner.stop);

    // A turn is already running: nothing starts.
    final turnDone = Completer<void>();
    final turn = turns.run(() => turnDone.future);
    expect(turns.busy, isTrue);
    await runner.sync();
    await _settle();
    expect(llm.requests, isEmpty);

    turnDone.complete();
    await turn;
    await _settle();
    expect(llm.requests, hasLength(1));

    // A turn that starts mid-call: the call is dropped at once, and the
    // bio is asked again once the turn is over.
    final second = Completer<void>();
    final running = turns.run(() => second.future);
    await _settle();
    expect(llm.cancelled, 1);
    expect(llm.requests, hasLength(1));
    expect(c.read(dialogueProvider).requireValue.lines, isEmpty);

    llm.gate!.complete();
    second.complete();
    await running;
    await _settle();
    final store = c.read(dialogueProvider).requireValue;
    for (final ch in _councillors(s)) {
      expect(store[bioKey(ch.id)], 'Reworded. ${ch.bio}');
    }
    expect(llm.requests, hasLength(_councillors(s).length + 1));
  });

  test('flavour stops after abandon', () async {
    final store = MemorySaveStore();
    final c = _container(store, pack);
    addTearDown(c.dispose);
    await _newCareer(c);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    final llm = _FlavourLlm()..gate = Completer<void>();
    final runner = _runner(c, llm, pack, TurnGate());
    addTearDown(runner.stop);

    await runner.sync();
    await _settle();
    expect(llm.requests, hasLength(1));

    await c.read(careerProvider.notifier).abandon();
    // The app's listener syncs the runner on every career change.
    await runner.sync();
    llm.gate!.complete();
    await _settle();

    expect(llm.requests, hasLength(1));
    expect(c.read(dialogueProvider).requireValue.lines, isEmpty);
    expect(store.files.containsKey('dialogue.json'), isFalse);
  });

  test('flavour of a replaced career is never stored', () async {
    final c = _container(MemorySaveStore(), pack);
    addTearDown(c.dispose);
    await _newCareer(c);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    final llm = _FlavourLlm()..gate = Completer<void>();
    final runner = _runner(c, llm, pack, TurnGate());
    addTearDown(runner.stop);

    await runner.sync();
    await _settle();
    // A new career starts without the runner being told.
    await c.read(careerProvider.notifier).newCareer(seed: 4);
    llm.gate!.complete();
    await _settle();

    expect(llm.requests, hasLength(1));
    expect(c.read(dialogueProvider).requireValue.lines, isEmpty);
  });

  test('resume re-voices only the bios still missing', () async {
    final s = generateCareer(content: pack, seed: 3);
    final first = _councillors(s).first;
    final store = MemorySaveStore();
    final repo = SaveRepository(store);
    await repo.saveCareer(s);
    await repo.saveDialogue(DialogueStore({bioKey(first.id): 'Already done.'}));
    final c = _container(store, pack);
    addTearDown(c.dispose);
    await c.read(careerProvider.future);
    await c.read(dialogueProvider.future);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    final llm = _FlavourLlm();
    final runner = _runner(c, llm, pack, TurnGate());
    addTearDown(runner.stop);

    await runner.sync();
    await _settle();

    expect(llm.requests, hasLength(_councillors(s).length - 1));
    expect(
      llm.requests.any((r) => r.prompt.contains('${first.name},')),
      isFalse,
    );
    expect(
      c.read(dialogueProvider).requireValue[bioKey(first.id)],
      'Already done.',
    );
  });

  test('scandal headlines are never reworded', () async {
    // A recap with the week's news and a published scandal.
    var s = reduce(
      generateCareer(content: pack, seed: 3),
      pack,
      const PlayerAction.startWeek(),
    );
    final ch = _councillors(s).first;
    s = s.copyWith(
      phase: WeekPhase.recap,
      log: [
        ...s.log,
        LogEntry(
          kind: LogKind.moneyOffered,
          week: s.week,
          characterId: ch.id,
          data: const {'amount': 15},
        ),
        LogEntry(kind: LogKind.scandalPublished, week: s.week),
      ],
    );
    final eventId = s.currentEventId!;
    final store = MemorySaveStore();
    final repo = SaveRepository(store);
    await repo.saveCareer(s);
    await repo.saveDialogue(
      DialogueStore({for (final x in _councillors(s)) bioKey(x.id): x.bio}),
    );
    final c = _container(store, pack);
    addTearDown(c.dispose);
    await c.read(careerProvider.future);
    await c.read(dialogueProvider.future);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    final llm = _FlavourLlm();
    final runner = _runner(c, llm, pack, TurnGate());
    addTearDown(runner.stop);

    await runner.sync();
    await _settle();
    await runner.sync(); // A second look at the same recap asks nothing.
    await _settle();

    final headline = scandalHeadline(s, pack, s.log.last);
    expect(llm.requests, hasLength(1));
    expect(llm.requests.single.prompt, contains(pack.event(eventId).text));
    expect(llm.requests.single.prompt, isNot(contains(headline)));
    final lines = c.read(dialogueProvider).requireValue;
    expect(
      [
        for (final k in lines.lines.keys)
          if (k.startsWith('news:')) k,
      ],
      [newsKey(s.week, eventId)],
    );
    expect(
      lines.newsOf(s.week, pack.event(eventId)),
      'Reworded. ${pack.event(eventId).text}',
    );
  });

  test('news is not reworded before the recap', () async {
    final c = _container(MemorySaveStore(), pack);
    addTearDown(c.dispose);
    final s = await _newCareer(c);
    await c
        .read(careerProvider.notifier)
        .dispatch(const PlayerAction.startWeek());
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    final llm = _FlavourLlm();
    final runner = _runner(c, llm, pack, TurnGate());
    addTearDown(runner.stop);

    await runner.sync();
    await _settle();

    expect(llm.requests, hasLength(_councillors(s).length));
    expect(llm.requests.any((r) => r.prompt.contains('News item')), isFalse);
  });

  test('flavour pauses while a meeting is open', () async {
    final c = _container(MemorySaveStore(), pack);
    addTearDown(c.dispose);
    final s = await _newCareer(c);
    final n = c.read(careerProvider.notifier);
    await n.dispatch(const PlayerAction.startWeek());
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    final llm = _FlavourLlm()..gate = Completer<void>();
    final runner = _runner(c, llm, pack, TurnGate());
    addTearDown(runner.stop);

    await runner.sync();
    await _settle();
    expect(llm.requests, hasLength(1));

    // Opening a meeting gives up the call in flight, and nothing more
    // starts while it is open.
    final meet = legalActions(
      c.read(careerProvider).requireValue!,
      pack,
    ).whereType<Meet>().first;
    await n.dispatch(meet);
    await runner.sync();
    await _settle();
    expect(llm.cancelled, 1);
    llm.gate!.complete();
    await _settle();
    expect(llm.requests, hasLength(1));
    expect(c.read(dialogueProvider).requireValue.lines, isEmpty);

    await n.dispatch(const PlayerAction.move(Move.leave()));
    await runner.sync();
    await _settle();
    final store = c.read(dialogueProvider).requireValue;
    for (final ch in _councillors(s)) {
      expect(store[bioKey(ch.id)], 'Reworded. ${ch.bio}');
    }
  });

  test('flavour pauses while paused and picks up again on resume', () async {
    final c = _container(MemorySaveStore(), pack);
    addTearDown(c.dispose);
    final s = await _newCareer(c);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    final llm = _FlavourLlm()..gate = Completer<void>();
    final runner = _runner(c, llm, pack, TurnGate());
    addTearDown(runner.stop);

    await runner.sync();
    await _settle();
    expect(llm.requests, hasLength(1));

    runner.pause();
    await _settle();
    expect(llm.cancelled, 1, reason: 'the call in flight is given up');
    llm.gate!.complete();
    await runner.sync();
    await _settle();
    expect(llm.requests, hasLength(1), reason: 'nothing starts while paused');
    expect(c.read(dialogueProvider).requireValue.lines, isEmpty);

    runner.resume();
    await _settle();
    final store = c.read(dialogueProvider).requireValue;
    for (final ch in _councillors(s)) {
      expect(store[bioKey(ch.id)], 'Reworded. ${ch.bio}');
    }
  });

  test('the app runner pauses while the app is hidden', () async {
    final llm = _FlavourLlm()..gate = Completer<void>();
    final c = ProviderContainer(
      overrides: [
        contentPackProvider.overrideWith((ref) async => pack),
        saveRepositoryProvider.overrideWith(
          (ref) async => SaveRepository(MemorySaveStore()),
        ),
        flavourLlmProvider.overrideWithValue(llm),
      ],
    );
    addTearDown(c.dispose);
    addTearDown(
      () => binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed),
    );
    final s = await _newCareer(c);
    await c.read(flavourRunnerProvider.future);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    await _settle();
    expect(llm.requests, hasLength(1));

    binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    await _settle();
    expect(llm.cancelled, 1);
    llm.gate!.complete();
    await _settle();
    expect(llm.requests, hasLength(1));

    binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await _settle();
    final store = c.read(dialogueProvider).requireValue;
    for (final ch in _councillors(s)) {
      expect(store[bioKey(ch.id)], 'Reworded. ${ch.bio}');
    }
  });

  test('the app runner queues bios once the model is ready', () async {
    final llm = _FlavourLlm();
    final c = ProviderContainer(
      overrides: [
        contentPackProvider.overrideWith((ref) async => pack),
        saveRepositoryProvider.overrideWith(
          (ref) async => SaveRepository(MemorySaveStore()),
        ),
        flavourLlmProvider.overrideWithValue(llm),
      ],
    );
    addTearDown(c.dispose);
    final s = await _newCareer(c);
    await c.read(flavourRunnerProvider.future);
    await _settle();
    expect(llm.requests, isEmpty, reason: 'the model is not ready yet');

    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    await _settle();

    final store = c.read(dialogueProvider).requireValue;
    for (final ch in _councillors(s)) {
      expect(store[bioKey(ch.id)], 'Reworded. ${ch.bio}');
    }
  });

  test('only characters the player can meet are re-voiced; the re-roled '
      'lose their old bio', () async {
    final store = MemorySaveStore();
    final before = atElection(generateCareer(content: pack, seed: 3), pack);
    await SaveRepository(store).saveCareer(before);
    final c = _container(store, pack);
    addTearDown(c.dispose);
    await c.read(careerProvider.future);
    await c.read(dialogueProvider.future);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    final llm = _FlavourLlm();
    final runner = _runner(c, llm, pack, TurnGate());
    addTearDown(runner.stop);

    // Tier 1: the council's bios.
    await runner.sync();
    await _settle();
    expect(llm.requests, hasLength(_councillors(before).length));
    llm.requests.clear();

    final n = c.read(careerProvider.notifier);
    await n.dispatch(const PlayerAction.holdElection());
    await n.dispatch(const PlayerAction.promote());
    await runner.sync();
    await _settle();

    final after = c.read(careerProvider).requireValue!;
    expect(after.tier, 2);
    final dialogue = c.read(dialogueProvider).requireValue;
    SimCharacter? was(String id) =>
        before.characters.where((x) => x.id == id).firstOrNull;
    final rerolled = [
      for (final ch in after.characters)
        if (ch.role == 'donor' && was(ch.id)?.role == 'councillor') ch,
    ];
    expect(rerolled, isNotEmpty);
    // Asked for: only those the player can meet, new to the council or met
    // from tier 2 (the journalist). The rival's tier-1 bio stands. Donors,
    // old colleagues among them, are never met, so their bios are never
    // shown or paid for; the re-roled lose their stale tier-1 bio.
    final voiced = [
      for (final ch in after.characters)
        if ((was(ch.id) == null && ch.role == 'councillor') ||
            ch.id == after.journalistId)
          ch,
    ];
    expect(llm.requests, hasLength(voiced.length));
    for (final ch in [
      ...voiced,
      after.characters.firstWhere((x) => x.id == after.rivalId),
    ]) {
      expect(dialogue[bioKey(ch.id)], 'Reworded. ${ch.bio}', reason: ch.id);
    }
    for (final ch in after.characters) {
      if (ch.role == 'retired' || ch.role == 'chief' || ch.role == 'donor') {
        expect(dialogue[bioKey(ch.id)], isNull, reason: ch.id);
      }
    }
    expect(after.characters.where((x) => x.role == 'retired'), isNotEmpty);
  });
}
