import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/voice/character_voice.dart';
import 'package:sustainaville/voice/audio_sink.dart';
import 'package:sustainaville/voice/speech_queue.dart';
import 'package:sustainaville/voice/voice_engine.dart';

class _FakeEngine implements VoiceEngine {
  final requests = <String>[];
  final pending = <String, Completer<Uint8List>>{};

  @override
  Future<Uint8List> synthesize(String sentence, CharacterVoice voice) {
    requests.add(sentence);
    return (pending[sentence] = Completer<Uint8List>()).future;
  }

  void finish(String sentence) =>
      pending[sentence]!.complete(Uint8List.fromList(sentence.codeUnits));

  @override
  Future<void> dispose() async {}
}

class _FakeSink implements AudioSink {
  final played = <String>[];
  Completer<void>? playing;
  var stops = 0;

  @override
  Future<void> play(Uint8List wav) {
    played.add(String.fromCharCodes(wav));
    return (playing = Completer<void>()).future;
  }

  void finishPlaying() => playing!.complete();

  @override
  Future<void> stop() async {
    stops++;
    final p = playing;
    if (p != null && !p.isCompleted) p.complete();
  }

  @override
  Future<void> dispose() async {}
}

const _voice = CharacterVoice(speaker: 'p226', speed: 1);

void main() {
  late _FakeEngine engine;
  late _FakeSink sink;
  late SpeechQueue queue;

  setUp(() {
    engine = _FakeEngine();
    sink = _FakeSink();
    queue = SpeechQueue(engine, sink);
  });

  test(
    'plays sentences in order, synthesising the next while one plays',
    () async {
      queue
        ..say('One.', _voice)
        ..say('Two.', _voice)
        ..say('Three.', _voice);
      await pumpEventQueue();
      expect(engine.requests, ['One.']);
      engine.finish('One.');
      await pumpEventQueue();
      expect(sink.played, ['One.']);
      expect(engine.requests, [
        'One.',
        'Two.',
      ], reason: 'next sentence synthesised during playback');
      engine.finish('Two.');
      await pumpEventQueue();
      expect(sink.played, [
        'One.',
      ], reason: 'waits for the current sentence to finish');
      sink.finishPlaying();
      await pumpEventQueue();
      expect(sink.played, ['One.', 'Two.']);
      engine.finish('Three.');
      await pumpEventQueue();
      sink.finishPlaying();
      await pumpEventQueue();
      expect(sink.played, ['One.', 'Two.', 'Three.']);
      sink.finishPlaying();
      await pumpEventQueue();
      expect(queue.speaking, isFalse);
    },
  );

  test(
    'stop silences at once and drops sentences still being synthesised',
    () async {
      queue
        ..say('One.', _voice)
        ..say('Two.', _voice)
        ..say('Three.', _voice);
      await pumpEventQueue();
      engine.finish('One.');
      await pumpEventQueue();
      expect(queue.speaking, isTrue);
      await queue.stop();
      expect(sink.stops, 1);
      engine.finish('Two.');
      await pumpEventQueue();
      expect(sink.played, [
        'One.',
      ], reason: 'nothing from before stop plays after it');
      expect(queue.speaking, isFalse);

      queue.say('Fresh.', _voice);
      await pumpEventQueue();
      engine.finish('Fresh.');
      await pumpEventQueue();
      expect(sink.played, [
        'One.',
        'Fresh.',
      ], reason: 'the queue works again after stop');
    },
  );

  test('empty audio and synthesis errors are skipped', () async {
    queue
      ..say('Silent.', _voice)
      ..say('After.', _voice);
    await pumpEventQueue();
    engine.pending['Silent.']!.complete(Uint8List(0));
    await pumpEventQueue();
    engine.pending['After.']!.completeError(StateError('boom'));
    await pumpEventQueue();
    expect(sink.played, isEmpty);
    expect(queue.speaking, isFalse);
  });
}
