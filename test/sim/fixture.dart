import 'dart:io';

import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';

const _files = [
  'archetypes',
  'clauses',
  'bills',
  'events',
  'donors',
  'campaigns',
  'codex',
  'lines',
  'tunables',
  'world',
  'voices',
];

/// Loads the fixture content pack from test/fixtures/content.
ContentPack loadFixturePack() => parseContent({
  for (final f in _files)
    '$f.json': File('test/fixtures/content/$f.json').readAsStringSync(),
});
