import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Imports lib/sim and lib/dialogue must never use: they stay pure Dart with
/// no I/O.
final _forbidden = RegExp(r'''import\s+['"](package:flutter|dart:io)''');

final _import = RegExp(
  r'''^\s*(?:import|export)\s+['"]([^'"]+)['"]''',
  multiLine: true,
);

/// Every project file [roots] import, directly or not, roots included.
Set<String> _closure(Iterable<String> roots) {
  final seen = <String>{};
  final todo = [...roots];
  while (todo.isNotEmpty) {
    final path = File(todo.removeLast()).absolute.uri
        .normalizePath()
        .toFilePath();
    if (!seen.add(path)) continue;
    for (final m in _import.allMatches(File(path).readAsStringSync())) {
      final uri = m.group(1)!;
      if (uri.startsWith('package:sustainaville/')) {
        todo.add('lib/${uri.substring('package:sustainaville/'.length)}');
      } else if (!uri.contains(':')) {
        todo.add(File(path).parent.uri.resolve(uri).toFilePath());
      }
    }
  }
  return seen;
}

void main() {
  test('forbidden import pattern catches flutter and dart:io', () {
    expect(_forbidden.hasMatch("import 'dart:io';"), isTrue);
    expect(
      _forbidden.hasMatch('import "package:flutter/foundation.dart";'),
      isTrue,
    );
    expect(_forbidden.hasMatch("import 'dart:math';"), isFalse);
  });

  for (final dir in const ['lib/sim', 'lib/dialogue']) {
    test('$dir has no flutter or dart:io imports', () {
      final files = Directory(dir)
          .listSync(recursive: true)
          .whereType<File>()
          .where((f) => f.path.endsWith('.dart'));
      expect(files, isNotEmpty);
      for (final f in files) {
        expect(
          _forbidden.hasMatch(f.readAsStringSync()),
          isFalse,
          reason: f.path,
        );
      }
    });
  }

  test('everything lib/dialogue imports is pure too', () {
    final roots = Directory('lib/dialogue')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))
        .map((f) => f.path);
    final files = _closure(roots);
    expect(files.where((f) => f.contains('/lib/ai/')), isNotEmpty);
    for (final f in files) {
      expect(
        _forbidden.hasMatch(File(f).readAsStringSync()),
        isFalse,
        reason: f,
      );
    }
  });
}
