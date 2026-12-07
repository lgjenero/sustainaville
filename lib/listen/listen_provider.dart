/// Listening to the player: hold the mic to talk, let go to send.
library;

import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../game/providers.dart';
import '../voice/voice_provider.dart';
import 'listen_engine.dart';
import 'microphone.dart';

part 'listen_provider.freezed.dart';
part 'listen_provider.g.dart';

/// The longest single listen.
const Duration maxListen = Duration(seconds: 15);

@freezed
abstract class ListenState with _$ListenState {
  const factory ListenState({
    /// The recogniser is loaded.
    @Default(false) bool ready,

    /// The mic is held (the recogniser may still be loading).
    @Default(false) bool listening,

    /// The words heard so far in this listen.
    @Default('') String partial,

    /// The microphone was refused: typing only.
    @Default(false) bool denied,
  }) = _ListenState;
}

/// How the recogniser is started (overridden in tests).
@Riverpod(keepAlive: true)
Future<ListenEngine> Function() listenEngineFactory(Ref ref) =>
    SherpaListenEngine.start;

/// Where audio comes from (overridden in tests).
@Riverpod(keepAlive: true)
Microphone Function() microphoneFactory(Ref ref) => RecordMicrophone.new;

/// The longest single listen (shortened in tests).
@Riverpod(keepAlive: true)
Duration listenLimit(Ref ref) => maxListen;

/// "WHAT WOULD IT TAKE" → "What would it take".
String tidyHeard(String text) {
  final t = text.trim().toLowerCase();
  return t.isEmpty ? t : t[0].toUpperCase() + t.substring(1);
}

/// The recogniser and the mic, for push-to-talk.
///
/// The recogniser loads only with the profile's mic on and the microphone
/// allowed: in the background ([prepare]) when it already is, else on the
/// first [listen]. Turning the mic off releases it (memory beside the model
/// and the voice). Going to the background drops any listen and closes the
/// mic.
@Riverpod(keepAlive: true)
class Listen extends _$Listen {
  ListenEngine? _engine;
  Microphone? _mic;
  Future<void>? _starting;
  var _wanted = false;
  var _disposed = false;

  /// Bumped by every release; a start that finishes under an old value is
  /// thrown away.
  var _generation = 0;

  /// The current listen ends with true (keep the words) or false (drop them).
  Completer<bool>? _end;

  @override
  ListenState build() {
    final lifecycle = AppLifecycleListener(onHide: () => unawaited(cancel()));
    // Null while the profile loads: wait for it, neither on nor off.
    ref.listen(profileProvider.select((p) => p.value?.micOn), (_, on) {
      if (on == true) {
        if (_wanted) unawaited(prepare());
      } else if (on == false) {
        _release();
      }
    });
    ref.onDispose(() {
      _disposed = true;
      lifecycle.dispose();
      _release();
      unawaited(_mic?.dispose());
    });
    return const ListenState();
  }

  bool get _micOn => ref.read(profileProvider).value?.micOn ?? false;

  Microphone get _microphone => _mic ??= ref.read(microphoneFactoryProvider)();

  /// Loads the recogniser in the background if the mic is on and the
  /// microphone is already allowed; never asks for it. A failure leaves
  /// typing as the way to talk.
  Future<void> prepare() async {
    _wanted = true;
    if (!_micOn || _engine != null) return;
    final starting = _starting;
    if (starting != null) return starting;
    try {
      if (!await _microphone.permitted(ask: false)) return;
    } on Object catch (e) {
      log('Microphone permission unknown', error: e, name: 'listen');
      return;
    }
    if (!_micOn) return;
    return _starting ??= _start();
  }

