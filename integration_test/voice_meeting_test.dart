// On-device typed meetings with voice on: the real app, model and Piper
// voice. Ten typed turns (a new meeting opens when one ends); each turn
// measures the time from Send to the first sentence shown and to the first
// audio played, and the process's resident memory after it.
//
//   fvm flutter test integration_test/voice_meeting_test.dart -d macos
//
// Results are printed as `EVAL` lines. First audio is from Send (typed; no
// speech-recognition finalisation) to the first clip reaching the speaker.
// The latency gate is asserted on phones only; on a Mac it is reported.
// ignore_for_file: avoid_print
import 'dart:io';
import 'dart:typed_data';

import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sustainaville/game/ai_status.dart';
import 'package:sustainaville/game/meeting_turn.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/main.dart' as app;
import 'package:sustainaville/voice/audio_sink.dart';
import 'package:sustainaville/voice/voice_provider.dart';

/// Gate (Task 11): first audio p90 on the device floor.
const int firstAudioP90GateMs = 3000;

/// Ten things a player might type across a meeting or two.
const _turns = [
  'Thanks for seeing me. How have you been keeping?',
  'This bill means cleaner air for every family in town.',
  'What would it take to get you on side?',
  "Help me with this and I'll owe you one.",
  'Think of the kids at the primary school breathing that air.',
  'Can I count on your backing at the election?',
  "Lovely to see you again. How's the family?",
  'Honestly, this is the right thing for the town.',
  'Be straight with me, what is stopping you?',
  'So will you endorse me?',
];

/// When the current turn's first clip reached the speaker.
Stopwatch? _sinceSend;
Duration? _firstAudio;

/// The real speaker, noting the first clip of each turn.
class _TimedSink implements AudioSink {
  final _inner = AudioPlayersSink();

  @override
  Future<void> play(Uint8List wav) {
    _firstAudio ??= _sinceSend?.elapsed;
    return _inner.play(wav);
  }

  @override
  Future<void> stop() => _inner.stop();

  @override
  Future<void> dispose() => _inner.dispose();
}

