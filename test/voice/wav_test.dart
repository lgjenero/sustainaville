import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/voice/wav.dart';

void main() {
  test('16-bit mono PCM WAV', () {
    final wav = encodeWav(Float32List.fromList([0, 1, -1]), 22050);
    expect(wav.length, 44 + 6);
    expect(String.fromCharCodes(wav.sublist(0, 4)), 'RIFF');
    expect(String.fromCharCodes(wav.sublist(8, 12)), 'WAVE');
    final data = ByteData.sublistView(wav);
    expect(data.getUint32(4, Endian.little), 36 + 6, reason: 'RIFF chunk size');
    expect(data.getUint16(20, Endian.little), 1, reason: 'PCM');
    expect(data.getUint16(22, Endian.little), 1, reason: 'mono');
    expect(data.getUint32(24, Endian.little), 22050);
    expect(data.getUint16(34, Endian.little), 16);
    expect(String.fromCharCodes(wav.sublist(36, 40)), 'data');
    expect(data.getUint32(40, Endian.little), 6);
    expect(
      [
        data.getInt16(44, Endian.little),
        data.getInt16(46, Endian.little),
        data.getInt16(48, Endian.little),
      ],
      [0, 32767, -32767],
    );
  });

  test('clips out-of-range samples', () {
    final data = ByteData.sublistView(
      encodeWav(Float32List.fromList([2.5, -3]), 16000),
    );
    expect(data.getInt16(44, Endian.little), 32767);
    expect(data.getInt16(46, Endian.little), -32767);
  });
}
