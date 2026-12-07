/// Copying a bundled model to app storage, once per version.
library;

import 'dart:io';
import 'dart:typed_data';

/// Copies [files] from [assetDir] (via [load]) into [dir] unless they are all
/// there, non-empty, for [version].
Future<Directory> installModelFiles(
  Directory dir, {
  required String assetDir,
  required List<String> files,
  required String version,
  required Future<ByteData> Function(String asset) load,
}) async {
  final marker = File('${dir.path}/VERSION');
  bool present(String f) {
    final file = File('${dir.path}/$f');
    return file.existsSync() && file.lengthSync() > 0;
  }

  if (marker.existsSync() &&
      marker.readAsStringSync() == version &&
      files.every(present)) {
    return dir;
  }
  dir.createSync(recursive: true);
  if (marker.existsSync()) marker.deleteSync();
  for (final f in files) {
    final data = await load('$assetDir/$f');
    await File('${dir.path}/$f').writeAsBytes(
      data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
    );
  }
  marker.writeAsStringSync(version);
  return dir;
}
