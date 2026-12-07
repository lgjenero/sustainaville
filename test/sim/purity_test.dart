import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('lib/sim has no flutter imports', () {
    final files = Directory('lib/sim')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'));
    expect(files, isNotEmpty);
    for (final f in files) {
      expect(
        f.readAsStringSync(),
        isNot(contains('package:flutter')),
        reason: f.path,
      );
    }
  });
}
