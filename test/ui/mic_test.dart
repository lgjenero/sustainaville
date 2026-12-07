import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/ai/gemma_llm.dart';
import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/ai/llm_provider.dart';
import 'package:sustainaville/dialogue/move_menu.dart';
import 'package:sustainaville/game/ai_status.dart';
import 'package:sustainaville/game/meeting_turn.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/listen/listen_provider.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/ui/career/career_screen.dart';
import 'package:sustainaville/voice/character_voice.dart';
import 'package:sustainaville/voice/voice_provider.dart';

import '../helpers/career_helpers.dart';
import '../listen/listen_fakes.dart';

/// The model, scripted: every classification is [classify]; replies stream
/// from [reply], which the test writes to and closes.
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
}

/// The voice: records when it is silenced.
class _Voice extends Voice {
  _Voice(this.log);
  final ListenLog log;

  @override
  bool build() => true;

  @override
  Future<void> prepare() async {}

  @override
  void say(String sentence, CharacterVoice voice) {}

  @override
  Future<void> stop() async => log.events.add('voice stopped');
}

String _choice(int n) => jsonEncode({'choice': n, 'alt': 0});

int _menuNumber(CareerState s, Move m) =>
    buildMoveMenu(s, pack).firstWhere((i) => i.move == m).n;

Future<(MemorySaveStore, CareerState)> _inMeeting() async {
  final (_, s) = await savedCareer([const PlayerAction.startWeek()]);
  final meet = legalActions(s, pack).whereType<Meet>().first;
  return savedCareer([const PlayerAction.startWeek(), meet]);
}

final _mic = find.byKey(const ValueKey('meeting-mic'));
final _field = find.byKey(const ValueKey('meeting-text'));

