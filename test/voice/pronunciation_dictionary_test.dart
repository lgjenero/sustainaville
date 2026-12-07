import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/voice/pronunciation_dictionary.dart';
import 'package:sustainaville/voice/tokens.dart';

void main() {
  test('parses entries and looks up case-insensitively', () {
    final d = PronunciationDictionary.parse('hello\thəlˈəʊ\nit\'s\tɪts\n');
    expect(d.lookup('Hello'), 'həlˈəʊ');
    expect(d.lookup('HELLO'), 'həlˈəʊ');
    expect(d.lookup('nope'), isNull);
    expect(d.lookup('it’s'), d.lookup("it's"));
    expect(d.length, 2);
  });

  test('mid-sentence forms and pairs are separate lookups', () {
    final d = PronunciationDictionary.parse(
      'to\ttuː\n~to\ttə\nin the\tɪnðə\nin\tˈɪn\nthe\tðə\n',
    );
    expect(d.lookup('to'), 'tuː');
    expect(d.lookupWeak('To'), 'tə');
    expect(d.lookupWeak('in'), isNull);
    expect(d.lookupPair('In', 'THE'), 'ɪnðə');
    expect(d.lookupPair('the', 'in'), isNull);
    expect(d.length, 3, reason: 'only plain words count');
  });

  test('ignores blank and malformed lines', () {
    final d = PronunciationDictionary.parse('\nbad line\nok\tɒk\n');
    expect(d.length, 1);
    expect(d.lookup('ok'), 'ɒk');
  });

  test('loads the shipped dictionary', () {
    final d = PronunciationDictionary.fromGzip(
      File('assets/voice/en_gb_rp.dict.gz').readAsBytesSync(),
    );
    expect(d.length, greaterThanOrEqualTo(120000));
    expect(d.lookup('councillor'), isNotNull);
    expect(d.lookup('Sustainaville'), isNotNull);
  });

  test('merged vowels map to the private-use characters', () {
    expect(VoiceTokens.mergedVowels, {
      'aɪ': '\ue000',
      'aʊ': '\ue001',
      'ɔɪ': '\ue002',
      'eɪ': '\ue003',
      'oʊ': '\ue004',
    });
  });
}
