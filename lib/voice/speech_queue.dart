/// Speaks sentences in order: synthesises the next sentence while the
/// current one plays, and goes silent at once on [SpeechQueue.stop].
library;

import 'dart:collection';
import 'dart:developer';
import 'dart:typed_data';

import 'package:sustainaville/voice/character_voice.dart';
import 'package:sustainaville/voice/audio_sink.dart';
import 'package:sustainaville/voice/voice_engine.dart';

class SpeechQueue {
  SpeechQueue(this.engine, this.sink);

  final VoiceEngine engine;
  final AudioSink sink;

  final _items = Queue<(String, CharacterVoice)>();
  var _generation = 0;
  var _running = false;

  /// Whether sentences are being synthesised or played.
  bool get speaking => _running;

  void say(String sentence, CharacterVoice voice) {
    _items.add((sentence, voice));
    if (!_running) _run();
  }

  /// Silences the current sentence and forgets the rest; anything still
  /// being synthesised from before is dropped.
  Future<void> stop() async {
    _generation++;
    _items.clear();
    _running = false;
    await sink.stop();
  }

  Future<Uint8List?> _synthesize((String, CharacterVoice) item) => engine
      .synthesize(item.$1, item.$2)
      .then<Uint8List?>(
        (wav) => wav,
        onError: (Object e) {
          log('Speech failed', error: e);
          return null;
        },
      );

  Future<void> _run() async {
    _running = true;
    final generation = _generation;
    Future<Uint8List?>? upcoming = _items.isEmpty
        ? null
        : _synthesize(_items.removeFirst());
    while (upcoming != null) {
      final wav = await upcoming;
      if (generation != _generation) return;
      // Start on the next sentence before playing this one.
      upcoming = _items.isEmpty ? null : _synthesize(_items.removeFirst());
      if (wav != null && wav.isNotEmpty) {
        await sink.play(wav);
        if (generation != _generation) return;
      }
      if (upcoming == null && _items.isNotEmpty) {
        upcoming = _synthesize(_items.removeFirst());
      }
    }
    _running = false;
  }
}
