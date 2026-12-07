/// One audio session for the whole game, so the music, the characters'
/// voices and the microphone coexist.
///
/// On iOS the session is shared by every player and the recorder, and any
/// player given its own context resets it for all (audioplayers applies a
/// player's context globally, and flame_audio applies one on every click).
/// So every player takes [currentGameAudioContext] at the moment it plays.
///
/// From launch the session is plain playback, mixed with other apps' audio.
/// Microphone permission is requested only on the first mic tap (a global
/// constraint), and an input-capable category from launch risks iOS asking
/// about the mic, and changes the audio route for every player, before the
/// player has chosen to talk. So the session moves to
/// play-and-record only on the first mic hold once permission is granted
/// ([GameAudioSession.enableRecording]), and stays there for the rest of the
/// run so the route does not flip on every hold. Other platforms have no
/// session to set.
///
/// Bluetooth: A2DP only, not `allowBluetooth`. `allowBluetooth` (HFP) lets a
/// play-and-record session route headphones such as AirPods into hands-free
/// mode, and the music and the voices would play in low-quality mono even
/// when nobody is talking. With A2DP the headphones keep hi-fi playback; the
/// mic is the device's own.
library;

import 'dart:developer';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:record/record.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'audio_session.g.dart';

/// The recorder's iOS options, matching [recordAudioContext].
const List<IosAudioCategoryOption> recordCategoryOptions = [
  IosAudioCategoryOption.defaultToSpeaker,
  IosAudioCategoryOption.allowBluetoothA2DP,
  IosAudioCategoryOption.mixWithOthers,
];

// As flame_audio's default: never take audio focus from other apps.
final _android = AudioContextConfig(
  focus: AudioContextConfigFocus.mixWithOthers,
).buildAndroid();

/// The session from launch until the mic is first held: playback only.
final AudioContext playbackAudioContext = AudioContext(
  iOS: AudioContextIOS(
    category: AVAudioSessionCategory.playback,
    options: const {AVAudioSessionOptions.mixWithOthers},
  ),
  android: _android,
);

/// The session from the first mic hold on: the mic can open without
/// changing the category under the music, out of the speaker rather than
/// the earpiece.
final AudioContext recordAudioContext = AudioContext(
  iOS: AudioContextIOS(
    category: AVAudioSessionCategory.playAndRecord,
    options: const {
      AVAudioSessionOptions.defaultToSpeaker,
      AVAudioSessionOptions.allowBluetoothA2DP,
      AVAudioSessionOptions.mixWithOthers,
    },
  ),
  android: _android,
);

/// Sets [ctx] as iOS's global session. Never throws: the game plays on with
/// whatever session it has.
Future<void> _applyGlobally(AudioContext ctx) async {
  if (kIsWeb || !Platform.isIOS) return;
  try {
    await AudioPlayer.global.setAudioContext(ctx);
  } on Object catch (e, s) {
    log('Audio session not set', error: e, stackTrace: s, name: 'audio');
  }
}

/// Which session the game is in: playback, then record-capable for good
/// once the mic has been held with permission.
class GameAudioSession {
  GameAudioSession({Future<void> Function(AudioContext ctx)? apply})
    : _apply = apply ?? _applyGlobally;

  final Future<void> Function(AudioContext ctx) _apply;
  var _recordCapable = false;

  /// The context every player must use now.
  AudioContext get context =>
      _recordCapable ? recordAudioContext : playbackAudioContext;

  /// Sets the current session, once at startup.
  Future<void> configure() => _apply(context);

  /// Moves to play-and-record before the mic first opens; later calls do
  /// nothing. Call only once microphone permission is granted.
  Future<void> enableRecording() async {
    if (_recordCapable) return;
    _recordCapable = true;
    await _apply(recordAudioContext);
  }
}

/// The game's one session.
final GameAudioSession gameAudioSession = GameAudioSession();

/// The context for a player about to play (clicks, music, voices): pass it
/// every time, so no player resets the session to an older category.
AudioContext currentGameAudioContext() => gameAudioSession.context;

/// The game's session, for the mic (overridden in tests).
@Riverpod(keepAlive: true)
GameAudioSession audioSession(Ref ref) => gameAudioSession;

/// Sets the launch session. Never throws.
Future<void> configureAudioSession() => gameAudioSession.configure();
