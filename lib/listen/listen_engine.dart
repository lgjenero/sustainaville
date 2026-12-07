/// Speech recognition on device: the sherpa-onnx streaming Zipformer, in a
/// worker isolate, told the meeting's words for each listen.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sherpa_onnx/sherpa_onnx.dart' as sherpa;
import 'package:sustainaville/listen/microphone.dart';
import 'package:sustainaville/voice/model_install.dart';
import 'package:sustainaville/voice/worker_client.dart';

/// What the recogniser has heard so far.
typedef Heard = ({String text, bool endpoint});

abstract class ListenEngine {
  /// A new listen, favouring [hotwords] (one upper-case phrase per line).
  Future<void> begin(String hotwords);

  /// Feeds microphone samples; returns what has been heard so far, and
  /// whether the speaker has stopped (a pause after speech).
  Future<Heard> feed(Float32List samples);

  /// No more audio: the final words.
  Future<String> finish();

  Future<void> dispose();
}

class SherpaListenEngine implements ListenEngine {
  SherpaListenEngine._(this._worker);

  static const _assetDir = 'assets/listen/model';
  static const _files = [
    'encoder.onnx',
    'decoder.onnx',
    'joiner.onnx',
    'tokens.txt',
    'bpe.vocab',
  ];

  /// Bump when the bundled model changes, so a copy is made again (where
  /// it is not read in place; see installModelFiles).
  static const _modelVersion = 'zipformer-en-2023-06-26-int8';

  final WorkerClient _worker;

  static Future<SherpaListenEngine> start() async {
    final dir = await installModelFiles(
      Directory('${(await getApplicationSupportDirectory()).path}/listen'),
      assetDir: _assetDir,
      files: _files,
      version: _modelVersion,
      load: rootBundle.load,
    );
    final worker = await WorkerClient.spawn(
      _work,
      (ready, responses) => (ready: ready, responses: responses, dir: dir.path),
    );
    return SherpaListenEngine._(worker);
  }

  Future<Map<String, dynamic>> _ask(Object Function(int id) message) async =>
      jsonDecode(utf8.decode(await _worker.request(message)))
          as Map<String, dynamic>;

  @override
  Future<void> begin(String hotwords) =>
      _ask((id) => (id: id, op: 'begin', text: hotwords, audio: null));

  @override
  Future<Heard> feed(Float32List samples) async {
    final r = await _ask(
      (id) => (
        id: id,
        op: 'feed',
        text: '',
        audio: TransferableTypedData.fromList([samples]),
      ),
    );
    return (text: r['text'] as String, endpoint: r['endpoint'] as bool);
  }

  @override
  Future<String> finish() async =>
      (await _ask(
            (id) => (id: id, op: 'finish', text: '', audio: null),
          ))['text']
          as String;

  @override
  Future<void> dispose() => _worker.close();
}

typedef _Args = ({SendPort ready, SendPort responses, String dir});

typedef _Message = ({
  int id,
  String op,
  String text,
  TransferableTypedData? audio,
});

/// Silence fed before the microphone's first audio: without it the model
/// misses the first words.
const double _leadIn = 0.4;

void _work(_Args args) {
  final sherpa.OnlineRecognizer recognizer;
  try {
    sherpa.initBindings();
    String file(String name) => '${args.dir}/$name';
    recognizer = sherpa.OnlineRecognizer(
      sherpa.OnlineRecognizerConfig(
        model: sherpa.OnlineModelConfig(
          transducer: sherpa.OnlineTransducerModelConfig(
            encoder: file('encoder.onnx'),
            decoder: file('decoder.onnx'),
            joiner: file('joiner.onnx'),
          ),
          tokens: file('tokens.txt'),
          numThreads: 2,
          debug: false,
          modelingUnit: 'bpe',
          bpeVocab: file('bpe.vocab'),
        ),
        decodingMethod: 'modified_beam_search',
        hotwordsScore: 2.0,
        rule2MinTrailingSilence: 1.2,
      ),
    );
  } on Object catch (e) {
    args.ready.send('$e');
    return;
  }

  sherpa.OnlineStream? stream;
  final requests = ReceivePort();
  args.ready.send(requests.sendPort);

  void reply(int id, Map<String, Object> body) => args.responses.send((
    id: id,
    wav: TransferableTypedData.fromList([utf8.encode(jsonEncode(body))]),
    error: null,
  ));

  void decode(sherpa.OnlineStream s) {
    while (recognizer.isReady(s)) {
      recognizer.decode(s);
    }
  }

  requests.listen((message) {
    if (message == workerCloseMessage) {
      stream?.free();
      recognizer.free();
      requests.close();
      return;
    }
    if (message is! _Message) return;
    try {
      switch (message.op) {
        case 'begin':
          // Freed first, so a failed start never leaves a freed stream behind.
          stream?.free();
          stream = null;
          // Per-listen words: one phrase per '/'.
          final s = stream = recognizer.createStream(
            hotwords: message.text.split('\n').join('/'),
          );
          s.acceptWaveform(
            samples: Float32List((listenSampleRate * _leadIn).round()),
            sampleRate: listenSampleRate,
          );
          reply(message.id, const {});
        case 'feed':
          final s = stream;
          if (s == null) throw StateError('no listen begun');
          s.acceptWaveform(
            samples: message.audio!.materialize().asFloat32List(),
            sampleRate: listenSampleRate,
          );
          decode(s);
          reply(message.id, {
            'text': recognizer.getResult(s).text,
            'endpoint': recognizer.isEndpoint(s),
          });
        case 'finish':
          final s = stream;
          if (s == null) {
            reply(message.id, {'text': ''});
            return;
          }
          s.inputFinished();
          decode(s);
          final text = recognizer.getResult(s).text;
          s.free();
          stream = null;
          reply(message.id, {'text': text});
      }
    } on Object catch (e) {
      args.responses.send((id: message.id, wav: null, error: '$e'));
    }
  });
}
