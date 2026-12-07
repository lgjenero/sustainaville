import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/ai_status.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/listen/audio_session.dart';
import 'package:sustainaville/listen/listen_provider.dart';
import 'package:sustainaville/voice/character_voice.dart';
import 'package:sustainaville/voice/voice_provider.dart';

import 'listen_fakes.dart';

class _Voice extends Voice {
  _Voice(this.log);
  final ListenLog log;

  @override
  bool build() => true;

  @override
  void say(String sentence, CharacterVoice voice) {}

  @override
  Future<void> stop() async => log.events.add('voice stopped');
}

class _Settings extends ProfileNotifier {
  _Settings(this.micOn);
  final bool micOn;

  @override
  Future<Profile> build() async => Profile(micOn: micOn);

  @override
  Future<void> save(Profile p) async => state = AsyncData(p);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ListenLog log;
  late FakeListenEngine engine;
  late FakeMicrophone mic;
  Completer<void>? loadGate;
  var engines = 0;
  late List<AVAudioSessionCategory> categories;
  late GameAudioSession session;

  Future<ProviderContainer> make({
    bool micOn = true,
    bool? granted = true,
    Duration limit = maxListen,
    AiStatus ai = AiStatus.ready,
  }) async {
    log = ListenLog();
    engine = FakeListenEngine(log);
    mic = FakeMicrophone(log)..granted = granted;
    engines = 0;
    loadGate = null;
    categories = [];
    session = GameAudioSession(
      apply: (ctx) async {
        categories.add(ctx.iOS.category);
        log.events.add('session:${ctx.iOS.category.name}');
      },
    );
    final c = ProviderContainer(
      overrides: [
        audioSessionProvider.overrideWithValue(session),
        profileProvider.overrideWith(() => _Settings(micOn)),
        voiceProvider.overrideWith(() => _Voice(log)),
        listenEngineFactoryProvider.overrideWithValue(() async {
          await loadGate?.future;
          engines++;
          log.events.add('loaded');
          return engine;
        }),
        microphoneFactoryProvider.overrideWithValue(() => mic),
        listenLimitProvider.overrideWithValue(limit),
      ],
    );
    addTearDown(c.dispose);
    c.read(aiStatusProvider.notifier).set(ai);
    await c.read(profileProvider.future);
    return c;
  }

  Listen listenOf(ProviderContainer c) => c.read(listenProvider.notifier);

  test('no record category is set before the first hold', () async {
    final c = await make();
    // Launch: playback, mixed with other apps.
    await session.configure();
    await listenOf(c).prepare();
    await pumpEventQueue();
    expect(log.events, contains('loaded'), reason: 'preloaded');
    expect(categories, [AVAudioSessionCategory.playback]);
    expect(session.context.iOS.category, AVAudioSessionCategory.playback);
    expect(
      session.context.iOS.options,
      contains(AVAudioSessionOptions.mixWithOthers),
    );

    // The first hold, permission granted: record-capable before the mic.
    var heard = listenOf(c).listen(const []);
    await pumpEventQueue();
    expect(categories.last, AVAudioSessionCategory.playAndRecord);
    expect(
      log.events.indexOf('session:playAndRecord'),
      lessThan(log.events.indexOf('mic on')),
    );
    expect(session.context, same(recordAudioContext));
    await listenOf(c).stop();
    await heard;

    // It stays: later holds change nothing.
    heard = listenOf(c).listen(const []);
    await pumpEventQueue();
    await listenOf(c).stop();
    await heard;
    expect(categories, [
      AVAudioSessionCategory.playback,
      AVAudioSessionCategory.playAndRecord,
    ]);
  });

  test('a refused mic leaves the session playback-only', () async {
    final c = await make(granted: null);
    mic.answer = false;
    await session.configure();
    await listenOf(c).listen(const []);
    expect(listenOf(c).lastEnd, ListenEnd.denied);
    expect(categories, [AVAudioSessionCategory.playback]);
    expect(session.context, same(playbackAudioContext));
  });

