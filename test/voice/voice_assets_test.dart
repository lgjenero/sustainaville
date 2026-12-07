import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/voice/voice_engine.dart';

void main() {
  test('every voice in voices.json is a speaker the bundled model has', () {
    final model = jsonDecode(
      File('assets/voice/model/en_GB-vctk-medium.onnx.json').readAsStringSync(),
    ) as Map;
    final speakers = (model['speaker_id_map'] as Map).keys.toSet();
    final voices = jsonDecode(
      File('assets/content/voices.json').readAsStringSync(),
    ) as Map;
    for (final tag in ['f', 'm']) {
      final pool = (voices[tag] as List).cast<String>();
      expect(pool, isNotEmpty, reason: tag);
      expect(pool.where((id) => !speakers.contains(id)), isEmpty, reason: tag);
    }
    final f = (voices['f'] as List).toSet();
    expect(f.intersection((voices['m'] as List).toSet()), isEmpty);
  });

  group('installing the voice', () {
    late Directory dir;
    late List<String> loads;

    setUp(() {
      dir = Directory.systemTemp.createTempSync('voice_install');
      loads = [];
    });
    tearDown(() => dir.deleteSync(recursive: true));

    Future<ByteData> load(String asset) async {
      loads.add(asset);
      return ByteData.sublistView(Uint8List.fromList(utf8.encode(asset)));
    }

    test('copies every file once', () async {
      await SherpaVoiceEngine.install(dir, load);
      expect(loads, hasLength(3));
      await SherpaVoiceEngine.install(dir, load);
      expect(loads, hasLength(3), reason: 'already installed');
    });

    test('a deleted file is copied again', () async {
      await SherpaVoiceEngine.install(dir, load);
      File('${dir.path}/en_GB-vctk-medium.onnx').deleteSync();
      await SherpaVoiceEngine.install(dir, load);
      expect(loads, hasLength(6));
      expect(File('${dir.path}/en_GB-vctk-medium.onnx').existsSync(), isTrue);
    });

    test('an empty file is copied again', () async {
      await SherpaVoiceEngine.install(dir, load);
      File('${dir.path}/tokens.txt').writeAsBytesSync(const []);
      await SherpaVoiceEngine.install(dir, load);
      expect(File('${dir.path}/tokens.txt').lengthSync(), greaterThan(0));
    });
  });
}
