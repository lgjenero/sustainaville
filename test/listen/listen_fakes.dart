/// A scripted recogniser and microphone for push-to-talk tests.
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:sustainaville/listen/listen_engine.dart';
import 'package:sustainaville/listen/microphone.dart';

class ListenLog {
  final events = <String>[];
}

/// The recogniser, scripted.
class FakeListenEngine implements ListenEngine {
  FakeListenEngine(this.log);
  final ListenLog log;

  /// What each feed has heard so far; the last entry repeats.
  List<Heard> heard = [
    (text: 'WHAT', endpoint: false),
    (text: 'WHAT WOULD IT TAKE', endpoint: false),
  ];
  String last = 'WHAT WOULD IT TAKE';
  var feeds = 0;
  var disposed = false;

  /// Feeds throw.
  var failFeed = false;

  /// When set, each feed waits for it (the recogniser is busy).
  Completer<void>? feedGate;

  @override
  Future<void> begin(String hotwords) async =>
      log.events.add('begin:$hotwords');

  @override
  Future<Heard> feed(Float32List samples) async {
    await feedGate?.future;
    if (failFeed) throw StateError('feed failed');
    final h = heard[feeds.clamp(0, heard.length - 1)];
    feeds++;
    return h;
  }

  @override
  Future<String> finish() async {
    log.events.add('finish');
    return last;
  }

  @override
  Future<void> dispose() async => disposed = true;
}

/// The recorder, scripted: [granted] is null until the player is asked.
class FakeMicrophone implements Microphone {
  FakeMicrophone(this.log);
  final ListenLog log;
  bool? granted;

  /// The player's answer when asked.
  var answer = true;

  /// When set, asking waits for it (the permission prompt is up).
  Completer<void>? askGate;

  /// When set, starting waits for it (the recorder is opening).
  Completer<void>? startGate;
  StreamController<Float32List>? audio;

  void say() => audio!.add(Float32List(1600));

  @override
  Future<bool> permitted({bool ask = true}) async {
    if (granted == null && ask) {
      log.events.add('asked');
      await askGate?.future;
      granted = answer;
    }
    return granted ?? false;
  }

  @override
  Future<Stream<Float32List>> start() async {
    log.events.add('mic on');
    await startGate?.future;
    return (audio = StreamController<Float32List>()).stream;
  }

  @override
  Future<void> stop() async {
    log.events.add('mic off');
    // Not awaited: a closed stream's done future may only complete on a
    // real event-loop turn, which widget tests never take.
    unawaited(audio?.close());
  }

  @override
  Future<void> dispose() async {}
}