  test('listening stops speech first', () async {
    final c = await make();
    final heard = listenOf(c).listen(const ['FAVOUR']);
    await pumpEventQueue();
    expect(log.events.first, 'voice stopped');
    expect(
      log.events,
      containsAllInOrder(['voice stopped', 'begin:FAVOUR', 'mic on']),
    );
    await listenOf(c).stop();
    await heard;
  });

  test('partial words appear while held; a pause does not end it; letting '
      'go returns the final words and releases the mic', () async {
    final c = await make();
    engine.heard = [
      (text: 'WHAT', endpoint: false),
      (text: 'WHAT WOULD', endpoint: true),
    ];
    final heard = listenOf(c).listen(const []);
    await pumpEventQueue();
    mic.say();
    await pumpEventQueue();
    expect(c.read(listenProvider).listening, isTrue);
    expect(c.read(listenProvider).partial, 'What');
    mic.say();
    await pumpEventQueue();
    expect(c.read(listenProvider).partial, 'What would');
    expect(
      c.read(listenProvider).listening,
      isTrue,
      reason: 'held: a pause after speech does not end the listen',
    );
    expect(log.events, isNot(contains('mic off')));
    await listenOf(c).stop();
    expect(await heard, 'What would it take');
    expect(c.read(listenProvider).listening, isFalse);
    expect(c.read(listenProvider).partial, '');
    expect(log.events, containsAllInOrder(['mic off', 'finish']));
  });

  test('the hotwords go to the recogniser one per line', () async {
    final c = await make();
    final heard = listenOf(c).listen(const ['FAVOUR', 'RIVER PARK']);
    await pumpEventQueue();
    expect(log.events, contains('begin:FAVOUR\nRIVER PARK'));
    await listenOf(c).stop();
    await heard;
  });

  test('cancel drops the words', () async {
    final c = await make();
    final heard = listenOf(c).listen(const []);
    await pumpEventQueue();
    mic.say();
    await pumpEventQueue();
    await listenOf(c).cancel();
    expect(await heard, isNull);
    expect(log.events, contains('mic off'));
  });

  test('the time limit ends it and keeps the words', () async {
    final c = await make(limit: const Duration(milliseconds: 200));
    final watch = Stopwatch()..start();
    expect(await listenOf(c).listen(const []), 'What would it take');
    expect(watch.elapsedMilliseconds, greaterThanOrEqualTo(200));
    expect(maxListen, const Duration(seconds: 15));
  });

  test('nothing heard returns null', () async {
    final c = await make();
    engine.last = '   ';
    final heard = listenOf(c).listen(const []);
    await pumpEventQueue();
    await listenOf(c).stop();
    expect(await heard, isNull);
    expect(c.read(listenProvider).denied, isFalse);
  });

  test('denied permission falls back to typing: denied, null, the '
      'recogniser never loaded and the mic never opened', () async {
    final c = await make(granted: null);
    mic.answer = false;
    expect(await listenOf(c).listen(const []), isNull);
    expect(log.events, contains('asked'));
    expect(c.read(listenProvider).denied, isTrue);
    expect(c.read(listenProvider).listening, isFalse);
    expect(engines, 0);
    expect(
      log.events.where((e) => e.startsWith('begin') || e == 'mic on'),
      isEmpty,
    );
  });

  test('preparing never asks for the microphone and loads nothing '
      'without it', () async {
    final c = await make(granted: null);
    await listenOf(c).prepare();
    expect(log.events, isNot(contains('asked')));
    expect(engines, 0);
    expect(c.read(listenProvider).ready, isFalse);
  });

  test(
    'preparing with the microphone allowed loads the recogniser once',
    () async {
      final c = await make();
      await listenOf(c).prepare();
      await listenOf(c).prepare();
      expect(engines, 1);
      expect(c.read(listenProvider).ready, isTrue);
    },
  );

  test('the first listen asks, then loads the recogniser', () async {
    final c = await make(granted: null);
    final heard = listenOf(c).listen(const []);
    await pumpEventQueue();
    expect(
      log.events,
      containsAllInOrder(['voice stopped', 'asked', 'loaded', 'mic on']),
    );
    expect(c.read(listenProvider).ready, isTrue);
    await listenOf(c).stop();
    expect(await heard, 'What would it take');
  });

