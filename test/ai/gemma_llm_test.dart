import 'dart:async';

import 'package:flutter_edge_ai/flutter_edge_ai.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/ai/gemma_llm.dart';
import 'package:sustainaville/ai/llm_client.dart';

class _FakeSession implements InferenceModelSession {
  _FakeSession(
    this.log,
    this.id, {
    this.responseGate,
    this.chunks = const ['{"reply": "hi"}'],
  });
  final List<String> log;
  final int id;
  final Future<void>? responseGate;
  final List<String> chunks;
  bool closed = false;

  @override
  Future<void> addQueryChunk(Message message) async {}

  @override
  Future<String> getResponse() async {
    log.add('start $id');
    await responseGate;
    log.add('end $id');
    return '{"reply": "hi"}';
  }

  @override
  Stream<String> getResponseAsync() async* {
    for (final chunk in chunks) {
      await Future<void>.delayed(Duration.zero);
      yield chunk;
    }
  }

  @override
  Future<void> close() async {
    closed = true;
    log.add('close $id');
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeModel implements InferenceModel {
  _FakeModel(this.fakeSessions, {this.activeBackend});
  final List<_FakeSession> fakeSessions;
  int opened = 0;
  final formats = <ResponseFormat?>[];

  @override
  final PreferredBackend? activeBackend;

  @override
  ResponseFormatUnsupportedException? refusalFor(ResponseFormat format) => null;

  @override
  Future<InferenceModelSession> openSession({
    double? temperature,
    int? randomSeed,
    int? topK,
    double? topP,
    String? loraPath,
    bool? enableVisionModality,
    bool? enableAudioModality,
    String? systemInstruction,
    bool enableThinking = false,
    List<Tool> tools = const [],
    int? maxOutputTokens,
    ResponseFormat? responseFormat,
  }) async {
    formats.add(responseFormat);
    return fakeSessions[opened++];
  }

  var closed = 0;

  @override
  Future<void> close() async => closed++;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

const _request = LlmRequest(
  system: 's',
  prompt: 'p',
  jsonSchema: {'type': 'object'},
);

void main() {
  test('calls run one at a time', () async {
    final log = <String>[];
    final gate = Completer<void>();
    final model = _FakeModel([
      _FakeSession(log, 1, responseGate: gate.future),
      _FakeSession(log, 2),
    ]);
    final llm = GemmaLlm(
      loadModel: ({required backend, required maxTokens}) async => model,
    );

    final first = llm.generate(_request);
    final second = llm.generate(_request);
    await pumpEventQueue();
    expect(log, ['start 1'], reason: 'the second call waits for the first');
    gate.complete();
    await Future.wait([first, second]);
    expect(log, ['start 1', 'end 1', 'close 1', 'start 2', 'end 2', 'close 2']);
  });

  test('decoding is constrained to the schema only when asked', () async {
    final plain = _FakeModel([_FakeSession([], 1)]);
    await GemmaLlm(
      loadModel: ({required backend, required maxTokens}) async => plain,
    ).generate(_request);
    expect(plain.formats, [null], reason: 'off by default: it is slow');

    final strict = _FakeModel([_FakeSession([], 1)]);
    await GemmaLlm(
      constrainedDecoding: true,
      loadModel: ({required backend, required maxTokens}) async => strict,
    ).generate(_request);
    expect(strict.formats.single, isNotNull);
  });

  test('a load that finishes after close is closed, not kept', () async {
    final arriving = Completer<InferenceModel>();
    final model = _FakeModel([]);
    final llm = GemmaLlm(
      loadModel: ({required backend, required maxTokens}) => arriving.future,
    );
    final loading = llm.load();
    await pumpEventQueue();
    await llm.close();
    arriving.complete(model);
    await loading;
    expect(model.closed, 1, reason: 'the late model is released at once');
    expect(llm.activeBackend, isNull);
  });

  test('load falls back to CPU when GPU throws', () async {
    final backends = <PreferredBackend>[];
    final llm = GemmaLlm(
      loadModel: ({required backend, required maxTokens}) async {
        backends.add(backend);
        if (backend == PreferredBackend.gpu) throw StateError('no gpu');
        return _FakeModel([]);
      },
    );
    await llm.load();
    expect(backends, [PreferredBackend.gpu, PreferredBackend.cpu]);
    await llm.load();
    expect(backends, hasLength(2), reason: 'load is idempotent');
  });

  test('activeBackend reports what the loaded model runs on', () async {
    final llm = GemmaLlm(
      loadModel: ({required backend, required maxTokens}) async =>
          _FakeModel([], activeBackend: PreferredBackend.cpu),
    );
    expect(llm.activeBackend, isNull, reason: 'nothing loaded yet');
    await llm.load();
    expect(
      llm.activeBackend,
      PreferredBackend.cpu,
      reason: 'GPU was requested; the engine fell back',
    );
    await llm.close();
    expect(llm.activeBackend, isNull);
  });

  test('a CPU-only load failure is rethrown', () async {
    final llm = GemmaLlm(
      preferredBackend: PreferredBackend.cpu,
      loadModel: ({required backend, required maxTokens}) async =>
          throw StateError('broken'),
    );
    await expectLater(llm.load(), throwsStateError);
  });

  test('cancelling the stream closes the session', () async {
    final log = <String>[];
    final session = _FakeSession(log, 1, chunks: ['a', 'b', 'c', 'd']);
    final llm = GemmaLlm(
      loadModel: ({required backend, required maxTokens}) async =>
          _FakeModel([session]),
    );
    final received = <String>[];
    final done = Completer<void>();
    late StreamSubscription<String> sub;
    sub = llm.generateStream(_request).listen((chunk) {
      received.add(chunk);
      sub.cancel();
      done.complete();
    });
    await done.future;
    await pumpEventQueue(times: 50);
    expect(received, ['a']);
    expect(session.closed, isTrue);
  });

  test('a stream cancelled while queued opens no session', () async {
    final log = <String>[];
    final gate = Completer<void>();
    final model = _FakeModel([
      _FakeSession(log, 1, responseGate: gate.future),
      _FakeSession(log, 2),
    ]);
    final llm = GemmaLlm(
      loadModel: ({required backend, required maxTokens}) async => model,
    );

    final first = llm.generate(_request);
    await pumpEventQueue();
    // Queued behind the first call, then given up before its turn.
    final sub = llm.generateStream(_request).listen((_) {});
    await pumpEventQueue();
    await sub.cancel();
    gate.complete();
    await first;
    await pumpEventQueue(times: 50);

    expect(model.opened, 1);
  });
}
