import 'dart:isolate';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/voice/worker_client.dart';

typedef _Args = ({SendPort ready, SendPort responses, SendPort? cleanup});

/// Echoes the request's bytes; 'die' kills the worker without answering.
void _echoWorker(_Args args) {
  final requests = ReceivePort();
  args.ready.send(requests.sendPort);
  requests.listen((message) {
    if (message == workerCloseMessage) {
      args.cleanup?.send('freed');
      requests.close();
      return;
    }
    final (id, text) = message as (int, String);
    if (text == 'die') Isolate.current.kill(priority: Isolate.immediate);
    if (text == 'throw') throw StateError('boom');
    args.responses.send((
      id: id,
      wav: TransferableTypedData.fromList([Uint8List.fromList(text.codeUnits)]),
      error: null,
    ));
  });
}

void _failingWorker(_Args args) => args.ready.send('no model');

void _crashingWorker(_Args args) => throw StateError('crashed while starting');

Future<WorkerClient> _spawn(void Function(_Args) entry, {SendPort? cleanup}) =>
    WorkerClient.spawn<_Args>(
      entry,
      (ready, responses) =>
          (ready: ready, responses: responses, cleanup: cleanup),
    );

void main() {
  test('answers each request', () async {
    final client = await _spawn(_echoWorker);
    addTearDown(client.close);
    expect(
      String.fromCharCodes(await client.request((id) => (id, 'hi'))),
      'hi',
    );
    expect(
      String.fromCharCodes(await client.request((id) => (id, 'there'))),
      'there',
    );
  });

  test(
    'a worker that dies fails the outstanding request and every later one',
    () async {
      final client = await _spawn(_echoWorker);
      addTearDown(client.close);
      await expectLater(client.request((id) => (id, 'die')), throwsStateError);
      expect(client.isDead, isTrue);
      await expectLater(client.request((id) => (id, 'hi')), throwsStateError);
    },
  );

  test('an uncaught error in the worker fails the request', () async {
    final client = await _spawn(_echoWorker);
    addTearDown(client.close);
    await expectLater(client.request((id) => (id, 'throw')), throwsStateError);
  });

  test(
    'a worker that reports a failure, or crashes, while starting is an error',
    () async {
      await expectLater(_spawn(_failingWorker), throwsStateError);
      await expectLater(_spawn(_crashingWorker), throwsStateError);
    },
  );

  test('closing lets the worker free its resources first', () async {
    final cleanup = ReceivePort();
    addTearDown(cleanup.close);
    final client = await _spawn(_echoWorker, cleanup: cleanup.sendPort);
    final freed = cleanup.first;
    await client.close();
    expect(await freed, 'freed');
    await expectLater(client.request((id) => (id, 'hi')), throwsStateError);
    await client.close();
  });
}
