// On-device speech: the bundled Piper voice through sherpa-onnx speaks a
// councillor's line, and the toggle silences it.
//
//   fvm flutter test integration_test/voice_device_test.dart -d macos
//
// Results are printed as `VOICE` lines. Whether it sounds right needs a
// human ear; this checks that real audio was synthesised and played.
// ignore_for_file: avoid_print
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/voice/audio_sink.dart';
import 'package:sustainaville/voice/character_voice.dart';
import 'package:sustainaville/voice/voice_engine.dart';
import 'package:sustainaville/voice/voice_provider.dart';

/// The real speaker, counting what reaches it.
class _CountingSink implements AudioSink {
  final _inner = AudioPlayersSink();
  var clips = 0;
  var samples = 0;
  var played = Duration.zero;

  @override
  Future<void> play(Uint8List wav) async {
    clips++;
    samples += (wav.length - 44) ~/ 2;
    final watch = Stopwatch()..start();
    await _inner.play(wav);
    played += watch.elapsed;
  }

  @override
  Future<void> stop() => _inner.stop();

  @override
  Future<void> dispose() => _inner.dispose();
}

class _Profile extends ProfileNotifier {
  @override
  Future<Profile> build() async => const Profile();

  @override
  Future<void> save(Profile p) async => state = AsyncData(p);
}

/// Samples of a 16-bit mono WAV, and its loudest one.
({int samples, int rate, int peak}) _read(Uint8List wav) {
  final data = ByteData.sublistView(wav);
  var peak = 0;
  for (var i = 44; i + 1 < wav.length; i += 2) {
    final v = data.getInt16(i, Endian.little).abs();
    if (v > peak) peak = v;
  }
  return (
    samples: (wav.length - 44) ~/ 2,
    rate: data.getUint32(24, Endian.little),
    peak: peak,
  );
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a councillor line is synthesised and played', (tester) async {
    final c = ProviderContainer(
      overrides: [profileProvider.overrideWith(_Profile.new)],
    );
    addTearDown(c.dispose);
    final pack = await c.read(contentPackProvider.future);
    final s = generateCareer(content: pack, seed: 3);
    final councillors = s.characters.where((x) => x.role == 'councillor');
    SimCharacter tagged(String v) => councillors.firstWhere(
      (x) => x.voice == v,
      orElse: () => councillors.first,
    );
    const line =
        "Councillor, that's a lot to ask. Take \$15k for the riverside, "
        'and we can talk.';

    final load = Stopwatch()..start();
    final engine = await SherpaVoiceEngine.start();
    print('VOICE engine start ${load.elapsedMilliseconds}ms');
    for (final ch in [tagged('f'), tagged('m')]) {
      final voice = voiceFor(ch, pack);
      final watch = Stopwatch()..start();
      final wav = await engine.synthesize(line, voice);
      final ms = watch.elapsedMilliseconds;
      final r = _read(wav);
      final seconds = r.samples / r.rate;
      print(
        'VOICE ${ch.name} (${ch.voice}) ${voice.speaker}: '
        '${r.samples} samples, ${seconds.toStringAsFixed(2)}s at ${r.rate} Hz, '
        'peak ${r.peak}, synthesis ${ms}ms (RTF ${(ms / 1000 / seconds).toStringAsFixed(2)})',
      );
      expect(r.rate, 22050);
      expect(seconds, greaterThan(2), reason: 'a sentence of speech');
      expect(seconds, lessThan(15));
      expect(r.peak, greaterThan(1000), reason: 'not silence');
    }
    await engine.dispose();

    // The game's path: the voice provider with the real engine and player.
    final sink = _CountingSink();
    final game = ProviderContainer(
      overrides: [
        profileProvider.overrideWith(_Profile.new),
        audioSinkFactoryProvider.overrideWithValue(() => sink),
      ],
    );
    addTearDown(game.dispose);
    await game.read(profileProvider.future);
    final voice = game.read(voiceProvider.notifier);
    await voice.prepare();
    expect(game.read(voiceProvider), isTrue, reason: 'engine ready');
    final ch = tagged('f');
    voice.say(line, voiceFor(ch, pack));
    final end = DateTime.now().add(const Duration(seconds: 20));
    while (sink.clips == 0 || sink.played == Duration.zero) {
      if (DateTime.now().isAfter(end)) fail('nothing was played');
      await tester.pump(const Duration(milliseconds: 100));
    }
    print(
      'VOICE played ${sink.clips} clip(s), ${sink.samples} samples, '
      'playback took ${sink.played.inMilliseconds}ms',
    );
    expect(sink.samples, greaterThan(22050 * 2));
    expect(
      sink.played.inMilliseconds,
      greaterThan(1000),
      reason: 'the player ran the clip, not returned at once',
    );

    // Voices off: the engine is released and nothing more is spoken.
    await game.read(profileProvider.notifier).setVoicesOn(false);
    await tester.pump(const Duration(milliseconds: 200));
    expect(game.read(voiceProvider), isFalse);
    final before = sink.clips;
    voice.say(line, voiceFor(ch, pack));
    await tester.pump(const Duration(seconds: 2));
    expect(sink.clips, before, reason: 'the toggle silences it');
    print('VOICE voices off: no further clips');
  });
}
