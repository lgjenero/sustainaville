import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/ai/gemma_llm.dart';
import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/ai/llm_provider.dart';
import 'package:sustainaville/dialogue/input_guard.dart';
import 'package:sustainaville/dialogue/move_menu.dart';
import 'package:sustainaville/game/ai_bootstrap.dart';
import 'package:sustainaville/game/ai_status.dart';
import 'package:sustainaville/game/dialogue_store.dart';
import 'package:sustainaville/game/meeting_turn.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/rules/move_labels.dart';
import 'package:sustainaville/ui/career/career_screen.dart';
import 'package:sustainaville/ui/career/election_view.dart';
import 'package:sustainaville/ui/career/greybox.dart';
import 'package:sustainaville/ui/career/vote_view.dart';
import 'package:sustainaville/ui/preparing/preparing_screen.dart';
import 'package:sustainaville/voice/audio_sink.dart';
import 'package:sustainaville/voice/character_voice.dart';
import 'package:sustainaville/voice/speakable.dart';
import 'package:sustainaville/voice/voice_engine.dart';
import 'package:sustainaville/voice/voice_provider.dart';

import '../helpers/career_helpers.dart';

/// The model, scripted: [classify] answers each classifier request; replies
/// stream from [reply], which the test writes to and closes.
class _FakeGemma extends GemmaLlm {
  _FakeGemma(this.classify);
  final String Function(LlmRequest request) classify;
  StreamController<String> reply = StreamController<String>();
  final classified = <LlmRequest>[];

  @override
  Future<String> generate(LlmRequest request) async {
    classified.add(request);
    return classify(request);
  }

  @override
  Stream<String> generateStream(LlmRequest request) => reply.stream;

  /// Ends the reply. Its done event is only delivered once the real event
  /// loop turns, which fake-async pumps never do, so one real tick is run.
  Future<void> endReply(WidgetTester tester) async {
    unawaited(reply.close());
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await settle(tester);
  }
}

String _choice(int n) => jsonEncode({'choice': n, 'alt': 0});

int _menuNumber(CareerState s, Move m) =>
    buildMoveMenu(s, pack).firstWhere((i) => i.move == m).n;

ProviderContainer _container(
  MemorySaveStore store, {
  required Object Function() llm,
}) => ProviderContainer(
  retry: (_, _) => null,
  overrides: [
    contentPackProvider.overrideWith((ref) async => pack),
    saveRepositoryProvider.overrideWith((ref) async => SaveRepository(store)),
    gemmaLlmProvider.overrideWith((ref) => llm() as GemmaLlm),
  ],
);

Widget _app(ProviderContainer c, Widget home) => UncontrolledProviderScope(
  container: c,
  child: MaterialApp(home: home),
);

/// A saved career with a meeting open with the first character offered.
Future<(MemorySaveStore, CareerState)> _inMeeting() async {
  final (_, s) = await savedCareer([const PlayerAction.startWeek()]);
  final meet = legalActions(s, pack).whereType<Meet>().first;
  return savedCareer([const PlayerAction.startWeek(), meet]);
}

/// A live region (announced as it changes) around [f].
Finder _live(Finder f) => find.ancestor(
  of: f,
  matching: find.byWidgetPredicate(
    (w) => w is Semantics && (w.properties.liveRegion ?? false),
  ),
);

/// Fails every typed turn, as a crashed engine or a bug might.
class _ThrowingTurn extends MeetingTurn {
  _ThrowingTurn(ProviderContainer c)
    : super(
        llm: _FakeGemma((_) => ''),
        content: pack,
        career: c.read(careerProvider.notifier),
        dialogue: c.read(dialogueProvider.notifier),
        aiStatus: () => c.read(aiStatusProvider),
      );

  @override
  Future<TurnOutcome> say(String utterance) async =>
      throw StateError('internal detail');
}

Future<void> _type(WidgetTester tester, String words) async {
  await tester.enterText(find.byKey(const ValueKey('meeting-text')), words);
  await tester.tap(find.byKey(const ValueKey('meeting-send')));
  await tester.pump();
}

