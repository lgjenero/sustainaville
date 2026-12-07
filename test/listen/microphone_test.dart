import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/listen/microphone.dart';

void main() {
  test('16-bit little-endian samples become floats in -1..1', () {
    final bytes = Uint8List.fromList([
      0x00,
      0x00,
      0xff,
      0x7f,
      0x00,
      0x80,
      0x01,
    ]);
    final f = pcm16ToFloat(bytes);
    expect(f, hasLength(3), reason: 'an odd trailing byte is ignored');
    expect(f[0], 0);
    expect(f[1], closeTo(1.0, 0.0001));
    expect(f[2], closeTo(-1.0, 0.0001));
  });
}
