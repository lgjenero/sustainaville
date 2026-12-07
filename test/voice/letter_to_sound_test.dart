import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/voice/letter_to_sound.dart';

import 'voice_fixtures.dart';

void main() {
  final symbols = loadVoiceSymbols();

  test('guesses pronounceable phonemes for unknown words', () {
    for (final w in [
      'Gorringe',
      'xyzzy',
      'Thistlewaite',
      'quibbleton',
      'Ffrench',
      'aaa',
    ]) {
      final p = letterToSound(w);
      expect(p, isNotEmpty, reason: w);
      for (final r in p.runes) {
        expect(symbols, contains(String.fromCharCode(r)), reason: '$w → $p');
      }
    }
  });

  test('common patterns', () {
    expect(letterToSound('ship'), contains('ʃ'));
    expect(letterToSound('nation'), contains('ʃən'));
    expect(letterToSound('cat'), startsWith('k'));
    expect(letterToSound('city'), startsWith('s'));
    expect(letterToSound('gem'), startsWith('dʒ'));
    expect(
      letterToSound('night'),
      contains('\ue000'),
      reason: 'igh → merged aɪ',
    );
  });

  test('non-letters give nothing', () {
    expect(letterToSound(''), '');
    expect(letterToSound('123'), '');
  });
}
