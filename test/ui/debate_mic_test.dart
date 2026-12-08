import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/ai/gemma_llm.dart';
import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/ai/llm_provider.dart';
import 'package:sustainaville/game/ai_status.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/listen/listen_provider.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/ui/career/career_screen.dart';
import 'package:sustainaville/voice/character_voice.dart';
import 'package:sustainaville/voice/voice_provider.dart';

import '../game/tiers.dart';
import '../helpers/career_helpers.dart';
import '../listen/listen_fakes.dart';

/// The model: records every request and never picks an answer.
class _FakeGemma extends GemmaLlm {
  final classified = <LlmRequest>[];

  @override
  Future<String> generate(LlmRequest request) async {
    classified.add(request);
    return '{"choice": 0, "alt": 0}';
  }
}

/// A voice that is always ready and never speaks.
class _Voice extends Voice {
  @override
  bool build() => true;

  @override
  Future<void> prepare() async {}

  @override
  void say(String sentence, CharacterVoice voice) {}

  @override
  Future<void> stop() async {}
}

final _mic = find.byKey(const ValueKey('meeting-mic'));
final _field = find.byKey(const ValueKey('debate-text'));

void main() {
  late ListenLog log;
  late FakeMicrophone mic;
  late _FakeGemma gemma;

  /// The career screen in the tier-3 debate, the model ready and the mic on.
  Future<(ProviderContainer, CareerState, MemorySaveStore)> open(
    WidgetTester tester,
  ) async {
    final s = inDebate(pack);
    final store = MemorySaveStore();
    await SaveRepository(store).saveCareer(s);
    await SaveRepository(store).saveProfile(const Profile());
    log = ListenLog();
    final engine = FakeListenEngine(log);
    mic = FakeMicrophone(log)..granted = true;
    gemma = _FakeGemma();
    final c = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        contentPackProvider.overrideWith((ref) async => pack),
        saveRepositoryProvider.overrideWith(
          (ref) async => SaveRepository(store),
        ),
        gemmaLlmProvider.overrideWith((ref) => gemma),
        voiceProvider.overrideWith(_Voice.new),
        listenEngineFactoryProvider.overrideWithValue(() async => engine),
        microphoneFactoryProvider.overrideWithValue(() => mic),
      ],
    );
    addTearDown(c.dispose);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: c,
        child: const MaterialApp(home: CareerScreen()),
      ),
    );
    await settle(tester);
    return (c, s, store);
  }

  String fieldText(WidgetTester tester) =>
      tester.widget<TextField>(_field).controller!.text;

  testWidgets('debate: words heard stream into the field and are never sent', (
    tester,
  ) async {
    final (c, s, store) = await open(tester);
    expect(_mic, findsOneWidget);
    await tester.ensureVisible(_mic);
    await tester.pump();

    final hold = await tester.startGesture(tester.getCenter(_mic));
    await tester.pump();
    expect(c.read(listenProvider).listening, isTrue);
    expect(find.text('Listening…'), findsOneWidget);
    mic.say();
    await tester.pump();
    expect(fieldText(tester), 'What');
    mic.say();
    await tester.pump();
    expect(fieldText(tester), 'What would it take');

    await hold.up();
    await settle(tester);
    expect(log.events, contains('mic off'));
    // Left to correct: nothing classified, the question still open.
    expect(fieldText(tester), 'What would it take');
    expect(tester.widget<TextField>(_field).focusNode!.hasFocus, isTrue);
    expect(gemma.classified, isEmpty);
    expect((await SaveRepository(store).loadCareer())!.debate, s.debate);

    await tester.enterText(_field, 'What would it take to fix the grid?');
    expect(fieldText(tester), 'What would it take to fix the grid?');
  });

  testWidgets('debate: a denied mic says so and hides the mic', (tester) async {
    await open(tester);
    await tester.enterText(_field, 'a draft');
    mic.granted = null;
    mic.answer = false;
    await tester.ensureVisible(_mic);
    await tester.pump();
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
    expect(fieldText(tester), 'a draft', reason: 'the draft comes back');
    expect(gemma.classified, isEmpty);
    await tester.pump(const Duration(seconds: 5));
  });
}
