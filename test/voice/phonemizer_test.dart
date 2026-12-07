import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/voice/phonemizer.dart';
import 'package:sustainaville/voice/pronunciation_dictionary.dart';

import 'voice_fixtures.dart';

void main() {
  final dictionary = PronunciationDictionary.fromGzip(
    File('assets/voice/en_gb_rp.dict.gz').readAsBytesSync(),
  );
  final phonemizer = Phonemizer(dictionary);
  final symbols = loadVoiceSymbols();

  void allValid(List<List<String>> sentences, String text) {
    for (final s in sentences) {
      expect(s, isNotEmpty, reason: text);
      for (final t in s) {
        expect(t.runes, hasLength(1), reason: '"$t" in $text');
        expect(
          symbols,
          contains(t),
          reason: 'U+${t.runes.first.toRadixString(16)} in $text',
        );
      }
    }
  }

  test('matches espeak for a simple sentence', () {
    final row = loadReferenceFixture().firstWhere(
      (r) => r.text == 'Good evening.',
    );
    expect(phonemizer.phonemize(row.text), row.sentences);
  });

  test('every token is one symbol the voice knows', () {
    for (final text in [
      'Good evening, Inspector. I was in the study; nobody saw me!',
      'Begging your pardon, but I saw the doctor near the grand hall after dinner.',
      'Lady Ashworth’s maid — Miss Gorringe — left at 10:30.',
      'Was it the BBC? Quite impossible…',
    ]) {
      allValid(phonemizer.phonemize(text), text);
    }
  });

  test('possessives, contractions and hyphens resolve', () {
    for (final w in ["Ashworth's", "o'clock", "couldn't", 'well-known']) {
      final p = phonemizer.pronounce(w);
      expect(p, isNotEmpty, reason: w);
      final entry = dictionary.lookup(w);
      if (entry != null) expect(p, entry, reason: w);
    }
  });

  test('capitals are case-insensitive; short unknown acronyms are spelled', () {
    expect(phonemizer.pronounce('THE'), phonemizer.pronounce('the'));
    final spelled = phonemizer.pronounce('QXZ');
    expect(
      spelled,
      contains(dictionary.lookup('q')!.replaceAll(RegExp('[ˈˌ]'), '')[0]),
    );
    expect(spelled.length, greaterThan(3));
  });

  test('nothing to say returns no sentences and never throws', () {
    for (final text in ['', '   ', '...', '?!', '🙂', '日本語', '—']) {
      expect(phonemizer.phonemize(text), isEmpty, reason: text);
    }
  });

  group('context', () {
    final small = Phonemizer(
      PronunciationDictionary.parse(
        [
          'he\thˈiː',
          '~he\thiː',
          'went\twˈɛnt',
          'in\tˈɪn',
          '~in\tɪn',
          'the\tðə',
          'in the\tɪnðə', //
          'study\tstˈʌdɪ',
          'ledger\tlˈɛdʒɐ',
          'is\tˈɪz',
          '~is\tɪz',
          'here\thˈɪə',
          'idea\taɪdˈɪə', //
          'to\ttuː',
          '~to\ttə',
          'others\tˈʌðəz',
          'of\tɒv',
          'of the\tɒvðə',
          'attentions\tɐtˈɛnʃənz', //
          'half\thˈɑːf', 'burnt\tbˈɜːnt', 'and\tænd', 'went\twˈɛnt', 'or\tɔː',
        ].join('\n'),
      ),
    );
    String say(String text) =>
        small.phonemize(text).map((s) => s.join()).join('|');

    test('small words take their mid-sentence form, but not at the end of a clause', () {
      expect(say('He went in.'), 'hiː wˈɛnt ˈɪn.');
    });

    test('pairs said together are joined', () {
      expect(say('He went in the study.'), 'hiː wˈɛnt ɪnðə stˈʌdɪ.');
    });

    test('a final written r links to a following vowel', () {
      expect(say('The ledger is here.'), 'ðə lˈɛdʒɐɹ ɪz hˈɪə.');
      // espeak also adds an r after a final schwa whatever the spelling.
      expect(say('The idea is here.'), 'ðɪ aɪdˈɪəɹ ɪz hˈɪə.');
      expect(
        say('The idea or the ledger.'),
        'ðɪ aɪdˈɪə ɔː ðə lˈɛdʒɐ.',
        reason: 'not before "or"',
      );
      expect(say('The ledger.'), 'ðə lˈɛdʒɐ.');
      expect(
        say('The ledger and the study.'),
        'ðə lˈɛdʒɐ ænd ðə stˈʌdɪ.',
        reason: 'espeak never links r before "and"',
      );
    });

    test('"to" and "the" change before a vowel', () {
      expect(say('He went to others.'), 'hiː wˈɛnt tʊ ˈʌðəz.');
      expect(say('He went to the study.'), 'hiː wˈɛnt tə ðə stˈʌdɪ.');
      expect(say('Of the attentions.'), 'ɒvðɪ ɐtˈɛnʃənz.');
    });

    test('hyphenated words are said as one word', () {
      expect(say('Half-burnt.'), 'hˈɑːfbˈɜːnt.');
    });
  });

  test('unusual text never throws and still yields valid tokens', () {
    for (final text in [
      'Call 2000000000000 now.',
      'It cost 12,000,000,000,000 and 99999999999999999999.',
      'Mme. Déroulard took the café au lait to Zoë.',
      'At 3:45pm, Col. Mustard was 100% sure; it cost £5.50.',
      '1e5 #7 1/2 -5 @@@ ¿Qué?',
    ]) {
      final got = phonemizer.phonemize(text);
      expect(got, isNotEmpty, reason: text);
      allValid(got, text);
    }
    final random = Random(1);
    const alphabet = 'aZ9 .,;:!?\'"-—…£%’éß🙂日\n\t';
    for (var i = 0; i < 2000; i++) {
      final text = String.fromCharCodes(
        List.generate(
          random.nextInt(40),
          (_) =>
              alphabet.runes.elementAt(random.nextInt(alphabet.runes.length)),
        ),
      );
      allValid(phonemizer.phonemize(text), text);
    }
  });

  test('knows words the dictionary covers, not guesses', () {
    expect(phonemizer.knows('councillor'), isTrue);
    expect(
      phonemizer.knows("Sustainaville's"),
      isTrue,
      reason: 'stem plus suffix',
    );
    expect(phonemizer.knows('well-known'), isTrue);
    expect(phonemizer.knows('Qzxvbrt'), isFalse);
  });

  test('sentences are split on . ! ?', () {
    expect(phonemizer.phonemize('Yes. No! Maybe?'), hasLength(3));
  });
}
