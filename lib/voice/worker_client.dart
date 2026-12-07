/// Request/response messaging with a worker isolate: each request gets an
/// id, a worker that dies fails everything outstanding (and every later
/// request), and closing asks the worker to free its resources before it is
/// killed.
library;

import 'dart:async';
import 'dart:isolate';
import 'dart:typed_data';

/// Sent to the worker to ask it to free what it holds and exit.
const String workerCloseMessage = 'close';

/// The worker's answer to request `id`: WAV bytes or an error.
typedef WorkerResponse = ({int id, TransferableTypedData? wav, String? error});

class WorkerClient {
  WorkerClient._(
    this._isolate,
    this._requests,
    this._responses,
    this._exitPort,
    Stream<Object?> exits,
  ) {
    _responses.listen(_onResponse);
    exits.listen((_) {
      if (!_exited.isCompleted) _exited.complete();
      _fail('voice worker stopped');
    });
  }

  final Isolate _isolate;
  final SendPort _requests;
  final ReceivePort _responses;
  final ReceivePort _exitPort;
  final _pending = <int, Completer<Uint8List>>{};
  final _exited = Completer<void>();
  var _nextId = 0;
  String? _dead;

  /// Spawns [entry] with the args [makeArgs] builds from the worker's ready
  /// and response ports. The worker sends its request port on ready, or an
  /// error string if it could not start.
  static Future<WorkerClient> spawn<A>(
    void Function(A args) entry,
    A Function(SendPort ready, SendPort responses) makeArgs,
  ) async {
    final ready = ReceivePort();
    final responses = ReceivePort();
    final exitPort = ReceivePort();
    // Exits and uncaught errors (which end the isolate) both mean "gone".
    final exits = exitPort.asBroadcastStream();
    final isolate = await Isolate.spawn(
      entry,
      makeArgs(ready.sendPort, responses.sendPort),
      onExit: exitPort.sendPort,
      onError: exitPort.sendPort,
    );
    final result = await Future.any<Object?>([
      ready.first,
      exits.first.then((_) => 'voice worker exited while starting'),
    ]);
    ready.close();
    if (result is! SendPort) {
      isolate.kill(priority: Isolate.immediate);
      responses.close();
      exitPort.close();
      throw StateError('voice worker failed to start: $result');
    }
    return WorkerClient._(isolate, result, responses, exitPort, exits);
  }

  /// Whether the worker has stopped or been closed.
  bool get isDead => _dead != null;

  /// Sends the message [build] makes for a fresh id; completes with the
  /// worker's answer.
  Future<Uint8List> request(Object Function(int id) build) {
    final dead = _dead;
    if (dead != null) return Future.error(StateError(dead));
    final id = _nextId++;
    final done = Completer<Uint8List>();
    _pending[id] = done;
    _requests.send(build(id));
    return done.future;
  }

  void _onResponse(Object? message) {
    if (message is! WorkerResponse) return;
    final done = _pending.remove(message.id);
    if (done == null) return;
    final wav = message.wav;
    if (wav != null) {
      done.complete(wav.materialize().asUint8List());
    } else {
      done.completeError(StateError(message.error ?? 'request failed'));
    }
  }

  void _fail(String reason) {
    _dead ??= reason;
    for (final done in _pending.values) {
      done.completeError(StateError(reason));
    }
    _pending.clear();
  }

  var _closed = false;

  /// Asks the worker to free its resources and exit; kills it if it hasn't
  /// within [grace]. Safe to call more than once.
  Future<void> close({Duration grace = const Duration(seconds: 2)}) async {
    if (_closed) return;
    _closed = true;
    if (!_exited.isCompleted) _requests.send(workerCloseMessage);
    _fail('voice engine disposed');
    await _exited.future.timeout(grace, onTimeout: () {});
    _isolate.kill(priority: Isolate.immediate);
    _responses.close();
    _exitPort.close();
  }
}
