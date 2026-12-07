/// The characters' voices for the running game.
library;

import 'dart:async';
import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/voice/audio_sink.dart';
import 'package:sustainaville/voice/character_voice.dart';
import 'package:sustainaville/voice/speech_queue.dart';
import 'package:sustainaville/voice/voice_engine.dart';

part 'voice_provider.g.dart';

/// Required attribution for the voice (CC BY 4.0, see
/// assets/voice/model/MODEL_CARD).
const String voiceCredits =
    'Voices: Piper en_GB-vctk-medium (converted for sherpa-onnx), trained on '
    'the CSTR VCTK Corpus (University of Edinburgh) and fine-tuned from a '
    'voice trained on Hi-Fi TTS (NVIDIA); both datasets CC BY 4.0 — '
    'creativecommons.org/licenses/by/4.0';

/// The speech engine's licence.
const String speechEngineCredits =
    'Speech engine: sherpa-onnx (k2-fsa), Apache License 2.0.';

/// How the voice engine is started (overridden in tests).
@Riverpod(keepAlive: true)
Future<VoiceEngine> Function() voiceEngineFactory(Ref ref) =>
    SherpaVoiceEngine.start;

/// Where speech is played (overridden in tests).
@Riverpod(keepAlive: true)
AudioSink Function() audioSinkFactory(Ref ref) => AudioPlayersSink.new;

/// State: whether the voice is ready to speak.
///
/// The engine is loaded only while the profile has voices on: turning them
/// off releases it (memory beside Gemma), turning them back on loads it
/// again once the game has asked for voices. Speech stops when the app is
/// hidden.
@Riverpod(keepAlive: true)
class Voice extends _$Voice {
  SpeechQueue? _queue;
  Future<void>? _starting;
  var _wanted = false;
  var _disposed = false;

  /// Bumped by every release; a start that finishes under an old value is
  /// thrown away.
  var _generation = 0;

  @override
  bool build() {
    final lifecycle = AppLifecycleListener(onHide: stop);
    // Null while the profile loads: wait for it, neither on nor off.
    ref.listen(profileProvider.select((p) => p.value?.voicesOn), (_, on) {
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
    });
    return false;
  }

  bool get _voicesOn => ref.read(profileProvider).value?.voicesOn ?? false;

  /// Starts the engine once, if voices are on (or as soon as the profile
  /// has loaded with them on). A failure leaves the game silent, not broken.
  Future<void> prepare() {
    _wanted = true;
    if (!_voicesOn) return Future.value();
    return _starting ??= _start();
  }

  Future<void> _start() async {
    final generation = _generation;
    try {
      final engine = await ref.read(voiceEngineFactoryProvider)();
      if (_disposed || generation != _generation) {
        await engine.dispose();
        return;
      }
      _queue = SpeechQueue(engine, ref.read(audioSinkFactoryProvider)());
      state = true;
    } on Object catch (e, s) {
      log('Voice unavailable', error: e, stackTrace: s);
      if (generation == _generation) _starting = null;
    }
  }

  void _release() {
    _generation++;
    _starting = null;
    final queue = _queue;
    _queue = null;
    if (!_disposed) state = false;
    if (queue == null) return;
    unawaited(
      queue.stop().whenComplete(
        () => Future.wait([queue.sink.dispose(), queue.engine.dispose()]),
      ),
    );
  }

  /// Speaks [sentence] after anything already queued, unless voices are off
  /// or the engine isn't ready.
  void say(String sentence, CharacterVoice voice) {
    final queue = _queue;
    if (queue == null) return;
    if (!_voicesOn) return;
    queue.say(sentence, voice);
  }

  /// Silences speech now.
  Future<void> stop() async => _queue?.stop();
}