/// Synthesises each sentence as its own bytes, recording who said it.
class _Engine implements VoiceEngine {
  final said = <(String, CharacterVoice)>[];

  @override
  Future<Uint8List> synthesize(String sentence, CharacterVoice voice) async {
    said.add((sentence, voice));
    return Uint8List.fromList(utf8.encode(sentence));
  }

  @override
  Future<void> dispose() async {}
}

/// Plays until stopped.
class _Sink implements AudioSink {
  final played = <String>[];
  var stops = 0;
  Completer<void>? _playing;

  @override
  Future<void> play(Uint8List wav) {
    played.add(utf8.decode(wav));
    return (_playing = Completer<void>()).future;
  }

  @override
  Future<void> stop() async {
    stops++;
    if (_playing?.isCompleted == false) _playing!.complete();
  }

  @override
  Future<void> dispose() async {}
}

void main() {
  testWidgets('a meeting line is spoken in the character voice and leaving '
      'the meeting silences it', (tester) async {
    final (store, s) = await _inMeeting();
    final engine = _Engine();
    final sink = _Sink();
    final c = ProviderContainer(
      overrides: [
        contentPackProvider.overrideWith((ref) async => pack),
        saveRepositoryProvider.overrideWith(
          (ref) async => SaveRepository(store),
        ),
        voiceEngineFactoryProvider.overrideWithValue(() async => engine),
        audioSinkFactoryProvider.overrideWithValue(() => sink),
      ],
    );
    addTearDown(c.dispose);
    expect(c.read(aiStatusProvider), AiStatus.off, reason: 'no model needed');

    await tester.pumpWidget(_app(c, const CareerScreen()));
    await settle(tester);
    expect(c.read(voiceProvider), isTrue, reason: 'prepared by the career');

    await tapVisible(tester, find.text('Small talk'));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await settle(tester);

    final now = c.read(careerProvider).requireValue!;
    final ch = now.characters.firstWhere((x) => x.id == s.meeting!.characterId);
    // Stage directions in brackets are shown, not read.
    final line = speakable(now.meeting!.transcript.single.line)!;
    expect(engine.said, [(line, voiceFor(ch, pack))]);
    expect(sink.played, [line]);

    await tapVisible(tester, find.text('Leave'));
    final stopsBefore = sink.stops;
    await tapVisible(tester, find.text('Back to the week'));
    expect(sink.stops, greaterThan(stopsBefore));
  });

  testWidgets("typed message shows the model's reply as subtitle", (
    tester,
  ) async {
    final (store, s) = await _inMeeting();
    final gemma = _FakeGemma(
      (_) => _choice(_menuNumber(s, const Move.appeal())),
    );
    final c = _container(store, llm: () => gemma);
    addTearDown(c.dispose);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);

    await tester.pumpWidget(_app(c, const CareerScreen()));
    await settle(tester);

    expect(find.text('Small talk'), findsOneWidget, reason: 'chips stay');
    const words = 'This bill is exactly what you care about';
    expect(
      tester
          .widget<TextField>(find.byKey(const ValueKey('meeting-text')))
          .decoration!
          .labelText,
      isNotEmpty,
      reason: 'the field is labelled for screen readers',
    );
    await _type(tester, words);
    expect(find.text('thinking…'), findsOneWidget);
    expect(_live(find.text('thinking…')), findsOneWidget);

    await settle(tester);
    gemma.reply.add('{"reply": "That does speak to me, Councillor. ');
    await settle(tester);
    // The first sentence is up while the second is still being written.
    expect(find.text('That does speak to me, Councillor.'), findsOneWidget);
    expect(
      _live(find.text('That does speak to me, Councillor.')),
      findsOneWidget,
    );
    expect(find.text('thinking…'), findsNothing);
    expect(
      tester
          .widget<TextField>(find.byKey(const ValueKey('meeting-text')))
          .enabled,
      isFalse,
      reason: 'input is disabled while a turn is in flight',
    );

    gemma.reply.add('Let me think on it."}');
    await gemma.endReply(tester);

    const line = 'That does speak to me, Councillor. Let me think on it.';
    expect(find.text(line), findsOneWidget);
    expect(find.text('You: $words'), findsOneWidget);
    final ex = c.read(careerProvider).requireValue!.meeting!.transcript.single;
    expect(ex.move, const Move.appeal());
    expect(
      find.text(deltaText(ex.deltas, heatAfter: s.resources.heat)),
      findsOneWidget,
    );
    final field = tester.widget<TextField>(
      find.byKey(const ValueKey('meeting-text')),
    );
    expect(field.enabled, isTrue);
    expect(field.focusNode!.hasFocus, isTrue, reason: 'ready for more words');
  });

  testWidgets('unclear shows did-you-mean chips that dispatch on tap', (
    tester,
  ) async {
    final (store, s) = await _inMeeting();
    final gemma = _FakeGemma((_) => _choice(0));
    final c = _container(store, llm: () => gemma);
    addTearDown(c.dispose);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);

    await tester.pumpWidget(_app(c, const CareerScreen()));
    await settle(tester);

    await _type(tester, 'What about the weather on the moon');
    await settle(tester);

    expect(find.text('Did you mean…?'), findsOneWidget);
    final first = buildMoveMenu(s, pack).first.move;
    final suggestion = find.byKey(const ValueKey('suggestion-0'));
    expect(
      find.descendant(
        of: suggestion,
        matching: find.text(moveLabel(first, s, pack)),
      ),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('suggestion-3')), findsNothing);
    expect(c.read(careerProvider).requireValue!.meeting!.transcript, isEmpty);

    gemma.reply.add('{"reply": "Go on then."}');
    await tapVisible(tester, suggestion);
    await gemma.endReply(tester);

    final transcript = c.read(careerProvider).requireValue!.meeting!.transcript;
    expect(transcript.single.move, first);
    expect(find.text('Did you mean…?'), findsNothing);
    expect(find.text('Go on then.'), findsOneWidget);
    expect(gemma.classified, hasLength(1), reason: 'a chip is not classified');
  });

  testWidgets('distress shows the help notice and dispatches nothing', (
    tester,
  ) async {
    final (store, _) = await _inMeeting();
    final gemma = _FakeGemma((_) => fail('distress is not classified'));
    final c = _container(store, llm: () => gemma);
    addTearDown(c.dispose);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);

    await tester.pumpWidget(_app(c, const CareerScreen()));
    await settle(tester);
    final before = c.read(careerProvider).requireValue!;

    await _type(tester, "I don't feel safe at home");
    await settle(tester);

    expect(find.text(distressHelpText), findsOneWidget);
    expect(find.text('Did you mean…?'), findsNothing);
    expect(c.read(careerProvider).requireValue, before);
  });

  testWidgets('load failure falls back to chips', (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final (store, s) = await savedCareer(const []);
    final c = _container(store, llm: () => throw StateError('no model here'));
    addTearDown(c.dispose);

    await c.read(aiBootstrapProvider.future);
    expect(c.read(aiStatusProvider), AiStatus.failed);

    await tester.pumpWidget(
      _app(c, const PreparingScreen(child: CareerScreen())),
    );
    await settle(tester);

    const notice = 'Talking is unavailable on this device; chips still work.';
    expect(find.text(notice), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await settle(tester);

    bool has(String text) => find.text(text).evaluate().isNotEmpty;
    await tapVisible(tester, find.text('Start week'));
    await tapVisible(
      tester,
      find.byKey(ValueKey('meet-${s.characters[1].id}')),
    );
    expect(find.byKey(const ValueKey('meeting-text')), findsNothing);
    await tapVisible(tester, find.text('Small talk'));
    expect(find.text('Trust +5'), findsOneWidget);
    final ex = c.read(careerProvider).requireValue!.meeting!.transcript.single;
    expect(find.text(ex.line), findsOneWidget);
    await tapVisible(tester, find.text('Leave'));
    await tapVisible(tester, find.text('Back to the week'));

    for (var step = 0; step < 40 && !has('Back to the menu'); step++) {
      if (has('Go to the vote')) {
        await tapVisible(tester, find.text('Go to the vote'));
      } else if (has('Start week')) {
        await tapVisible(tester, find.text('Start week'));
      } else if (has('Vote yes')) {
        await tapVisible(tester, find.text('Vote yes'));
        for (var i = 0; i < 8; i++) {
          await tester.pump(RollCallView.step);
        }
      } else if (has('See the recap')) {
        await tapVisible(tester, find.text('See the recap'));
      } else if (has('Next week')) {
        await tapVisible(tester, find.text('Next week'));
      } else if (has('On to election night')) {
        await tapVisible(tester, find.text('On to election night'));
      } else if (has('Count the votes')) {
        await tapVisible(tester, find.text('Count the votes'));
        await tester.pump(ElectionResultView.countUp);
        await settle(tester);
        await tapVisible(tester, find.text('Continue'));
      } else {
        fail('stuck: no known button on screen');
      }
    }

    expect(find.text('Back to the menu'), findsOneWidget);
    expect(find.text(notice), findsNothing, reason: 'shown once a session');
  });

  testWidgets('after a crash mid-load the notice says talking is off this '
      'session', (tester) async {
    final (store, _) = await savedCareer(const []);
    await SaveRepository(
      store,
    ).saveProfile(const Profile(modelLoadInProgress: true));
    final c = _container(store, llm: () => _FakeGemma((_) => ''));
    addTearDown(c.dispose);

    await c.read(aiBootstrapProvider.future);
    await tester.pumpWidget(
      _app(c, const PreparingScreen(child: CareerScreen())),
    );
    await settle(tester);

    expect(find.textContaining('Talking is off this session'), findsOneWidget);
    expect(
      find.text('Talking is unavailable on this device; chips still work.'),
      findsNothing,
    );
    await tester.pump(const Duration(seconds: 5));
    await settle(tester);
  });

  testWidgets('play without talking skips the wait', (tester) async {
    final (store, _) = await savedCareer([const PlayerAction.startWeek()]);
    final c = _container(store, llm: () => _FakeGemma((_) => ''));
    addTearDown(c.dispose);
    c.read(aiStatusProvider.notifier).set(AiStatus.installing);
    c.read(aiInstallProgressProvider.notifier).set(0.4);

    await tester.pumpWidget(
      _app(c, const PreparingScreen(child: CareerScreen())),
    );
    await settle(tester);

    expect(find.text('Preparing your town…'), findsOneWidget);
    expect(
      tester
          .widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator))
          .value,
      0.4,
    );
    expect(find.text('Go to the vote'), findsNothing);

    c.read(aiStatusProvider.notifier).set(AiStatus.loading);
    await settle(tester);
    expect(
      tester
          .widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator))
          .value,
      isNull,
      reason: 'loading has no fraction',
    );

    await tapVisible(tester, find.text('Play without talking'));
    expect(find.text('Preparing your town…'), findsNothing);
    expect(find.text('Go to the vote'), findsOneWidget);
  });

  testWidgets('play without talking is remembered for the session', (
    tester,
  ) async {
    final (store, _) = await savedCareer([const PlayerAction.startWeek()]);
    final c = _container(store, llm: () => _FakeGemma((_) => ''));
    addTearDown(c.dispose);
    c.read(aiStatusProvider.notifier).set(AiStatus.installing);

    await tester.pumpWidget(
      _app(c, const PreparingScreen(child: Text('first visit'))),
    );
    await settle(tester);
    await tapVisible(tester, find.text('Play without talking'));
    expect(find.text('first visit'), findsOneWidget);

    // Back to the menu, then Continue: a new PreparingScreen.
    await tester.pumpWidget(_app(c, const SizedBox()));
    await tester.pumpWidget(
      _app(c, const PreparingScreen(child: Text('continued'))),
    );
    await settle(tester);
    expect(find.text('Preparing your town…'), findsNothing);
    expect(find.text('continued'), findsOneWidget);
  });

  testWidgets('preparing proceeds by itself once the model is ready', (
    tester,
  ) async {
    final (store, _) = await savedCareer([const PlayerAction.startWeek()]);
    final c = _container(store, llm: () => _FakeGemma((_) => ''));
    addTearDown(c.dispose);
    c.read(aiStatusProvider.notifier).set(AiStatus.loading);

    await tester.pumpWidget(
      _app(c, const PreparingScreen(child: CareerScreen())),
    );
    await settle(tester);
    expect(find.text('Preparing your town…'), findsOneWidget);

    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    await settle(tester);
    expect(find.text('Preparing your town…'), findsNothing);
    expect(find.text('Go to the vote'), findsOneWidget);
  });

  testWidgets('the text field appears when the turn runner arrives late', (
    tester,
  ) async {
    final (store, _) = await _inMeeting();
    final late = Completer<MeetingTurn>();
    final c = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        contentPackProvider.overrideWith((ref) async => pack),
        saveRepositoryProvider.overrideWith(
          (ref) async => SaveRepository(store),
        ),
        meetingTurnProvider.overrideWith((ref) => late.future),
      ],
    );
    addTearDown(c.dispose);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);

    await tester.pumpWidget(_app(c, const CareerScreen()));
    await settle(tester);
    expect(find.byKey(const ValueKey('meeting-text')), findsNothing);

    final turn = MeetingTurn(
      llm: _FakeGemma((_) => ''),
      content: pack,
      career: c.read(careerProvider.notifier),
      dialogue: c.read(dialogueProvider.notifier),
      aiStatus: () => c.read(aiStatusProvider),
    );
    addTearDown(turn.dispose);
    late.complete(turn);
    await settle(tester);
    expect(find.byKey(const ValueKey('meeting-text')), findsOneWidget);
  });

  testWidgets('a failed turn shows a friendly notice and keeps the words', (
    tester,
  ) async {
    final (store, _) = await _inMeeting();
    late final ProviderContainer c;
    c = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        contentPackProvider.overrideWith((ref) async => pack),
        saveRepositoryProvider.overrideWith(
          (ref) async => SaveRepository(store),
        ),
        meetingTurnProvider.overrideWith((ref) async => _ThrowingTurn(c)),
      ],
    );
    addTearDown(c.dispose);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);

    await tester.pumpWidget(_app(c, const CareerScreen()));
    await settle(tester);
    const words = 'This bill is exactly what you care about';
    await _type(tester, words);
    await settle(tester);

    expect(find.textContaining('internal detail'), findsNothing);
    expect(
      find.text("That didn't go through. Try again, or use the chips."),
      findsOneWidget,
    );
    expect(
      tester
          .widget<TextField>(find.byKey(const ValueKey('meeting-text')))
          .controller!
          .text,
      words,
    );
  });

  testWidgets('leaving mid-reply stores no reply, keeps the words, and shows '
      'the written line', (
    tester,
  ) async {
    final (store, s) = await _inMeeting();
    final gemma = _FakeGemma(
      (_) => _choice(_menuNumber(s, const Move.appeal())),
    );
    final c = _container(store, llm: () => gemma);
    addTearDown(c.dispose);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);

    await tester.pumpWidget(
      _app(
        c,
        Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const CareerScreen()),
            ),
            child: const Text('Open'),
          ),
        ),
      ),
    );
    await tapVisible(tester, find.text('Open'));
    await _type(tester, 'This bill is exactly what you care about');
    await settle(tester);
    gemma.reply.add('{"reply": "That does speak to me, Councillor. ');
    await settle(tester);
    expect(find.text('That does speak to me, Councillor.'), findsOneWidget);

    // The player leaves the meeting screen mid-reply.
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await settle(tester);
    await gemma.endReply(tester);

    final ex = c.read(careerProvider).requireValue!.meeting!.transcript.single;
    final key = exchangeKey(s.meeting!.ordinal, 0);
    final dialogue = c.read(dialogueProvider).requireValue;
    expect(dialogue[key], isNull);
    expect(
      dialogue[playerWordsKey(key)],
      'This bill is exactly what you care about',
    );

    await tapVisible(tester, find.text('Open'));
    expect(find.text(ex.line), findsOneWidget);
    expect(
      find.text('You: This bill is exactly what you care about'),
      findsOneWidget,
    );
    expect(find.text('That does speak to me, Councillor.'), findsNothing);
  });
}