void main() {
  late ListenLog log;
  late FakeListenEngine engine;
  late FakeMicrophone mic;
  late _FakeGemma gemma;
  var engineFails = false;

  Future<(ProviderContainer, CareerState)> open(
    WidgetTester tester, {
    AiStatus status = AiStatus.ready,
    bool micOn = true,
    bool micDenied = false,
    bool inMeeting = true,
    Override? turn,
  }) async {
    final (store, s) = inMeeting
        ? await _inMeeting()
        : await savedCareer([const PlayerAction.startWeek()]);
    await SaveRepository(store)
        .saveProfile(Profile(micOn: micOn, micDenied: micDenied));
    log = ListenLog();
    engineFails = false;
    engine = FakeListenEngine(log);
    mic = FakeMicrophone(log)..granted = true;
    gemma = _FakeGemma((_) => _choice(_menuNumber(s, const Move.appeal())));
    final c = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        contentPackProvider.overrideWith((ref) async => pack),
        saveRepositoryProvider.overrideWith(
          (ref) async => SaveRepository(store),
        ),
        gemmaLlmProvider.overrideWith((ref) => gemma),
        voiceProvider.overrideWith(() => _Voice(log)),
        listenEngineFactoryProvider.overrideWithValue(() async {
          if (engineFails) throw StateError('no recogniser');
          log.events.add('loaded');
          return engine;
        }),
        microphoneFactoryProvider.overrideWithValue(() => mic),
        ?turn,
      ],
    );
    addTearDown(c.dispose);
    c.read(aiStatusProvider.notifier).set(status);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: c,
        child: const MaterialApp(home: CareerScreen()),
      ),
    );
    await settle(tester);
    return (c, s);
  }

  String fieldText(WidgetTester tester) =>
      tester.widget<TextField>(_field).controller!.text;

  testWidgets('transcript is editable before send', (tester) async {
    await open(tester);
    expect(_mic, findsOneWidget);
    expect(log.events, contains('loaded'), reason: 'preloaded: mic allowed');

    final hold = await tester.startGesture(tester.getCenter(_mic));
    await tester.pump();
    expect(find.byTooltip('Listening… let go to stop'), findsOneWidget);
    mic.say();
    await tester.pump();
    expect(fieldText(tester), 'What');
    mic.say();
    await tester.pump();
    expect(fieldText(tester), 'What would it take');
    expect(gemma.classified, isEmpty, reason: 'nothing sent while held');

    await hold.up();
    await settle(tester);
    expect(log.events, contains('mic off'));
    expect(gemma.classified, isEmpty, reason: 'letting go does not send');
    expect(fieldText(tester), 'What would it take');
    expect(
      tester.widget<TextField>(_field).focusNode!.hasFocus,
      isTrue,
      reason: 'the field is focused for the player to correct',
    );
    expect(find.textContaining('You:'), findsNothing);

    await tester.enterText(_field, 'What would it take, Councillor?');
    await tester.tap(find.byKey(const ValueKey('meeting-send')));
    await settle(tester);
    expect(gemma.classified, hasLength(1));
    expect(
      gemma.classified.single.prompt,
      contains('What would it take, Councillor?'),
    );
    expect(find.text('You: What would it take, Councillor?'), findsOneWidget);
    expect(fieldText(tester), isEmpty);

    unawaited(gemma.reply.close());
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await settle(tester);
  });

  testWidgets("nothing heard says Didn't catch that and sends nothing", (
    tester,
  ) async {
    await open(tester);
    await tester.enterText(_field, 'a draft');
    engine.last = '';
    final hold = await tester.startGesture(tester.getCenter(_mic));
    await tester.pump();
    await hold.up();
    await settle(tester);
    expect(find.text("Didn't catch that"), findsOneWidget);
    expect(gemma.classified, isEmpty);
    expect(fieldText(tester), 'a draft', reason: 'the draft comes back');
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('denied permission falls back to typing', (tester) async {
    await open(tester);
    mic.granted = null;
    mic.answer = false;
    final hold = await tester.startGesture(tester.getCenter(_mic));
    await tester.pump();
    await hold.up();
    await settle(tester);
    expect(
      find.text('Microphone is off — you can type instead.'),
      findsOneWidget,
    );
    expect(_mic, findsNothing, reason: 'hidden once refused');
    expect(_field, findsOneWidget, reason: 'typing still works');
    expect(find.text("Didn't catch that"), findsNothing);
    expect(log.events, isNot(contains('mic on')));
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('holding the mic stops speech and cancels the turn in flight', (
    tester,
  ) async {
    await open(tester);
    await tester.enterText(_field, 'This bill is what you care about');
    await tester.tap(find.byKey(const ValueKey('meeting-send')));
    await settle(tester);
    gemma.reply.add('{"reply": "That does speak to me, Councillor. ');
    await settle(tester);
    expect(find.text('That does speak to me, Councillor.'), findsOneWidget);
    log.events.clear();

    final hold = await tester.startGesture(tester.getCenter(_mic));
    // The stopped reply's end is delivered on a real event-loop turn.
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await settle(tester);
    expect(log.events.first, 'voice stopped');
    expect(log.events, contains('mic on'));
    expect(
      find.text('That does speak to me, Councillor.'),
      findsNothing,
      reason: 'the reply in flight was stopped',
    );
    gemma.reply = StreamController<String>();
    mic.say();
    await tester.pump();
    await hold.up();
    await settle(tester);
    expect(gemma.classified, hasLength(1), reason: 'letting go does not send');
    expect(fieldText(tester), 'What would it take');
    await tester.tap(find.byKey(const ValueKey('meeting-send')));
    await settle(tester);
    expect(gemma.classified, hasLength(2), reason: 'the new words are sent');
    expect(find.text('You: What would it take'), findsOneWidget);

    unawaited(gemma.reply.close());
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await settle(tester);
  });

  testWidgets('the model giving up mid-hold drops the listen quietly', (
    tester,
  ) async {
    final (c, _) = await open(tester);
    final hold = await tester.startGesture(tester.getCenter(_mic));
    await tester.pump();
    mic.say();
    await tester.pump();
    c.read(aiStatusProvider.notifier).set(AiStatus.failed);
    await settle(tester);
    expect(_mic, findsNothing);
    expect(log.events, contains('mic off'));
    expect(c.read(listenProvider).listening, isFalse);
    await hold.up();
    await settle(tester);
    expect(gemma.classified, isEmpty);
    // Past the model's own notice: nothing queued behind it either.
    await tester.pump(const Duration(seconds: 6));
    await settle(tester);
    expect(find.text("Didn't catch that"), findsNothing);
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('no mic until talking is ready, and none with the mic off', (
    tester,
  ) async {
    await open(tester, status: AiStatus.off);
    expect(_mic, findsNothing);
    expect(log.events, isNot(contains('loaded')));
    await tester.pumpWidget(const SizedBox());

    await open(tester, micOn: false);
    expect(_field, findsOneWidget);
    expect(_mic, findsNothing);
    expect(log.events, isNot(contains('loaded')));
  });

  testWidgets('the mic reads as a button to a screen reader', (tester) async {
    final handle = tester.ensureSemantics();
    final (c, _) = await open(tester);
    expect(
      tester.getSemantics(_mic),
      matchesSemantics(
        label: 'Hold to talk',
        isButton: true,
        hasTapAction: true,
        hasEnabledState: true,
        isEnabled: true,
      ),
    );
    // A tap from a screen reader starts listening; a second one stops and
    // leaves the words in the field.
    tester.semantics.tap(find.semantics.byLabel('Hold to talk'));
    await tester.pump();
    expect(c.read(listenProvider).listening, isTrue);
    mic.say();
    await tester.pump();
    tester.semantics.tap(find.semantics.byLabel('Listening… let go to stop'));
    await settle(tester);
    expect(c.read(listenProvider).listening, isFalse);
    expect(gemma.classified, isEmpty);
    expect(fieldText(tester), 'What would it take');
    handle.dispose();
  });

  testWidgets('leaving the meeting while the mic is held stops the mic', (
    tester,
  ) async {
    await open(tester);
    final hold = await tester.startGesture(tester.getCenter(_mic));
    await tester.pump();
    mic.say();
    await tester.pump();
    expect(log.events, isNot(contains('mic off')));

    await tester.pumpWidget(const SizedBox());
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(log.events, contains('mic off'));
    expect(engine.disposed, isTrue, reason: 'left the career screen');
    await hold.up();
    await tester.pump();
    expect(gemma.classified, isEmpty);
  });

  testWidgets('the meeting ending while the mic is held stops the mic', (
    tester,
  ) async {
    final (c, _) = await open(tester);
    final hold = await tester.startGesture(tester.getCenter(_mic));
    await tester.pump();
    mic.say();
    await tester.pump();
    await c
        .read(careerProvider.notifier)
        .dispatch(const PlayerAction.move(Move.leave()));
    await settle(tester);
    expect(find.text('The meeting is over.'), findsOneWidget);
    expect(log.events, contains('mic off'));
    expect(c.read(listenProvider).listening, isFalse);
    await hold.up();
    await settle(tester);
    expect(gemma.classified, isEmpty);
    expect(find.text("Didn't catch that"), findsNothing);
  });

  testWidgets('a first press cut short by the permission prompt says '
      'nothing', (tester) async {
    await open(tester);
    mic.granted = null;
    mic.askGate = Completer<void>();
    final hold = await tester.startGesture(tester.getCenter(_mic));
    await tester.pump();
    // The prompt takes the touch away.
    await hold.cancel();
    await tester.pump();
    mic.askGate!.complete();
    await settle(tester);
    expect(find.text("Didn't catch that"), findsNothing);
    expect(gemma.classified, isEmpty);
    expect(_mic, findsOneWidget, reason: 'allowed: ready for a real press');
  });

  testWidgets('a refusal from an earlier session keeps the mic hidden', (
    tester,
  ) async {
    await open(tester, micDenied: true);
    expect(_field, findsOneWidget);
    expect(_mic, findsNothing);
    expect(log.events, isNot(contains('loaded')));
  });

  testWidgets('only the primary button holds the mic', (tester) async {
    final (c, _) = await open(tester);
    final right = await tester.startGesture(
      tester.getCenter(_mic),
      kind: PointerDeviceKind.mouse,
      buttons: kSecondaryMouseButton,
    );
    await tester.pump();
    expect(c.read(listenProvider).listening, isFalse);
    expect(log.events, isNot(contains('mic on')));
    await right.up();
    await tester.pump();
  });

  testWidgets('the recogniser loads when a meeting opens, not with the '
      'career screen', (tester) async {
    await open(tester, inMeeting: false);
    expect(find.byKey(const ValueKey('meeting-text')), findsNothing);
    expect(log.events, isNot(contains('loaded')));
  });

  testWidgets('a recogniser that cannot load hides the mic for the session', (
    tester,
  ) async {
    await open(tester);
    // Replaced after the preload: the next load fails.
    engineFails = true;
    final c = ProviderScope.containerOf(tester.element(_field));
    c.read(listenProvider.notifier).release();
    await settle(tester);

    final hold = await tester.startGesture(tester.getCenter(_mic));
    await tester.pump();
    await hold.up();
    await settle(tester);
    expect(find.text("Didn't catch that"), findsNothing);
    expect(
      find.text("Listening isn't working here — you can type instead."),
      findsOneWidget,
    );
    expect(_mic, findsNothing, reason: 'hidden for the session');
    expect(_field, findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('a failure pressing the mic is reported, not thrown', (
    tester,
  ) async {
    await open(
      tester,
      turn: meetingTurnProvider.overrideWith((ref) async => _CancelFails(ref)),
    );
    final hold = await tester.startGesture(tester.getCenter(_mic));
    await tester.pump();
    await hold.up();
    await settle(tester);
    expect(tester.takeException(), isNull);
    expect(
      find.text("That didn't go through. Try again, or use the chips."),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 5));
  });
}

/// A turn runner whose first cancel fails.
class _CancelFails extends MeetingTurn {
  _CancelFails(Ref ref)
    : super(
        llm: ref.read(gemmaLlmProvider),
        content: pack,
        career: ref.read(careerProvider.notifier),
        dialogue: ref.read(dialogueProvider.notifier),
        aiStatus: () => ref.read(aiStatusProvider),
      );

  var _failed = false;

  @override
  void cancel() {
    if (_failed) return super.cancel();
    _failed = true;
    throw StateError('cancel failed');
  }
}
