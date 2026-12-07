/// Temporary WAV files for playback: one uniquely named file per clip,
/// deleted once played, all cleared on dispose and on the next start.
library;

import 'dart:io';
import 'dart:typed_data';

class ClipFiles {
  ClipFiles(Directory root) : _dir = Directory('${root.path}/voice_clips');

  final Directory _dir;
  var _next = 0;
  var _cleared = false;

  /// Writes [wav] to a new file and returns its path.
  Future<String> write(Uint8List wav) async {
    if (!_cleared) {
      _cleared = true;
      if (_dir.existsSync()) await _dir.delete(recursive: true);
    }
    await _dir.create(recursive: true);
    final file = File('${_dir.path}/clip_${_next++}.wav');
    await file.writeAsBytes(wav, flush: true);
    return file.path;
  }

  /// Deletes a played clip.
  Future<void> release(String path) async {
    try {
      await File(path).delete();
    } on FileSystemException {
      // Already gone.
    }
  }

  Future<void> dispose() async {
    try {
      if (_dir.existsSync()) await _dir.delete(recursive: true);
    } on FileSystemException {
      // Best effort.
    }
  }
}
