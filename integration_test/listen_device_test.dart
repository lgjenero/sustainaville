// On-device speech recognition: lines spoken by the game's own Piper voices
// are fed to the bundled streaming Zipformer with a meeting's hotwords, in
// microphone-sized pieces. TTS → STT round trip; nobody has to speak.
//
//   fvm flutter test integration_test/listen_device_test.dart -d macos
//
// Results are printed as `LISTEN` lines.
// ignore_for_file: avoid_print
import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sustainaville/game/ai_status.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/listen/hotwords.dart';
import 'package:sustainaville/listen/listen_engine.dart';
import 'package:sustainaville/listen/listen_provider.dart';
import 'package:sustainaville/listen/microphone.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/voice/character_voice.dart';
import 'package:sustainaville/voice/voice_engine.dart';

/// Piper speaks at 22.05 kHz; the recogniser listens at 16 kHz.
Float32List _to16k(Uint8List wav) {
  final samples = pcm16ToFloat(Uint8List.sublistView(wav, 44));
  const ratio = 22050 / listenSampleRate;
  final out = Float32List((samples.length / ratio).floor());
  for (var i = 0; i < out.length; i++) {
    final x = i * ratio;
    final j = x.floor();
    final f = x - j;
    out[i] = j + 1 < samples.length
        ? samples[j] * (1 - f) + samples[j + 1] * f
        : samples[j];
  }
  return out;
}

/// 100 ms pieces, as the microphone delivers them, then a short pause.
Iterable<Float32List> _pieces(Float32List audio) sync* {
  const piece = 1600;
  for (var at = 0; at < audio.length; at += piece) {
    yield Float32List.sublistView(
      audio,
      at,
      (at + piece).clamp(0, audio.length),
    );
  }
  yield Float32List(piece * 8);
}

/// A microphone that plays a recording instead of listening.
class _WavMicrophone implements Microphone {
  _WavMicrophone(this.audio);
  final Float32List audio;
  final played = Completer<void>();

  @override
  Future<bool> permitted({bool ask = true}) async => true;

  @override
  Future<Stream<Float32List>> start() async {
    final out = StreamController<Float32List>();
    unawaited(() async {
      for (final p in _pieces(audio)) {
        if (out.isClosed) return;
        out.add(p);
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
      played.complete();
    }());
    return out.stream;
  }

  @override
  Future<void> stop() async {}

  @override
  Future<void> dispose() async {}
}

class _Profile extends ProfileNotifier {
  @override
  Future<Profile> build() async => const Profile(voicesOn: false);

  @override
  Future<void> save(Profile p) async => state = AsyncData(p);
}

int _mb() => ProcessInfo.currentRss ~/ (1024 * 1024);

String _plain(String s) =>
    s.toLowerCase().replaceAll(RegExp(r"[^a-z' ]"), ' ').trim();

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('the game hears its own voices', (tester) async {
    await tester.runAsync(() async {
      final boot = ProviderContainer(
        overrides: [profileProvider.overrideWith(_Profile.new)],
      );
      final pack = await boot.read(contentPackProvider.future);
      boot.dispose();
      final s = reduce(
        generateCareer(content: pack, seed: 3),
        pack,
        const PlayerAction.startWeek(),
      );
      final bill = s.currentBill!;
      final words = hotwordsFor(s, pack);
      final others = s.characters.where((c) => c.id != s.playerId).toList();
      final clause = pack.clause(bill.clauseIds.first).title;
      String surname(int i) => others[i].name.split(' ').last;

      const probe = 'What would it take to get your vote?';
      final lines = <(String, List<String>)>[
        (probe, ['what would it take', 'vote']),
        ('Would you back the bill if I drop the $clause?', [clause]),
        ('${others[0].name}, I need your vote this week.', [surname(0)]),
        (
          'Will you endorse me if I call in that favour?',
          ['endorse', 'favour'],
        ),
        ('What does ${surname(1)} think of the rider?', [surname(1), 'rider']),
      ];

      final rss0 = _mb();
      final voice = await SherpaVoiceEngine.start();
      final rss1 = _mb();
      final load = Stopwatch()..start();
      final listen = await SherpaListenEngine.start();
      final loadMs = load.elapsedMilliseconds;
      final rss2 = _mb();
      print(
        'LISTEN load ${loadMs}ms; RSS ${rss0}MB → voice ${rss1}MB → '
        'recogniser ${rss2}MB (+${rss2 - rss1}MB)',
      );

      final clips = <String, Float32List>{};
      var hits = 0;
      var keys = 0;
      String? heardProbe;
      for (final (i, (said, key)) in lines.indexed) {
        final speaker = others[i % others.length];
        final audio = _to16k(
          await voice.synthesize(said, voiceFor(speaker, pack)),
        );
        clips[said] = audio;
        await listen.begin(words.join('\n'));
        for (final p in _pieces(audio)) {
          await listen.feed(p);
        }
        final w = Stopwatch()..start();
        final heard = _plain(await listen.finish());
        final finishMs = w.elapsedMilliseconds;
        final got = [
          for (final k in key)
            if (heard.contains(_plain(k))) k,
        ];
        hits += got.length;
        keys += key.length;
        if (said == probe) heardProbe = heard;
        print(
          'LISTEN said "$said" (${speaker.name}, '
          '${(audio.length / listenSampleRate).toStringAsFixed(1)}s) → '
          'heard "$heard" [${got.length}/${key.length} key words; '
          'final ${finishMs}ms]',
        );
      }
      print('LISTEN key words $hits/$keys');
      expect(heardProbe, contains('what would it take'));
      expect(heardProbe, contains('vote'));

      await listen.dispose();
      await voice.dispose();

      // The game's path: the push-to-talk controller with the real
      // recogniser, the probe played into a stand-in microphone.
      final mic = _WavMicrophone(clips[probe]!);
      final game = ProviderContainer(
        overrides: [
          profileProvider.overrideWith(_Profile.new),
          microphoneFactoryProvider.overrideWithValue(() => mic),
        ],
      );
      addTearDown(game.dispose);
      // Talking needs the model; it is not loaded here.
      game.read(aiStatusProvider.notifier).set(AiStatus.ready);
      await game.read(profileProvider.future);
      final ptt = game.read(listenProvider.notifier);
      await ptt.prepare();
      expect(game.read(listenProvider).ready, isTrue);
      print('LISTEN controller ready; RSS ${_mb()}MB');
      final partials = <String>[];
      game.listen(
        listenProvider.select((l) => l.partial),
        (_, p) => p.isEmpty ? null : partials.add(p),
      );
      final heard = ptt.listen(words);
      await mic.played.future;
      await Future<void>.delayed(const Duration(milliseconds: 200));
      final release = Stopwatch()..start();
      await ptt.stop();
      final text = await heard;
      print(
        'LISTEN push-to-talk → "$text" (${partials.length} partials, last '
        '"${partials.isEmpty ? '' : partials.last}"; '
        'let go → words ${release.elapsedMilliseconds}ms)',
      );
      expect(partials, isNotEmpty, reason: 'words shown while held');
      expect(_plain(text!), contains('what would it take'));
      expect(game.read(listenProvider).listening, isFalse);
    });
  }, timeout: const Timeout(Duration(minutes: 10)));
}
