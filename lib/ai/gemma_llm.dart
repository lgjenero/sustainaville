/// On-device Gemma 4 E2B via flutter_edge_ai and its LiteRT-LM engine.
///
/// The model ships inside the app (`assets/models/`). On iOS and macOS it
/// loads from the bundle in place; elsewhere the first launch copies it into
/// app storage, after which it loads from there.
library;

import 'dart:async';
import 'dart:developer';

import 'package:flutter_edge_ai/flutter_edge_ai.dart';
import 'package:flutter_edge_ai_litertlm/flutter_edge_ai_litertlm.dart';
import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/voice/model_install.dart';

const String gemmaModelAssetPath = 'assets/models/gemma-4-E2B-it.litertlm';

/// Loads the active model on [backend]. Replaced in tests.
typedef ModelLoader = Future<InferenceModel> Function({
  required PreferredBackend backend,
  required int maxTokens,
});

Future<InferenceModel> _loadActiveModel({
  required PreferredBackend backend,
  required int maxTokens,
}) => FlutterEdgeAi.getActiveModel(
  maxTokens: maxTokens,
  preferredBackend: backend,
);

class GemmaLlm implements StreamingLlmClient {
  GemmaLlm({
    this.maxTokens = 8192,
    this.preferredBackend = PreferredBackend.gpu,
    this.constrainedDecoding = false,
    ModelLoader? loadModel,
  }) : _loadModel = loadModel ?? _loadActiveModel;

  final ModelLoader _loadModel;

  /// Context window (prompt + reply). Prompts stay well below
  /// this; the headroom keeps long conversations from hitting the limit.
  final int maxTokens;
  final PreferredBackend preferredBackend;

  /// Whether answers are decoded under the request's JSON schema. On
  /// LiteRT-LM, opening a constrained session costs about 0.7 s every call
  /// (measured on an M1 Max: a whole classification takes 1.3 s with it,
  /// 0.6 s without, with the same answers), so it is off: the schema in the
  /// prompt, lenient parsing, validation and the hand-written fallbacks do
  /// the job.
  final bool constrainedDecoding;

  static bool _engineRegistered = false;

  InferenceModel? _model;
  Future<void>? _loading;

  /// Bumped by [close]; a load begun under an older value is not kept.
  var _generation = 0;
  Future<void> _tail = Future<void>.value();

  /// Registers the LiteRT-LM engine. Call once before anything else.
  static Future<void> initializeEngine() async {
    if (_engineRegistered) return;
    await FlutterEdgeAi.initialize(inferenceEngines: const [LiteRtLmEngine()]);
    _engineRegistered = true;
  }

  /// Makes the bundled model the active one. On iOS and macOS the bundle
  /// holds it as a plain file, which is registered where it is (no copy:
  /// 2.6 GB of storage saved, and on macOS no whole-file read into memory);
  /// LiteRT-LM keeps its caches in app support, never beside the model, so
  /// a read-only bundle is fine. Elsewhere, or with no such file, it is
  /// copied into app storage (skipped when already there). The builder
  /// treats a new path as a new source, so the bundle moving on an app
  /// update re-registers it, and it deletes an earlier copy of its own once
  /// the file is active. [onProgress] receives 0.0–1.0.
  Future<void> install({void Function(double progress)? onProgress}) async {
    await initializeEngine();
    final builder = FlutterEdgeAi.installModel(
      modelType: ModelType.gemma4,
      fileType: ModelFileType.litertlm,
    );
    final inPlace = bundledAssetFile(gemmaModelAssetPath);
    await (inPlace != null
            ? builder.fromFile(inPlace)
            : builder.fromAsset(gemmaModelAssetPath))
        .withProgress((percent) => onProgress?.call(percent / 100.0))
        .install();
  }

  /// The backend the loaded model actually runs on, as the engine reports it
  /// (it may fall back from GPU on its own). Null before load or when unknown.
  PreferredBackend? get activeBackend => _model?.activeBackend;

  /// Loads the model into memory (GPU first, CPU if the GPU path fails).
  Future<void> load() {
    final existing = _loading;
    if (existing != null) return existing;
    late final Future<void> loading;
    loading = _load().whenComplete(() {
      // A load from before [close] must not forget a newer one.
      if (identical(_loading, loading)) _loading = null;
    });
    return _loading = loading;
  }

  Future<void> _load() async {
    if (_model != null) return;
    final generation = _generation;
    InferenceModel model;
    try {
      model = await _loadModel(
        backend: preferredBackend,
        maxTokens: maxTokens,
      );
    } on Object catch (e) {
      if (preferredBackend == PreferredBackend.cpu) rethrow;
      if (generation != _generation) return;
      log('Gemma GPU load failed (${e.runtimeType}); retrying on CPU');
      model = await _loadModel(
        backend: PreferredBackend.cpu,
        maxTokens: maxTokens,
      );
    }
    // Closed while loading (given up after a timeout): a model that turns
    // up late is released at once rather than left in memory.
    if (generation != _generation) {
      await model.close();
      return;
    }
    _model = model;
  }

  @override
  Future<String> generate(LlmRequest request) => _serialized(() async {
    final session = await _openSession(request);
    try {
      return await session.getResponse();
    } on StructuredOutputException catch (e) {
      throw LlmException('structured output failed: ${e.runtimeType}');
    } finally {
      await session.close();
    }
  });

  @override
  Stream<String> generateStream(LlmRequest request) {
    // Cancelling (a reply cut off by the output check) ends the session, so
    // the model stops generating text nobody will hear.
    var cancelled = false;
    final controller = StreamController<String>(
      onCancel: () => cancelled = true,
    );
    _serialized(() async {
      try {
        // Given up while queued: no session, no prefill.
        if (cancelled) return;
        final session = await _openSession(request);
        try {
          await for (final chunk in session.getResponseAsync()) {
            if (cancelled) break;
            controller.add(chunk);
          }
        } finally {
          await session.close();
        }
      } on StructuredOutputException catch (e) {
        controller.addError(
          LlmException('structured output failed: ${e.runtimeType}'),
        );
      } catch (e, s) {
        controller.addError(e, s);
      } finally {
        await controller.close();
      }
    });
    return controller.stream;
  }

  /// A session with [request]'s settings, its query already added.
  Future<InferenceModelSession> _openSession(LlmRequest request) async {
    await load();
    final model = _model;
    if (model == null) throw const LlmException('model not loaded');

    final format = ResponseFormat.jsonSchema(request.jsonSchema);
    // Constrained decoding only when asked and the engine supports it;
    // otherwise the schema in the prompt plus lenient parsing does the job.
    final constrained = constrainedDecoding && model.refusalFor(format) == null;

    final session = await model.openSession(
      temperature: request.temperature,
      randomSeed: request.seed,
      systemInstruction: request.system,
      maxOutputTokens: request.maxOutputTokens,
      responseFormat: constrained ? format : null,
    );
    final prompt =
        '${request.prompt}\n\n'
        'Reply with ONLY one JSON object, no markdown, in this shape:\n'
        '${describeSchema(request.jsonSchema)}';
    await session.addQueryChunk(Message.text(text: prompt, isUser: true));
    return session;
  }

  /// One inference at a time: the engine is not reentrant.
  Future<T> _serialized<T>(Future<T> Function() action) {
    final previous = _tail;
    final done = Completer<void>();
    _tail = done.future;
    return previous.then((_) => action()).whenComplete(done.complete);
  }

  /// Releases the model, and any model still loading once it arrives.
  Future<void> close() async {
    _generation++;
    _loading = null;
    final model = _model;
    _model = null;
    await model?.close();
  }
}
