/// The microphone: 16 kHz mono samples, only while the player holds the mic.
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:record/record.dart';

import 'audio_session.dart';

const int listenSampleRate = 16000;

abstract class Microphone {
  /// Whether the app may record. With [ask], the player is asked the first
  /// time; without it, an unanswered question counts as no.
  Future<bool> permitted({bool ask = true});

  /// Starts recording; samples arrive as floats in -1..1.
  Future<Stream<Float32List>> start();

  Future<void> stop();

  Future<void> dispose();
}

/// 16-bit little-endian PCM → floats; an odd trailing byte is ignored.
Float32List pcm16ToFloat(Uint8List bytes) {
  final data = ByteData.sublistView(bytes);
  final out = Float32List(bytes.length ~/ 2);
  for (var i = 0; i < out.length; i++) {
    out[i] = data.getInt16(i * 2, Endian.little) / 32768.0;
  }
  return out;
}

class RecordMicrophone implements Microphone {
  final _recorder = AudioRecorder();

  @override
  Future<bool> permitted({bool ask = true}) =>
      _recorder.hasPermission(request: ask);

  @override
  Future<Stream<Float32List>> start() async {
    final bytes = await _recorder.startStream(
      const RecordConfig(
        encoder: AudioEncoder.pcm16bits,
        sampleRate: listenSampleRate,
        numChannels: 1,
        // The same category and options the players use (see
        // audio_session.dart), so starting to record changes nothing for
        // the music or the voice.
        iosConfig: IosRecordConfig(categoryOptions: recordCategoryOptions),
      ),
    );
    return bytes.map(pcm16ToFloat);
  }

  @override
  Future<void> stop() async {
    try {
      await _recorder.stop();
    } on Object {
      // Already stopped.
    }
  }

  @override
  Future<void> dispose() => _recorder.dispose();
}
