/// One audio session for the whole game, so the music, the characters'
/// voices and the microphone coexist.
///
/// On iOS the session is shared by every player and the recorder, and any
/// player given its own context resets it for all. So the music, the clicks
/// and the recorder all use this one: play-and-record (the mic can open
/// without changing the category under the music), out of the speaker rather
/// than the earpiece, mixed with other apps' audio. Other platforms have no
/// session to set.
///
/// Bluetooth: A2DP only, not `allowBluetooth`. `allowBluetooth` (HFP) lets a
/// play-and-record session route headphones such as AirPods into hands-free
/// mode, and since this session is play-and-record all the time, the music
/// and the voices would play in low-quality mono even when nobody is
/// talking. With A2DP the headphones keep hi-fi playback; the mic is the
/// device's own.
library;

import 'dart:developer';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:record/record.dart';

/// The recorder's iOS options, matching [gameAudioContext].
const List<IosAudioCategoryOption> recordCategoryOptions = [
  IosAudioCategoryOption.defaultToSpeaker,
  IosAudioCategoryOption.allowBluetoothA2DP,
  IosAudioCategoryOption.mixWithOthers,
];

/// The context every player uses (pass it to flame_audio's players too).
final AudioContext gameAudioContext = AudioContext(
  iOS: AudioContextIOS(
    category: AVAudioSessionCategory.playAndRecord,
    options: const {
      AVAudioSessionOptions.defaultToSpeaker,
      AVAudioSessionOptions.allowBluetoothA2DP,
      AVAudioSessionOptions.mixWithOthers,
    },
  ),
  // As flame_audio's default: never take audio focus from other apps.
  android: AudioContextConfig(focus: AudioContextConfigFocus.mixWithOthers)
      .buildAndroid(),
);

/// Sets [gameAudioContext] as the global session, once at startup. Never
/// throws: the game plays on with the platform's default session.
Future<void> configureAudioSession() async {
  if (kIsWeb || !Platform.isIOS) return;
  try {
    await AudioPlayer.global.setAudioContext(gameAudioContext);
  } on Object catch (e, s) {
    log('Audio session not set', error: e, stackTrace: s, name: 'audio');
  }
}