  test('let go while the recogniser loads: null, and the mic never '
      'opened', () async {
    final c = await make();
    loadGate = Completer<void>();
    final heard = listenOf(c).listen(const []);
    await pumpEventQueue();
    expect(c.read(listenProvider).listening, isTrue);
    expect(c.read(listenProvider).ready, isFalse);
    await listenOf(c).stop();
    loadGate!.complete();
    expect(await heard, isNull);
    expect(log.events, isNot(contains('mic on')));
    expect(c.read(listenProvider).listening, isFalse);
    expect(c.read(listenProvider).ready, isTrue, reason: 'kept for next time');
  });

  test('a recogniser that fails to load: null, and listening is off for '
      'the session', () async {
    var loads = 0;
    final c = ProviderContainer(
      overrides: [
        profileProvider.overrideWith(() => _Settings(true)),
        voiceProvider.overrideWith(() => _Voice(ListenLog())),
        listenEngineFactoryProvider.overrideWithValue(() async {
          loads++;
          throw StateError('no model');
        }),
        microphoneFactoryProvider.overrideWithValue(
          () => FakeMicrophone(ListenLog())..granted = true,
        ),
      ],
    );
    addTearDown(c.dispose);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    await c.read(profileProvider.future);
    expect(await c.read(listenProvider.notifier).listen(const []), isNull);
    expect(c.read(listenProvider.notifier).lastEnd, ListenEnd.failed);
    expect(c.read(listenProvider).listening, isFalse);
    expect(c.read(listenProvider).unavailable, isTrue);

    await c.read(listenProvider.notifier).prepare();
    expect(await c.read(listenProvider.notifier).listen(const []), isNull);
    expect(loads, 1, reason: 'not tried again this session');
  });

  test('a recogniser that fails to preload turns listening off', () async {
    final c = ProviderContainer(
      overrides: [
        profileProvider.overrideWith(() => _Settings(true)),
        voiceProvider.overrideWith(() => _Voice(ListenLog())),
        listenEngineFactoryProvider.overrideWithValue(
          () async => throw StateError('no model'),
        ),
        microphoneFactoryProvider.overrideWithValue(
          () => FakeMicrophone(ListenLog())..granted = true,
        ),
      ],
    );
    addTearDown(c.dispose);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    await c.read(profileProvider.future);
    await c.read(listenProvider.notifier).prepare();
    expect(c.read(listenProvider).unavailable, isTrue);
  });

  test('mic off: nothing loads, and turning it off mid-listen cancels and '
      'releases', () async {
    final off = await make(micOn: false);
    await listenOf(off).prepare();
    expect(engines, 0);
    expect(await listenOf(off).listen(const []), isNull);
    expect(engines, 0);

    final c = await make();
    final heard = listenOf(c).listen(const []);
    await pumpEventQueue();
    await c.read(profileProvider.notifier).setMicOn(false);
    expect(await heard, isNull);
    await pumpEventQueue();
    expect(engine.disposed, isTrue);
    expect(c.read(listenProvider).ready, isFalse);
    expect(log.events, contains('mic off'));
  });

  test('a listen while listening returns null', () async {
    final c = await make();
    final first = listenOf(c).listen(const []);
    await pumpEventQueue();
    expect(await listenOf(c).listen(const []), isNull);
    await listenOf(c).stop();
    expect(await first, 'What would it take');
    expect(log.events.where((e) => e.startsWith('begin')), hasLength(1));
  });

  test('going to the background drops the listen and the mic', () async {
    final c = await make();
    final heard = listenOf(c).listen(const []);
    await pumpEventQueue();
    mic.say();
    await pumpEventQueue();
    final binding = TestWidgetsFlutterBinding.instance;
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    expect(await heard, isNull);
    expect(log.events, contains('mic off'));
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  });

  test('a failed feed ends the listen at once', () async {
    final c = await make();
    engine.failFeed = true;
    final heard = listenOf(c).listen(const []);
    await pumpEventQueue();
    mic.say();
    await heard.timeout(const Duration(seconds: 2));
    expect(c.read(listenProvider).listening, isFalse);
    expect(log.events, contains('mic off'));
  });

