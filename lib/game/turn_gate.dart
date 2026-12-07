/// Whether a meeting turn is in flight, so background model work (run-start
/// flavour) can keep out of its way.
library;

import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'turn_gate.g.dart';

/// Meeting turns in flight. A turn runs through [run]; others watch [busy],
/// wait for [idle], or hear each turn start on [started].
class TurnGate {
  int _active = 0;
  Completer<void>? _idle;
  final _started = StreamController<void>.broadcast(sync: true);

  /// Whether a meeting turn is in flight.
  bool get busy => _active > 0;

  /// Completes once no turn is in flight.
  Future<void> get idle =>
      busy ? (_idle ??= Completer<void>()).future : Future<void>.value();

  /// An event, delivered at once, each time a turn starts.
  Stream<void> get started => _started.stream;

  /// Runs [turn], [busy] until it ends.
  Future<T> run<T>(Future<T> Function() turn) async {
    _active++;
    if (!_started.isClosed) _started.add(null);
    try {
      return await turn();
    } finally {
      if (--_active == 0) {
        _idle?.complete();
        _idle = null;
      }
    }
  }
}

/// The session's meeting turns, shared by the turn runner and flavour.
@Riverpod(keepAlive: true)
TurnGate turnGate(Ref ref) => TurnGate();