  Future<void> _start() async {
    final generation = _generation;
    try {
      final watch = Stopwatch()..start();
      final engine = await ref.read(listenEngineFactoryProvider)();
      if (_disposed || generation != _generation) {
        await engine.dispose();
        return;
      }
      _engine = engine;
      state = state.copyWith(ready: true);
      assert(() {
        log(
          'recogniser loaded in ${watch.elapsedMilliseconds}ms: '
          'RSS ${ProcessInfo.currentRss ~/ (1024 * 1024)} MB',
          name: 'listen',
        );
        return true;
      }());
    } on Object catch (e, s) {
      log('Listening unavailable', error: e, stackTrace: s, name: 'listen');
      if (generation == _generation) _starting = null;
    }
  }

  void _release() {
    _generation++;
    _starting = null;
    final end = _end;
    if (end != null && !end.isCompleted) end.complete(false);
    final engine = _engine;
    _engine = null;
    if (!_disposed) {
      state = state.copyWith(ready: false, listening: false, partial: '');
    }
    if (engine != null) unawaited(engine.dispose());
  }

  /// Listens, favouring [hotwords], from the moment the mic is held until
  /// [stop] (let go), [cancel] or [maxListen]. Speech is silenced first.
  ///
  /// The words heard, tidied; null when nothing was heard, it was
  /// cancelled, the mic is off, the microphone was refused (then
  /// [ListenState.denied]), the recogniser could not load, the player let go
  /// before it was ready, or a listen is already running.
  Future<String?> listen(List<String> hotwords) async {
    if (!_micOn || state.listening || _end != null) return null;
    final end = _end = Completer<bool>();
    Microphone? open;
    try {
      try {
        await ref.read(voiceProvider.notifier).stop();
      } on Object catch (e) {
        log('Silencing speech failed', error: e, name: 'listen');
      }
      final mic = _microphone;
      if (!await mic.permitted()) {
        state = state.copyWith(denied: true);
        return null;
      }
      if (end.isCompleted) return null;
      state = state.copyWith(listening: true, partial: '', denied: false);
      _wanted = true;
      await (_starting ??= _start());
      final engine = _engine;
      if (engine == null || end.isCompleted) return null;
      await engine.begin(hotwords.join('\n'));
      if (end.isCompleted) return null;
      final audio = await (open = mic).start();
      var feeding = Future<void>.value();
      // Null until the listen ends; audio already heard is still fed when
      // the words are kept, so the last of them aren't lost.
      bool? kept;
      final sub = audio.listen((Float32List chunk) {
        feeding = feeding.then((_) async {
          if (kept == false) return;
          try {
            // Held: a pause after speech does not end the listen.
            final heard = await engine.feed(chunk);
            if (end.isCompleted) return;
            state = state.copyWith(partial: tidyHeard(heard.text));
          } on Object catch (e) {
            // The recogniser failed: end now rather than at the time limit.
            log('Feeding audio failed', error: e, name: 'listen');
            if (!end.isCompleted) end.complete(true);
          }
        });
      });
      final limit = Timer(
        ref.read(listenLimitProvider),
        () => end.isCompleted ? null : end.complete(true),
      );
      final keep = kept = await end.future;
      limit.cancel();
      // The mic is released as soon as the player lets go. No audio is
      // delivered after cancel(); its future is only cleanup.
      unawaited(sub.cancel());
      open = null;
      await mic.stop();
      await feeding.catchError(
        (Object e) => log('Feeding audio failed', error: e, name: 'listen'),
      );
      if (!identical(_engine, engine)) return null;
      final text = tidyHeard(await engine.finish());
      return keep && text.isNotEmpty ? text : null;
    } on Object catch (e, s) {
      log('Listening failed', error: e, stackTrace: s, name: 'listen');
      return null;
    } finally {
      // Never left recording, whatever went wrong.
      if (open != null) unawaited(open.stop());
      _end = null;
      if (!_disposed) state = state.copyWith(listening: false, partial: '');
    }
  }

  /// The player let go: stop listening and keep what was heard.
  Future<void> stop() async {
    final end = _end;
    if (end != null && !end.isCompleted) end.complete(true);
  }

  /// Stop listening now and drop what was heard.
  Future<void> cancel() async {
    final end = _end;
    if (end != null && !end.isCompleted) end.complete(false);
  }
}
