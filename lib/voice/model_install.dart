/// Bundled models: read in place from the app bundle where the platform
/// keeps Flutter's assets as real files (iOS, macOS), else copied to app
/// storage once per version.
///
/// In place saves the copy's disk space (the model, voice and recogniser
/// would otherwise be stored twice: once in the bundle, once copied) and,
/// on macOS, a copy that reads each asset whole into memory first.
library;

import 'dart:io';
import 'dart:typed_data';

/// Where the app bundle keeps Flutter's assets as files: iOS and macOS. Null
/// elsewhere (Android keeps them inside the APK). [executable] and [os] are
/// the running app's unless given (tests).
String? flutterAssetsDir({String? executable, String? os}) {
  final exe = executable ?? Platform.resolvedExecutable;
  final exeDir = File(exe).parent;
  return switch (os ?? Platform.operatingSystem) {
    // Runner.app/Runner → Runner.app/Frameworks/App.framework/flutter_assets
    'ios' => '${exeDir.path}/Frameworks/App.framework/flutter_assets',
    // X.app/Contents/MacOS/X →
    // X.app/Contents/Frameworks/App.framework/Resources/flutter_assets
    'macos' =>
      '${exeDir.parent.path}/Frameworks/App.framework/Resources/'
          'flutter_assets',
    _ => null,
  };
}

/// The asset [key] as a non-empty file in the app bundle (under [assetsDir],
/// by default [flutterAssetsDir]), or null when there is none, as under
/// `flutter test` or on Android.
String? bundledAssetFile(String key, {String? assetsDir}) {
  final base = assetsDir ?? flutterAssetsDir();
  if (base == null) return null;
  final file = File('$base/$key');
  try {
    return file.existsSync() && file.lengthSync() > 0 ? file.path : null;
  } on FileSystemException {
    return null;
  }
}

/// The directory holding [files] from [assetDir]: the bundle's own when
/// every file is there in place (under [assetsDir], by default
/// [flutterAssetsDir]; an earlier copy in [dir] is then deleted), else
/// [dir], copied into via [load] unless they are all there, non-empty, for
/// [version].
Future<Directory> installModelFiles(
  Directory dir, {
  required String assetDir,
  required List<String> files,
  required String version,
  required Future<ByteData> Function(String asset) load,
  String? assetsDir,
}) async {
  final base = assetsDir ?? flutterAssetsDir();
  if (base != null &&
      files.every(
        (f) => bundledAssetFile('$assetDir/$f', assetsDir: base) != null,
      )) {
    try {
      if (dir.existsSync()) dir.deleteSync(recursive: true);
    } on FileSystemException {
      // Only space: the bundle's files are what is read.
    }
    return Directory('$base/$assetDir');
  }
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
