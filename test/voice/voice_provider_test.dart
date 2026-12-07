import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/voice/character_voice.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/voice/audio_sink.dart';
import 'package:sustainaville/voice/voice_engine.dart';
import 'package:sustainaville/voice/voice_provider.dart';

class _Settings extends ProfileNotifier {
  _Settings(this.on);
  final bool on;

  @override
  Future<Profile> build() async => Profile(voicesOn: on);

  @override
  Future<void> save(Profile p) async => state = AsyncData(p);
}

class _Engines {
  final started = <_Engine>[];
  Completer<void>? gate;

  Future<VoiceEngine> start() async {
    await gate?.future;
    final e = _Engine();
    started.add(e);
    return e;
  }
}

class _Engine implements VoiceEngine {
  var disposed = false;
  var calls = 0;

  @override
  Future<Uint8List> synthesize(String sentence, CharacterVoice voice) async {
    calls++;
    return Uint8List.fromList([1]);
  }

  @override
  Future<void> dispose() async => disposed = true;
}

class _Sink implements AudioSink {
  var plays = 0;
  var stops = 0;
  var disposed = false;

  @override
  Future<void> play(Uint8List wav) async => plays++;

  @override
  Future<void> stop() async => stops++;

  @override
  Future<void> dispose() async => disposed = true;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Engines engines;
  late List<_Sink> sinks;

  /// A container whose profile has [on] for voices, already loaded.
  Future<ProviderContainer> container({required bool on}) async {
    final c = ProviderContainer(
      overrides: [
        profileProvider.overrideWith(() => _Settings(on)),
        voiceEngineFactoryProvider.overrideWithValue(engines.start),
        audioSinkFactoryProvider.overrideWithValue(() {
          final s = _Sink();
          sinks.add(s);
          return s;
        }),
      ],
    );
    addTearDown(c.dispose);
    await c.read(profileProvider.future);
    return c;
  }

  setUp(() {
    engines = _Engines();
    sinks = [];
  });

  test('with voices off, preparing does not load the engine', () async {
    final c = await container(on: false);
    await c.read(voiceProvider.notifier).prepare();
    expect(engines.started, isEmpty);
    expect(c.read(voiceProvider), isFalse);
  });

  test(
    'preparing before the profile has loaded starts once it loads',
    () async {
      final c = ProviderContainer(
        overrides: [
          profileProvider.overrideWith(() => _Settings(true)),
          voiceEngineFactoryProvider.overrideWithValue(engines.start),
          audioSinkFactoryProvider.overrideWithValue(_Sink.new),
        ],
      );
      addTearDown(c.dispose);
      await c.read(voiceProvider.notifier).prepare();
      await pumpEventQueue();
      expect(engines.started, hasLength(1));
      expect(c.read(voiceProvider), isTrue);
    },
  );

  test('says nothing until the engine is ready, then speaks', () async {
    final c = await container(on: true);
    final voice = c.read(voiceProvider.notifier);
    const speaker = CharacterVoice(speaker: 'p225');
    voice.say('Too early.', speaker);
    await voice.prepare();
    voice.say('Hello there.', speaker);
    await pumpEventQueue();
    expect(engines.started.single.calls, 1);
    expect(sinks.single.plays, 1);
  });

  test('turning voices on after preparing loads the engine', () async {
    final c = await container(on: false);
    await c.read(voiceProvider.notifier).prepare();
    c.read(profileProvider.notifier).setVoicesOn(true);
    await pumpEventQueue();
    expect(engines.started, hasLength(1));
    expect(c.read(voiceProvider), isTrue);
  });

  test('turning voices off releases the engine and the player', () async {
    final c = await container(on: true);
    await c.read(voiceProvider.notifier).prepare();
    c.read(profileProvider.notifier).setVoicesOn(false);
    await pumpEventQueue();
    expect(engines.started.single.disposed, isTrue);
    expect(sinks.single.disposed, isTrue);
    expect(c.read(voiceProvider), isFalse);

    c.read(profileProvider.notifier).setVoicesOn(true);
    await pumpEventQueue();
    expect(
      engines.started,
      hasLength(2),
      reason: 'a fresh engine after turning voices back on',
    );
  });

  test(
    'an engine that finishes starting after voices were turned off is released',
    () async {
      final c = await container(on: true);
      engines.gate = Completer<void>();
      final preparing = c.read(voiceProvider.notifier).prepare();
      c.read(profileProvider.notifier).setVoicesOn(false);
      engines.gate!.complete();
      await preparing;
      await pumpEventQueue();
      expect(engines.started.single.disposed, isTrue);
      expect(c.read(voiceProvider), isFalse);
    },
  );

  test(
    'an engine that finishes starting after the provider is gone is released',
    () async {
      final c = ProviderContainer(
        overrides: [
          profileProvider.overrideWith(() => _Settings(true)),
          voiceEngineFactoryProvider.overrideWithValue(engines.start),
          audioSinkFactoryProvider.overrideWithValue(_Sink.new),
        ],
      );
      await c.read(profileProvider.future);
      engines.gate = Completer<void>();
      final preparing = c.read(voiceProvider.notifier).prepare();
      c.dispose();
      engines.gate!.complete();
      await preparing;
      expect(engines.started.single.disposed, isTrue);
    },
  );

  test('speech stops when the app is hidden', () async {
    final c = await container(on: true);
    await c.read(voiceProvider.notifier).prepare();
    final binding = TestWidgetsFlutterBinding.instance;
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    await pumpEventQueue();
    expect(sinks.single.stops, greaterThan(0));
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  });
}