  test('letting go keeps the words still being worked out', () async {
    final c = await make();
    engine.feedGate = Completer<void>();
    final heard = listenOf(c).listen(const []);
    await pumpEventQueue();
    mic.say();
    mic.say();
    await pumpEventQueue();
    await listenOf(c).stop();
    engine.feedGate!.complete();
    expect(await heard, 'What would it take');
    expect(engine.feeds, 2, reason: 'both pieces of audio were heard');
  });

  test('the AI failing releases the recogniser, and nothing loads while it '
      'is failed', () async {
    final c = await make();
    await listenOf(c).prepare();
    expect(c.read(listenProvider).ready, isTrue);
    c.read(aiStatusProvider.notifier).set(AiStatus.failed);
    await pumpEventQueue();
    expect(engine.disposed, isTrue);
    expect(c.read(listenProvider).ready, isFalse);
    await listenOf(c).prepare();
    expect(await listenOf(c).listen(const []), isNull);
    expect(engines, 1, reason: 'not loaded again while failed');
  });

  test('nothing loads before the AI is ready', () async {
    final c = await make(ai: AiStatus.loading);
    await listenOf(c).prepare();
    expect(engines, 0);
    c.read(aiStatusProvider.notifier).set(AiStatus.ready);
    await listenOf(c).prepare();
    expect(engines, 1);
  });

  test('release frees the recogniser', () async {
    final c = await make();
    await listenOf(c).prepare();
    listenOf(c).release();
    await pumpEventQueue();
    expect(engine.disposed, isTrue);
    expect(c.read(listenProvider).ready, isFalse);
  });

  test('let go while the permission prompt is up: never started', () async {
    final c = await make(granted: null);
    mic.askGate = Completer<void>();
    final heard = listenOf(c).listen(const []);
    await pumpEventQueue();
    await listenOf(c).stop();
    mic.askGate!.complete();
    expect(await heard, isNull);
    expect(listenOf(c).lastEnd, ListenEnd.neverStarted);
    expect(log.events, isNot(contains('mic on')));
  });

  test(
    'let go just as the mic opens: closed before any audio is heard',
    () async {
      final c = await make();
      mic.startGate = Completer<void>();
      final heard = listenOf(c).listen(const []);
      await pumpEventQueue();
      expect(log.events, contains('mic on'));
      await listenOf(c).stop();
      mic.startGate!.complete();
      expect(await heard, isNull);
      expect(listenOf(c).lastEnd, ListenEnd.neverStarted);
      expect(log.events, contains('mic off'));
      expect(log.events, isNot(contains('finish')));
      expect(engine.feeds, 0);
    },
  );

  test('how listens end', () async {
    final c = await make();
    var heard = listenOf(c).listen(const []);
    await pumpEventQueue();
    await listenOf(c).stop();
    expect(await heard, 'What would it take');
    expect(listenOf(c).lastEnd, ListenEnd.heard);

    engine.last = '';
    heard = listenOf(c).listen(const []);
    await pumpEventQueue();
    await listenOf(c).stop();
    expect(await heard, isNull);
    expect(listenOf(c).lastEnd, ListenEnd.nothingHeard);

    heard = listenOf(c).listen(const []);
    await pumpEventQueue();
    await listenOf(c).cancel();
    expect(await heard, isNull);
    expect(listenOf(c).lastEnd, ListenEnd.dropped);
  });

  test('a refusal is remembered in the profile; turning the mic on again '
      'clears it', () async {
    final c = await make(granted: null);
    mic.answer = false;
    expect(await listenOf(c).listen(const []), isNull);
    expect(listenOf(c).lastEnd, ListenEnd.denied);
    expect(c.read(profileProvider).value!.micDenied, isTrue);

    await c.read(profileProvider.notifier).setMicOn(true);
    expect(c.read(profileProvider).value!.micDenied, isFalse);
    expect(c.read(listenProvider).denied, isFalse);
  });

  test('a refusal remembered from before: nothing loads', () async {
    final c = await make();
    await c
        .read(profileProvider.notifier)
        .save(c.read(profileProvider).value!.copyWith(micDenied: true));
    await listenOf(c).prepare();
    expect(engines, 0);
    expect(await listenOf(c).listen(const []), isNull);
    expect(log.events, isNot(contains('mic on')));
  });
}
