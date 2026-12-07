import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Imports lib/sim and lib/dialogue must never use: they stay pure Dart with
/// no I/O.
final _forbidden = RegExp(r'''import\s+['"](package:flutter|dart:io)''');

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
}
