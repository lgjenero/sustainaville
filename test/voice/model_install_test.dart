import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/voice/model_install.dart';

void main() {
  group('flutterAssetsDir', () {
    test('iOS keeps the assets in App.framework beside the executable', () {
      expect(
        flutterAssetsDir(
          executable: '/var/containers/Bundle/Application/X/Runner.app/Runner',
          os: 'ios',
        ),
        '/var/containers/Bundle/Application/X/Runner.app/Frameworks/'
        'App.framework/flutter_assets',
      );
    });

    test('macOS keeps them in the framework Resources', () {
      expect(
        flutterAssetsDir(
          executable: '/Applications/sustainaville.app/Contents/MacOS/x',
          os: 'macos',
        ),
        '/Applications/sustainaville.app/Contents/Frameworks/'
        'App.framework/Resources/flutter_assets',
      );
    });

    test('other platforms have no asset files to read in place', () {
      expect(flutterAssetsDir(executable: '/x/y', os: 'android'), isNull);
      expect(flutterAssetsDir(executable: '/x/y', os: 'linux'), isNull);
    });
  });

  group('bundled model files', () {
    late Directory root;
    late Directory bundle;
    late Directory copy;
    late List<String> loads;

    Future<ByteData> load(String asset) async {
      loads.add(asset);
      return ByteData.sublistView(Uint8List.fromList([1, 2, 3]));
    }

    setUp(() {
      root = Directory.systemTemp.createTempSync('model_install');
      bundle = Directory('${root.path}/flutter_assets')..createSync();
      copy = Directory('${root.path}/support/listen');
      loads = [];
      addTearDown(() => root.deleteSync(recursive: true));
    });

    void bundleFile(String key, List<int> bytes) => File('${bundle.path}/$key')
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes);

    test('bundledAssetFile finds a non-empty asset in the bundle', () {
      bundleFile('assets/models/m.litertlm', [1]);
      bundleFile('assets/models/empty.litertlm', []);
      expect(
        bundledAssetFile('assets/models/m.litertlm', assetsDir: bundle.path),
        '${bundle.path}/assets/models/m.litertlm',
      );
      expect(
        bundledAssetFile(
          'assets/models/empty.litertlm',
          assetsDir: bundle.path,
        ),
        isNull,
      );
      expect(
        bundledAssetFile('assets/models/none.litertlm', assetsDir: bundle.path),
        isNull,
      );
      expect(
        bundledAssetFile('assets/models/m.litertlm'),
        isNull,
        reason: 'flutter test has no app bundle',
      );
    });

    test('model files in the bundle are used in place: nothing copied, and '
        'an earlier copy is removed', () async {
      bundleFile('assets/listen/model/a.onnx', [1]);
      bundleFile('assets/listen/model/b.txt', [2]);
      copy.createSync(recursive: true);
      File('${copy.path}/a.onnx').writeAsBytesSync([9]);

      final dir = await installModelFiles(
        copy,
        assetDir: 'assets/listen/model',
        files: const ['a.onnx', 'b.txt'],
        version: 'v1',
        load: load,
        assetsDir: bundle.path,
      );

      expect(dir.path, '${bundle.path}/assets/listen/model');
      expect(loads, isEmpty);
      expect(copy.existsSync(), isFalse, reason: 'the old copy is freed');
    });

    test('a file missing from the bundle falls back to the copy', () async {
      bundleFile('assets/listen/model/a.onnx', [1]);

      final dir = await installModelFiles(
        copy,
        assetDir: 'assets/listen/model',
        files: const ['a.onnx', 'b.txt'],
        version: 'v1',
        load: load,
        assetsDir: bundle.path,
      );

      expect(dir.path, copy.path);
      expect(loads, [
        'assets/listen/model/a.onnx',
        'assets/listen/model/b.txt',
      ]);
      expect(File('${copy.path}/b.txt').lengthSync(), 3);
    });
  });
}
