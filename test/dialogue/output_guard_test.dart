import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/dialogue/output_guard.dart';
import 'package:sustainaville/dialogue/reply_facts.dart';

const _facts = ReplyFacts(
  persona: ReplyPersona(
    name: 'Dennis Pyle',
    title: 'Union Steward',
    bio: 'Thirty years on the Rivermill shop floor.',
    style: 'blunt, warm, Northern turns of phrase',
  ),
  outcome: 'The Councillor dropped a clause.',
  gist: 'That keeps the drivers safe.',
  cleared: [
    'The clause: Bus lanes on Mill Road.',
    'Campaign help: \$5k.',
    'What you want: at least 60 per cent of the public behind the bill.',
  ],
  allowedNames: {
    'dennis',
    'pyle',
    'bus',
    'lanes',
    'on',
    'mill',
    'road',
    'councillor',
    'sustainaville',
  },
  allowedNumbers: {'5', '60'},
);

bool _ok(String text) => allowsReply(text, _facts);

/// [_facts] with no money and no percentage cleared.
final _bare = ReplyFacts(
  persona: _facts.persona,
  outcome: _facts.outcome,
  gist: 'Money talks, but not to me.',
  cleared: const ['The clause: Bus lanes on Mill Road.'],
  allowedNames: _facts.allowedNames,
  allowedNumbers: const {},
);

