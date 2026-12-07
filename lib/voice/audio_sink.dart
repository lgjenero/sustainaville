/// Where synthesised speech is played.
library;

import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sustainaville/listen/audio_session.dart';
import 'package:sustainaville/voice/clip_files.dart';

abstract class AudioSink {
  /// Plays [wav]; completes when playback ends or is stopped.
  Future<void> play(Uint8List wav);

  /// Stops playback at once.
  Future<void> stop();

  /// Releases the player.
  Future<void> dispose();
}

/// A position updater that never polls.
class _NoPositionUpdater extends PositionUpdater {
  _NoPositionUpdater({required super.getPosition});

  @override
  void start() {}

  @override
  void stop() {}
}

class AudioPlayersSink implements AudioSink {
  AudioPlayersSink() {
    // Speech never needs a playback position; the default updater would tick
    // on every frame while playing.
    _player.positionUpdater = _NoPositionUpdater(
      getPosition: _player.getCurrentPosition,
    );
    _player.onPlayerComplete.listen((_) => _finish());
  }

  final _player = AudioPlayer();
  Completer<void>? _playing;

  /// The session context last given to the player.
  AudioContext? _context;

  void _finish() {
    final p = _playing;
    _playing = null;
    if (p != null && !p.isCompleted) p.complete();
  }

  ClipFiles? _clips;

  /// Each clip goes to its own temporary file (audioplayers' BytesSource
  /// would leave one file per sentence behind on iOS, macOS and Linux), and
  /// the file is deleted once the clip has played.
  @override
  Future<void> play(Uint8List wav) async {
    _finish();
    final done = _playing = Completer<void>();
    String? path;
    try {
      final clips = _clips ??= ClipFiles(await getTemporaryDirectory());
      path = await clips.write(wav);
      // The game's session as it is now (see audio_session.dart): a player
      // left on an older context would reset it on iOS. Only on a change,
      // so iOS is not re-asked to set the category every sentence.
      final ctx = currentGameAudioContext();
      if (!identical(ctx, _context)) {
        _context = ctx;
        await _player.setAudioContext(ctx);
      }
      await _player.play(DeviceFileSource(path, mimeType: 'audio/wav'));
    } on Object catch (e) {
      debugPrint('voice playback failed: $e');
      _finish();
    }
    await done.future;
    if (path != null) await _clips?.release(path);
  }

  /// Never throws: a failing audio device must not stall the game.
  @override
  Future<void> stop() async {
    _finish();
    try {
      await _player.stop();
    } on Object catch (e) {
      debugPrint('voice stop failed: $e');
    }
  }

  var _disposed = false;

  /// Safe to call more than once.
  @override
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    _finish();
    try {
      await _player.dispose();
    } on Object catch (e) {
      debugPrint('voice player dispose failed: $e');
    }
    await _clips?.dispose();
  }
}
