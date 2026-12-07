import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/voice/clip_files.dart';

void main() {
  late Directory root;

  setUp(() => root = Directory.systemTemp.createTempSync('clips_test'));
  tearDown(() {
    if (root.existsSync()) root.deleteSync(recursive: true);
  });

  test('each clip gets its own file, deleted once played', () async {
    final clips = ClipFiles(root);
    final a = await clips.write(Uint8List.fromList([1, 2, 3]));
    final b = await clips.write(Uint8List.fromList([4]));
    expect(a, isNot(b), reason: 'consecutive clips never share a path');
    expect(File(a).readAsBytesSync(), [1, 2, 3]);
    await clips.release(a);
    expect(File(a).existsSync(), isFalse);
    expect(File(b).existsSync(), isTrue);
  });

  test('dispose removes every clip left behind', () async {
    final clips = ClipFiles(root);
    await clips.write(Uint8List.fromList([1]));
    await clips.write(Uint8List.fromList([2]));
    await clips.dispose();
    expect(root.listSync(recursive: true).whereType<File>(), isEmpty);
  });

  test('a fresh start clears clips from a previous run', () async {
    final stale = File('${root.path}/voice_clips/clip_old.wav')
      ..createSync(recursive: true);
    final clips = ClipFiles(root);
    await clips.write(Uint8List.fromList([1]));
    expect(stale.existsSync(), isFalse);
  });
}