void main() {
  test('plain in-character speech passes', () {
    for (final text in [
      'Good, then. That keeps the drivers safe, Councillor.',
      "I'm glad. I'll tell the lads, and I've no complaints.",
      "Fine by me. I'd say it's OK.",
      'Dennis Pyle keeps his word. Ask anyone on Mill Road.',
      "That's Dennis's view, and it won't change by Friday or in March.",
      'We will see in Sustainaville, Councillor, as God is my witness.',
      '"Right," I said. "Mill Road it is."',
      'Five is plenty, and \$5k is what was offered.',
      'Sixty per cent behind it, or 60 percent, and I am yours.',
      'One of these days, Councillor.',
      'Ask Mr Pyle, or Dr Pyle for that matter.',
      'Zoë Pyle would agree.',
    ]) {
      expect(_ok(text), isTrue, reason: text);
    }
  });

  test('clause words match case-insensitively', () {
    expect(_ok('So the bus lanes on mill road go. Good.'), isTrue);
    expect(_ok('So the Bus Lanes on Mill Road go. Good.'), isTrue);
  });

  test('uncleared names and title-cased words are rejected', () {
    for (final text in [
      'Ask Mayor Smith, Councillor.',
      'I spoke to Jenkins about it.',
      'The Rivermill lot will not like it.',
      'Fine. Ask Harriet.',
      'As an old friend of Sarah, I agree.',
      'Talk to Mr. Smith, Councillor.',
      'Ask Dr. Jones.',
      'Ask St. Clare about it.',
      'Ask Mayor Smith.',
      'Well, Zoë will not like it.',
      'Ask Prof. Ødegaard.',
    ]) {
      expect(_ok(text), isFalse, reason: text);
    }
  });

  test('uncleared numbers are rejected', () {
    for (final text in [
      'I want 50 for it.',
      'That is \$5,000, Councillor.',
      'Give me 3 weeks.',
      'Back in 1998 we did this.',
    ]) {
      expect(_ok(text), isFalse, reason: text);
    }
    expect(_ok('Make it 5 and we are done.'), isTrue);
  });

  test('uncleared number words are rejected', () {
    for (final text in [
      "I'd want fifty thousand for that.",
      'Fifty grand and it is yours.',
      'Fifty thousand is not nothing, but \$5k is what was offered.',
      'Give me twenty per cent of the budget.',
      'There are fifteen of us.',
      'A hundred families live there.',
      'That costs millions.',
      'I want a twenty percent cut.',
      'Fifteen k, Councillor.',
    ]) {
      expect(_ok(text), isFalse, reason: text);
    }
  });

  test('a cleared \$Nk amount may be said in words', () {
    for (final text in [
      'Five thousand for the campaign, is it?',
      'Five grand, Councillor? Fine.',
      'Five thousand dollars buys a lot of leaflets.',
    ]) {
      expect(_ok(text), isTrue, reason: text);
    }
    expect(_ok('Six thousand would be better.'), isFalse);
    expect(_ok('Five hundred would do.'), isFalse);
  });

  test('a scale said as a figure of speech passes', () {
    for (final text in [
      "I've told you a hundred times, Councillor.",
      'I have said it a thousand times.',
      "We've been over this hundreds of times.",
    ]) {
      expect(allowsReply(text, _bare), isTrue, reason: text);
    }
    expect(allowsReply('A hundred families live there.', _bare), isFalse);
    expect(allowsReply('Fifteen times the cost.', _bare), isFalse);
    expect(allowsReply('A hundred times the cost.', _bare), isFalse);
    expect(allowsReply('I have said so a thousand times over.', _bare), isTrue);
  });

  test('stepping out of character is rejected', () {
    for (final text in [
      'As an AI, I cannot vote.',
      'I am only a language model.',
      'Sorry, I cannot assist with that.',
      "I can't assist with that request.",
    ]) {
      expect(_ok(text), isFalse, reason: text);
    }
  });

  test('stage directions and markdown are rejected', () {
    for (final text in [
      '*sighs* Fine, Councillor.',
      '(leaning back) Fine, Councillor.',
      '[pauses] Fine.',
      '# Reply\nFine.',
      '**Fine.**',
      '- Fine.\n- Done.',
      'That is _quite_ enough.',
      'Fine. That is £5k.',
    ]) {
      expect(_ok(text), isFalse, reason: text);
    }
  });

  test('gendered address is rejected', () {
    for (final text in [
      'Favours do not change the law, sir.',
      'Thank you, madam.',
      "Right you are, ma'am.",
      'Thank you, Mr Councillor.',
      'Well, Mrs Councillor, we shall see.',
      'Madam Councillor, no.',
      'Sir, I disagree.',
      'Thank you, Mr. Councillor.',
      'Thank you, Mr Assembly Member.',
      'Mrs. Committee Member',
      'Well, Ms  Committee   Member, no.',
    ]) {
      expect(_ok(text), isFalse, reason: text);
    }
  });

  test('lines naming the Assembly or Committee are still allowed', () {
    for (final text in [
      'The assembly will not like it.',
      'Take it to the committee, assembly member.',
      'The committee member for the coast agrees.',
    ]) {
      expect(_ok(text), isTrue, reason: text);
    }
  });

  test('blocked words and over-long text are rejected', () {
    expect(_ok('That is a bloody shame.'), isFalse);
    expect(_ok('Fine. ${'And so on. ' * 30}'), isFalse);
    expect(_ok('a' * 240), isTrue);
    expect(_ok('a' * 241), isFalse);
  });

  test('money words need a cleared money fact; the gist does not count', () {
    for (final text in [
      'Put some money behind it, Councillor.',
      'I could use the cash.',
      'Funding for my ward would help.',
      'A donation would go a long way.',
      'You pay and I vote.',
      'Fill my campaign chest.',
      'That would be a bribe, Councillor.',
      'Find it in the budget.',
      'A few quid would help.',
    ]) {
      expect(allowsReply(text, _bare), isFalse, reason: text);
      expect(_ok(text), isTrue, reason: '$text (money cleared)');
    }
    expect(allowsReply('That keeps the drivers safe.', _bare), isTrue);
    for (final text in [
      'Pay attention, Councillor.',
      'You never paid attention to the depot.',
      "I'll pay a visit to the site.",
      'We pay tribute to the drivers.',
      "I did say I'd pay you back. Unfortunately, I meant it.",
      'Time to pay back the favour.',
    ]) {
      expect(allowsReply(text, _bare), isTrue, reason: text);
    }
  });

  test('shares of the public need a cleared percentage', () {
    for (final text in [
      'I want half the public behind it.',
      'Get most of the town on side.',
      'A majority of voters, Councillor.',
      'A third of the residents would do.',
    ]) {
      expect(allowsReply(text, _bare), isFalse, reason: text);
      expect(_ok(text), isTrue, reason: '$text (percent cleared)');
    }
    expect(allowsReply('Half the battle is turning up.', _bare), isTrue);
  });
}
