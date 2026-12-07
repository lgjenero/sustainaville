import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/voice/normalizer.dart';

void main() {
  void says(String input, String expected) =>
      expect(normalizeForSpeech(input), expected, reason: input);

  test('typographic punctuation becomes plain punctuation', () {
    says('“Quite,” she said — really…', '"Quite," she said, really.');
    says('It’s the doctor’s – I think', "It's the doctor's, I think");
  });

  test('hyphens used as dashes become a pause; hyphens inside words stay', () {
    says('Well -- I never.', 'Well, I never.');
    says('Well--I never.', 'Well, I never.');
    says('she said - quite plainly - that', 'she said, quite plainly, that');
    says('a well-known face', 'a well-known face');
  });

  test('numbers, years, times and money', () {
    says('In the 1920s', 'In the nineteen twenties');
    says('in 1887', 'in eighteen eighty-seven');
    says('in 1900', 'in nineteen hundred');
    says('in 1905', 'in nineteen oh five');
    says('at 3:45', 'at three forty-five');
    says('at 10:00', "at ten o'clock");
    says('£5', 'five pounds');
    says('£1', 'one pound');
    says('No. 7', 'number seven');
    says('the 2nd floor', 'the second floor');
    says('the 21st of June', 'the twenty-first of June');
    says('1,200 guests', 'one thousand two hundred guests');
    says('7 people', 'seven people');
    says('0 chances', 'zero chances');
  });

  test('abbreviations', () {
    // "Mrs" stays a word: the dictionary has espeak's pronunciation of it.
    says('Dr Hale and Mrs. Moss', 'Doctor Hale and Mrs Moss');
    says('Mrs Moss', 'Mrs Moss');
    says('Mr Croft', 'Mister Croft');
    says('St. Mary', 'Saint Mary');
  });

  test('very long numbers are read digit by digit and never throw', () {
    says(
      'call 2000000000000',
      'call two zero zero zero zero zero zero zero zero zero zero zero zero',
    );
    expect(
      () => normalizeForSpeech('12,000,000,000,000 and 99999999999999999999'),
      returnsNormally,
    );
    says(
      '123456789012',
      'one hundred and twenty-three billion four hundred and fifty-six million seven hundred and eighty-nine thousand and twelve',
    );
  });

  test('decimals and pence do not end the sentence', () {
    says('£5.50', 'five pounds fifty');
    says('3.5 miles', 'three point five miles');
    says('£1,200', 'one thousand two hundred pounds');
  });

  test("the game's dollar amounts, in thousands as \$Nk", () {
    says('Take \$15k.', 'Take fifteen thousand dollars.');
    says('\$1k a year', 'one thousand dollars a year');
    says('\$0k', 'zero dollars');
    says('\$1,500k', 'one million five hundred thousand dollars');
    says('\$250 and \$1', 'two hundred and fifty dollars and one dollar');
    says('\$2.50', 'two dollars fifty');
    says('Take \$15K.', 'Take fifteen thousand dollars.');
    says('about 15k a year', 'about fifteen thousand a year');
    says('20K and 3k', 'twenty thousand and three thousand');
    expect(
      normalizeForSpeech('the 10km walk'),
      isNot(contains('thousand')),
      reason: 'km is not thousands',
    );
  });

  test('am and pm', () {
    says('at 3 p.m. sharp', 'at three p m sharp');
    says('at 3:45pm', 'at three forty-five p m');
    says('at 8 a.m.', 'at eight a m');
  });

  test('accented letters are folded to plain letters', () {
    says('Café Renée Zoë Déroulard', 'Cafe Renee Zoe Deroulard');
    says('Straße', 'Strasse');
  });

  test('period titles and Latin abbreviations', () {
    says('Col. Mustard', 'Colonel Mustard');
    says(
      'Capt. Hastings and Rev. Green',
      'Captain Hastings and Reverend Green',
    );
    says(
      'Mme. Déroulard and Mlle. Hale',
      'Madame Deroulard and Mademoiselle Hale',
    );
    says('Insp. Japp and Sgt. Cox', 'Inspector Japp and Sergeant Cox');
    says('Prof. Plum', 'Professor Plum');
    says('poison, e.g. arsenic', 'poison, for example arsenic');
  });

  test('per cent', () {
    says('100% certain', 'one hundred per cent certain');
  });

  test('whitespace is collapsed; plain text is untouched', () {
    says('  Good   evening,\n Inspector. ', 'Good evening, Inspector.');
    says('I was in the study.', 'I was in the study.');
  });
}
