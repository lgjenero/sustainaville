import 'dart:io';

import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';

/// Loads the fixture content pack from test/fixtures/content.
ContentPack loadFixturePack() => parseContent({
  for (final f in contentFileNames)
    '$f.json': File('test/fixtures/content/$f.json').readAsStringSync(),
});
