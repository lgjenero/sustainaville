/// Listening to the player: hold the mic to talk, let go to stop; the words
/// wait in the field to be corrected and sent.
library;

import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../game/ai_status.dart';
import '../game/providers.dart';
import '../voice/voice_provider.dart';
import 'audio_session.dart';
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

    /// The recogniser could not load: no listening this session (typing
    /// only), rather than "Didn't catch that" on every hold.
    @Default(false) bool unavailable,
  }) = _ListenState;
}

/// How a listen ended.
enum ListenEnd {
  /// Words were heard and returned.
  heard,

  /// The mic was open but no words were made out.
  nothingHeard,

  /// Let go (or the touch was taken, as by the permission prompt) before
  /// the mic was recording.
  neverStarted,

  /// The microphone was refused.
  denied,

  /// Dropped: cancelled, the app hidden, the mic turned off or the AI gone.
  dropped,

  /// The recogniser could not load or failed.
  failed,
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

  /// How the last listen ended (null before the first).
  ListenEnd? lastEnd;

  /// The current listen ends with true (keep the words) or false (drop them).
  Completer<bool>? _end;

  /// What [_end] was completed with.
  bool? _endKept;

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
    // A refusal forgotten (the mic turned on again in settings).
    ref.listen(profileProvider.select((p) => p.value?.micDenied), (_, no) {
      if (no == false && state.denied) state = state.copyWith(denied: false);
    });
    // Talking is gone with the model: so is the recogniser's memory.
    ref.listen(aiStatusProvider, (_, status) {
      if (status == AiStatus.failed) _release();
    });
    ref.onDispose(() {
      _disposed = true;
      lifecycle.dispose();
      _release();
      unawaited(_mic?.dispose());
    });
    return const ListenState();
  }

  /// The mic is on, not refused, and the model is ready to hear words.
  bool get _mayListen {
    final p = ref.read(profileProvider).value;
    return p != null &&
        p.micOn &&
        !p.micDenied &&
        !state.denied &&
        !state.unavailable &&
        ref.read(aiStatusProvider) == AiStatus.ready;
  }

  Microphone get _microphone => _mic ??= ref.read(microphoneFactoryProvider)();

  /// Loads the recogniser in the background if the mic is on, the model is
  /// ready and the microphone is already allowed; never asks for it. A
  /// failure leaves typing as the way to talk.
  Future<void> prepare() async {
    _wanted = true;
    if (!_mayListen || _engine != null) return;
    final starting = _starting;
    if (starting != null) return starting;
    try {
      if (!await _microphone.permitted(ask: false)) return;
    } on Object catch (e) {
      log('Microphone permission unknown', error: e, name: 'listen');
      return;
    }
    if (!_mayListen) return;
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
      if (generation == _generation) {
        _starting = null;
        // Off for the session: a model that failed to load once will again.
        if (!_disposed) state = state.copyWith(unavailable: true);
      }
    }
  }

  /// Frees the recogniser (leaving the career screen); any listen is
  /// dropped. The next [prepare] or [listen] loads it again.
  void release() {
    _wanted = false;
    _release();
  }

  void _release() {
    _generation++;
    _starting = null;
    _complete(false);
    final engine = _engine;
    _engine = null;
    if (!_disposed) {
      state = state.copyWith(ready: false, listening: false, partial: '');
    }
    if (engine != null) unawaited(engine.dispose());
  }

  void _complete(bool keep) {
    final end = _end;
    if (end == null || end.isCompleted) return;
    _endKept = keep;
    end.complete(keep);
  }

  /// Listens, favouring [hotwords], from the moment the mic is held until
  /// [stop] (let go), [cancel] or [maxListen]. Speech is silenced first.
  ///
  /// The words heard, tidied, or null; [lastEnd] says why (nothing heard,
  /// let go before recording began, refused, dropped, failed). Null without
  /// a [lastEnd] when a listen is already running.
  Future<String?> listen(List<String> hotwords) async {
    if (state.listening || _end != null) return null;
    if (!_mayListen) {
      lastEnd = ListenEnd.neverStarted;
      return null;
    }
    final end = _end = Completer<bool>();
    _endKept = null;
    // Ended before the mic was recording: let go, or dropped.
    ListenEnd early() =>
        _endKept == false ? ListenEnd.dropped : ListenEnd.neverStarted;
    var result = ListenEnd.failed;
    Microphone? open;
    try {
      try {
        await ref.read(voiceProvider.notifier).stop();
      } on Object catch (e) {
        log('Silencing speech failed', error: e, name: 'listen');
      }
      final mic = _microphone;
      if (!await mic.permitted()) {
        result = ListenEnd.denied;
        state = state.copyWith(denied: true);
        // Remembered, so the mic stays hidden after a relaunch.
        try {
          await ref.read(profileProvider.notifier).setMicDenied(true);
        } on Object catch (e) {
          log('Saving the refusal failed', error: e, name: 'listen');
        }
        return null;
      }
      // Mic permission is requested only on the first mic tap, so the
      // session turns record-capable only now that it is granted (it stays
      // so; see audio_session.dart). Never throws.
      await ref.read(audioSessionProvider).enableRecording();
      if (end.isCompleted) {
        result = early();
        return null;
      }
      state = state.copyWith(listening: true, partial: '', denied: false);
      _wanted = true;
      await (_starting ??= _start());
      final engine = _engine;
      if (end.isCompleted) {
        result = early();
        return null;
      }
      if (engine == null) return null;
      await engine.begin(hotwords.join('\n'));
      if (end.isCompleted) {
        result = early();
        return null;
      }
      final audio = await (open = mic).start();
      // Let go while the mic was opening: closed (below) before any audio.
      if (end.isCompleted) {
        result = early();
        return null;
      }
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
            _complete(true);
          }
        });
      });
      final limit = Timer(ref.read(listenLimitProvider), () => _complete(true));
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
      if (!keep || !identical(_engine, engine)) {
        result = ListenEnd.dropped;
        return null;
      }
      final text = tidyHeard(await engine.finish());
      result = text.isEmpty ? ListenEnd.nothingHeard : ListenEnd.heard;
      return text.isEmpty ? null : text;
    } on Object catch (e, s) {
      log('Listening failed', error: e, stackTrace: s, name: 'listen');
      result = ListenEnd.failed;
      return null;
    } finally {
      lastEnd = result;
      // Never left recording, whatever went wrong.
      if (open != null) unawaited(open.stop());
      _end = null;
      if (!_disposed) state = state.copyWith(listening: false, partial: '');
    }
  }

  /// The player let go: stop listening and keep what was heard.
  Future<void> stop() async => _complete(true);

  /// Stop listening now and drop what was heard.
  Future<void> cancel() async => _complete(false);
}
