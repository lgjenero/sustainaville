/// Speech synthesis for the characters' voices: the Dart phonemizer and the
/// Piper `en_GB-vctk-medium` voice through sherpa-onnx, in a worker isolate
/// so synthesis never blocks the UI.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sherpa_onnx/sherpa_onnx.dart' as sherpa;
import 'package:sustainaville/voice/character_voice.dart';
import 'package:sustainaville/voice/model_install.dart';
import 'package:sustainaville/voice/phonemizer.dart';
import 'package:sustainaville/voice/pronunciation_dictionary.dart';
import 'package:sustainaville/voice/wav.dart';
import 'package:sustainaville/voice/worker_client.dart';

abstract class VoiceEngine {
  /// [sentence] spoken in [voice], as WAV bytes (empty when there is
  /// nothing to say).
  Future<Uint8List> synthesize(String sentence, CharacterVoice voice);

  Future<void> dispose();
}

class SherpaVoiceEngine implements VoiceEngine {
  SherpaVoiceEngine._(this._worker);

  static const _assetDir = 'assets/voice/model';
  static const _files = [
    'en_GB-vctk-medium.onnx',
    'tokens.txt',
    'en_GB-vctk-medium.onnx.json',
  ];

  /// Bump when the bundled voice changes, so a copy is made again.
  static const _modelVersion = 'piper-vctk-medium@613b6e5';

  final WorkerClient _worker;

  /// Finds the voice (in the bundle in place, else copied to app storage if
  /// needed; see installModelFiles), then starts the worker.
  static Future<SherpaVoiceEngine> start() async {
    final dir = await install(
      Directory('${(await getApplicationSupportDirectory()).path}/voice'),
      rootBundle.load,
    );
    final config = jsonDecode(
      File('${dir.path}/${_files[2]}').readAsStringSync(),
    ) as Map<String, dynamic>;
    final dictionary = await rootBundle.load('assets/voice/en_gb_rp.dict.gz');
    final worker = await WorkerClient.spawn(
      _work,
      (ready, responses) => (
        ready: ready,
        responses: responses,
        model: '${dir.path}/${_files[0]}',
        tokens: '${dir.path}/${_files[1]}',
        speakers: (config['speaker_id_map'] as Map).cast<String, int>(),
        noiseScale: ((config['inference'] as Map)['noise_scale'] as num)
            .toDouble(),
        noiseW: ((config['inference'] as Map)['noise_w'] as num).toDouble(),
        dictionary: TransferableTypedData.fromList([
          dictionary.buffer.asUint8List(),
        ]),
      ),
    );
    return SherpaVoiceEngine._(worker);
  }

  /// Copies the voice files from [load] into [dir] unless they are all there
  /// for the current version.
  @visibleForTesting
  static Future<Directory> install(
    Directory dir,
    Future<ByteData> Function(String asset) load,
  ) => installModelFiles(
    dir,
    assetDir: _assetDir,
    files: _files,
    version: _modelVersion,
    load: load,
  );

  @override
  Future<Uint8List> synthesize(String sentence, CharacterVoice voice) =>
      _worker.request(
        (id) => (
          id: id,
          text: sentence,
          speaker: voice.speaker,
          speed: voice.speed,
        ),
      );

  @override
  Future<void> dispose() => _worker.close();
}

typedef _WorkerArgs = ({
  SendPort ready,
  SendPort responses,
  String model,
  String tokens,
  Map<String, int> speakers,
  double noiseScale,
  double noiseW,
  TransferableTypedData dictionary,
});

void _work(_WorkerArgs args) {
  final sherpa.OfflineTts tts;
  final Phonemizer phonemizer;
  try {
    sherpa.initBindings();
    phonemizer = Phonemizer(
      PronunciationDictionary.fromGzip(
        args.dictionary.materialize().asUint8List(),
      ),
    );
    tts = sherpa.OfflineTts(
      sherpa.OfflineTtsConfig(
        model: sherpa.OfflineTtsModelConfig(
          vits: sherpa.OfflineTtsVitsModelConfig(
            model: args.model,
            tokens: args.tokens,
            noiseScale: args.noiseScale,
            noiseScaleW: args.noiseW,
          ),
          numThreads: 2,
        ),
      ),
    );
  } on Object catch (e) {
    args.ready.send('$e');
    return;
  }
  final requests = ReceivePort();
  args.ready.send(requests.sendPort);
  requests.listen((message) {
    if (message == workerCloseMessage) {
      tts.free();
      requests.close();
      return;
    }
    if (message is! ({int id, String text, String speaker, double speed})) {
      return;
    }
    try {
      final sid = args.speakers[message.speaker];
      if (sid == null) {
        throw StateError('the voice model has no speaker ${message.speaker}');
      }
      final sentences = phonemizer.phonemize(message.text);
      final Uint8List wav;
      if (sentences.isEmpty) {
        wav = Uint8List(0);
      } else {
        final audio = tts.generateWithConfig(
          text: '',
          config: sherpa.OfflineTtsGenerationConfig(
            sid: sid,
            speed: message.speed,
            tokens: sentences,
          ),
        );
        wav = audio.samples.isEmpty
            ? Uint8List(0)
            : encodeWav(audio.samples, audio.sampleRate);
      }
      args.responses.send((
        id: message.id,
        wav: TransferableTypedData.fromList([wav]),
        error: null,
      ));
    } on Object catch (e) {
      args.responses.send((id: message.id, wav: null, error: '$e'));
    }
  });
}