Future<void> pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> waitUntil(
  WidgetTester tester,
  bool Function() done, {
  required Duration timeout,
  String? what,
}) async {
  final end = DateTime.now().add(timeout);
  while (!done()) {
    if (DateTime.now().isAfter(end)) fail('timed out waiting for $what');
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> tap(WidgetTester tester, Finder f) async {
  await tester.ensureVisible(f.first);
  await tester.pump();
  await tester.tap(f.first);
  await pumpFor(tester, const Duration(milliseconds: 800));
}

bool has(String text) => find.text(text).evaluate().isNotEmpty;

int _percentile(List<int> sorted, double p) =>
    sorted[((sorted.length - 1) * p).round()];

int _rssMb() => ProcessInfo.currentRss ~/ (1024 * 1024);

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('typed meetings with voice on', (tester) async {
    await app.runGame(
      overrides: [
        audioSinkFactoryProvider.overrideWithValue(_TimedSink.new),
        // In-memory saves: the developer's real career.json is never touched.
        saveRepositoryProvider.overrideWith(
          (ref) async => SaveRepository(MemorySaveStore()),
        ),
      ],
    );
    await waitUntil(
      tester,
      () => has('New career'),
      timeout: const Duration(seconds: 30),
      what: 'the menu',
    );
    final c = ProviderScope.containerOf(
      tester.element(find.byType(MaterialApp).first),
    );
    await c.read(profileProvider.future);
    await c.read(profileProvider.notifier).setVoicesOn(true);
    final rssStart = _rssMb();
    await tap(tester, find.text('New career'));
    await tap(tester, find.text('Start as Activist'));
    await waitUntil(
      tester,
      () => has('Start week'),
      timeout: const Duration(minutes: 15),
      what: 'the model',
    );
    expect(c.read(aiStatusProvider), AiStatus.ready);
    await waitUntil(
      tester,
      () => c.read(voiceProvider),
      timeout: const Duration(minutes: 2),
      what: 'the voice',
    );
    final rssReady = _rssMb();
    print(
      'EVAL voice rss at start $rssStart MB, model and voice ready $rssReady MB',
    );

    await tap(tester, find.text('Start week'));
    final turn = await c.read(meetingTurnProvider.future);
    Duration? firstSentence;
    turn.sentences.listen((_) => firstSentence ??= _sinceSend?.elapsed);

    final field = find.byKey(const ValueKey('meeting-text'));
    final met = <String>{};
    Future<bool> openMeeting() async {
      final meet = find.byWidgetPredicate(
        (w) =>
            w.key is ValueKey<String> &&
            (w.key! as ValueKey<String>).value.startsWith('meet-') &&
            !met.contains((w.key! as ValueKey<String>).value),
      );
      if (meet.evaluate().isEmpty) return false;
      met.add((meet.evaluate().first.widget.key! as ValueKey<String>).value);
      await tap(tester, meet);
      await waitUntil(
        tester,
        () => field.evaluate().isNotEmpty,
        timeout: const Duration(seconds: 20),
        what: 'the text field',
      );
      return true;
    }

    expect(await openMeeting(), isTrue);
    final audioMs = <int>[];
    final rss = <int>[rssReady];
    for (final (i, words) in _turns.indexed) {
      if (field.evaluate().isEmpty) {
        // The meeting is over: back to the week and meet someone else.
        if (has('Back to the week')) {
          await tap(tester, find.text('Back to the week'));
        }
        if (!await openMeeting()) {
          print('EVAL voice turn ${i + 1} skipped: no one left to meet');
          continue;
        }
      }
      firstSentence = null;
      _firstAudio = null;
      _sinceSend = Stopwatch()..start();
      tester.widget<TextField>(field).controller!.text = words;
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('meeting-send')));
      await tester.pump();
      await waitUntil(
        tester,
        () =>
            field.evaluate().isEmpty ||
            tester.widget<TextField>(field).enabled != false,
        timeout: const Duration(minutes: 3),
        what: 'the reply to "$words"',
      );
      final turnMs = _sinceSend!.elapsedMilliseconds;
      // Let the reply be spoken before the next turn (a new turn silences
      // the voice).
      final end = DateTime.now().add(const Duration(seconds: 15));
      while (_firstAudio == null && DateTime.now().isBefore(end)) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await pumpFor(tester, const Duration(seconds: 4));
      final audio = _firstAudio?.inMilliseconds;
      if (audio != null) audioMs.add(audio);
      rss.add(_rssMb());
      print(
        'EVAL voice turn ${i + 1} "$words": first sentence '
        '${firstSentence?.inMilliseconds} ms, first audio $audio ms, '
        'turn $turnMs ms, RSS ${rss.last} MB',
      );
    }

    final deltas = [for (var i = 1; i < rss.length; i++) rss[i] - rss[i - 1]];
    print(
      'EVAL voice rss per turn (MB): ${rss.join(' -> ')}; deltas ${deltas.join(', ')}',
    );
    audioMs.sort();
    expect(audioMs, isNotEmpty, reason: 'some reply was spoken');
    final p50 = _percentile(audioMs, 0.5);
    final p90 = _percentile(audioMs, 0.9);
    print(
      'EVAL voice first audio (n=${audioMs.length}): p50 $p50 ms, p90 $p90 '
      'ms, max ${audioMs.last} ms',
    );
    print(
      'EVAL gate first audio p90 <= ${firstAudioP90GateMs}ms: $p90 ms '
      '${p90 <= firstAudioP90GateMs ? 'PASS' : 'FAIL'}'
      '${Platform.isMacOS ? ' (reported only on macOS)' : ''}',
    );
    if (!Platform.isMacOS) {
      expect(p90, lessThanOrEqualTo(firstAudioP90GateMs));
    }
    await FlameAudio.bgm.stop();
    FlameAudio.bgm.dispose();
    await pumpFor(tester, const Duration(milliseconds: 500));
  }, timeout: const Timeout(Duration(minutes: 30)));
}
