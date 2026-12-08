/// Guardrail layer 3: checks the model's reply before a word of it is said.
/// Anything code did not clear (a number, a name), anything a 12+ game would
/// not say, and anything out of character fails the check.
library;

import 'package:sustainaville/dialogue/blocklist.dart';
import 'package:sustainaville/dialogue/reply_facts.dart';
import 'package:sustainaville/sim/rules/seats.dart';

/// Longest reply that may be said.
const int maxReplyChars = 240;

/// Capitalised words that are always fine mid-sentence.
const Set<String> _alwaysAllowed = {
  'i',
  "i'm",
  "i'll",
  "i've",
  "i'd",
  'ok',
  'mr',
  'mrs',
  'ms',
  'dr',
  'god',
  'monday',
  'tuesday',
  'wednesday',
  'thursday',
  'friday',
  'saturday',
  'sunday',
  'january',
  'february',
  'march',
  'april',
  'may',
  'june',
  'july',
  'august',
  'september',
  'october',
  'november',
  'december',
};

/// The player's seat titles, as a pattern: "Councillor", "Assembly\s+Member",
/// "Committee\s+Member".
final _seatTitles = [
  for (var tier = 1; tier <= 3; tier++)
    seatTitle(tier)
        .trim()
        .split(RegExp(r'\s+'))
        .map(RegExp.escape)
        .join(r'\s+'),
].join('|');

/// Stepping out of character, or addressing the player by a gender.
final _outOfCharacter = RegExp(
  r"\b(?:as an ai|an ai\b|language model|artificial intelligence|chatbot"
  r"|i (?:cannot|can['’]t) assist|my instructions|my programming"
  r'|(?:mr|mrs|ms|miss|mister|sir|madam)\.?\s*,?\s*(?:'
  '$_seatTitles)'
  r"|sir|madam|ma['’]am)\b",
  caseSensitive: false,
);

/// Stage directions, markdown and bullets, which a voice would read aloud,
/// and pound signs, which code never clears (money is shown as "$Nk").
final _notSpeech = RegExp(r'[*(\[#_£]|(?:^|\n)\s*[-•–]\s');

final _digits = RegExp(r'\d+');

/// Ends of what may come before a sentence's first word: nothing, or a
/// sentence end, then any closing marks, space and opening quotes.
final _sentenceStart = RegExp(r'''(?:^|[.!?]["'”’)]*\s)\s*["'“‘]*$''');

/// A title's full stop, which does not end a sentence.
final _titleStop = RegExp(
  r'\b(?:mr|mrs|ms|dr|st|prof)\.\s*$',
  caseSensitive: false,
);

const Map<String, int> _smallNumbers = {
  'zero': 0,
  'one': 1,
  'two': 2,
  'three': 3,
  'four': 4,
  'five': 5,
  'six': 6,
  'seven': 7,
  'eight': 8,
  'nine': 9,
  'ten': 10,
  'eleven': 11,
  'twelve': 12,
  'thirteen': 13,
  'fourteen': 14,
  'fifteen': 15,
  'sixteen': 16,
  'seventeen': 17,
  'eighteen': 18,
  'nineteen': 19,
  'twenty': 20,
  'thirty': 30,
  'forty': 40,
  'fifty': 50,
  'sixty': 60,
  'seventy': 70,
  'eighty': 80,
  'ninety': 90,
};

const Map<String, int> _scales = {
  'hundred': 100,
  'thousand': 1000,
  'grand': 1000,
  'k': 1000,
  'million': 1000000,
  'billion': 1000000000,
};

/// Plural scales: a quantity with no value code could have cleared.
const Set<String> _vagueScales = {
  'hundreds',
  'thousands',
  'millions',
  'billions',
};

final _perCent = RegExp(r'\bper\s*cent\b', caseSensitive: false);

/// Money talk: said only when a cleared fact is about money. "Pay" in
/// "pay attention", "pay a visit", "pay you back" (a favour) and the like is
/// not money.
final _moneyWords = RegExp(
  r'\b(?:money|cash|quid|funds?|funding|donations?|bribes?|bribery|budgets?'
  r'|campaign\s+chest'
  r'|(?:pay|pays|paid|paying)\b(?!\s+(?:attention|heed|tribute|homage'
  r'|respects?|(?:a\s+)?visits?|(?:a\s+)?compliments?|lip\s+service'
  r'|(?:(?:you|me|him|her|them|us|it)\s+)?back)\b))\b',
  caseSensitive: false,
);

/// A cleared amount in thousands ("\$5k"), which may be said in words.
final _thousands = RegExp(r'\$(\d+)k\b');

/// What may follow a bare scale said as a figure of speech ("a hundred
/// times.", "hundreds of times over"); "a hundred times the cost" is a
/// number.
final _figureOfSpeech = RegExp(
  r'^\s+(?:of\s+)?times(?:\s*(?:[.,;:!?]|$)|\s+(?:over|already|before|now)\b)',
  caseSensitive: false,
);

/// A share of the public, said only when a percentage is cleared.
final _publicShare = RegExp(
  r'\b(?:half|quarter|third|thirds|majority|most)\s+(?:of\s+)?(?:the\s+)?'
  r'(?:public|town|voters|people|residents|council)\b',
  caseSensitive: false,
);

/// Whether [fact] is about money: an amount or a money word.
bool _aboutMoney(String fact) =>
    fact.contains(r'$') || _moneyWords.hasMatch(fact);

/// Only whitespace or a hyphen between two words of one number.
final _numberGap = RegExp(r'^[\s-]*$');

bool _isNumeric(String w) =>
    _smallNumbers.containsKey(w) ||
    _scales.containsKey(w) ||
    _vagueScales.contains(w);

/// Words that make a run a spelled-out number worth checking: anything past
/// ten, or a scale. "One of these days" is not a number claim.
bool _isNumberWord(String w) =>
    (_smallNumbers[w] ?? 0) > 10 ||
    _scales.containsKey(w) ||
    _vagueScales.contains(w);

/// Spelled-out number runs in [text] ("fifty thousand", "a hundred",
/// "twenty-five"), lower-cased, with joining "and"s inside. A bare scale
/// said as a figure of speech ("a hundred times") is not a run.
List<List<String>> _numberRuns(String text) {
  final words = wordPattern.allMatches(text).toList();
  final runs = <(List<String>, int)>[];
  List<String>? run;
  for (var i = 0; i < words.length; i++) {
    final w = words[i].group(0)!.toLowerCase();
    final joined =
        run != null &&
        _numberGap.hasMatch(text.substring(words[i - 1].end, words[i].start));
    if (_isNumeric(w) || (w == 'and' && joined)) {
      if (!joined) runs.add((run = [], 0));
      run.add(w);
      runs.last = (run, words[i].end);
    } else {
      run = null;
    }
  }
  final out = <List<String>>[];
  for (final (r, end) in runs) {
    final bare =
        r.length == 1 &&
        (_scales.containsKey(r.single) || _vagueScales.contains(r.single));
    if (bare && _figureOfSpeech.hasMatch(text.substring(end))) continue;
    while (r.isNotEmpty && r.last == 'and') {
      r.removeLast();
    }
    out.add(r);
  }
  return out;
}

/// The value of a number run, or null for a vague plural scale.
int? _value(List<String> run) {
  var total = 0;
  var current = 0;
  for (final w in run) {
    if (_vagueScales.contains(w)) return null;
    final small = _smallNumbers[w];
    final scale = _scales[w];
    if (small != null) {
      current += small;
    } else if (scale == 100) {
      current = (current == 0 ? 1 : current) * 100;
    } else if (scale != null) {
      total += (current == 0 ? 1 : current) * scale;
      current = 0;
    }
  }
  return total + current;
}

/// The values of the spelled-out numbers in [text] ("forty" is 40), so a
/// text's own numbers can be cleared for a rewording of it. Vague plurals
/// ("hundreds") have no value and are left out.
Set<int> spelledNumbers(String text) => {
  for (final run in _numberRuns(text))
    if (!(run.length == 1 && run.single == 'k')) ?_value(run),
};

/// The numbers [text] claims, as digit strings: its digit runs and the
/// values of its spelled-out numbers past ten or with a scale ("eleven
/// votes", "forty years"; not "one of these days").
Set<String> numberClaims(String text) => {
  for (final m in _digits.allMatches(text)) m.group(0)!,
  for (final run in _numberRuns(text))
    if (run.any(_isNumberWord) && !(run.length == 1 && run.single == 'k'))
      ?_value(run)?.toString(),
};

/// Whether every spelled-out number in [text] has a value code cleared, and
/// any "per cent" comes with a cleared percentage.
bool _numberWordsCleared(String text, ReplyFacts f) {
  if (_perCent.hasMatch(text) && !f.cleared.any(_perCent.hasMatch)) {
    return false;
  }
  final allowed = {
    for (final n in f.allowedNumbers) ?int.tryParse(n),
    // "\$5k" may be said "five thousand" or "five grand".
    for (final fact in f.cleared)
      for (final m in _thousands.allMatches(fact))
        int.parse(m.group(1)!) * 1000,
  };
  for (final run in _numberRuns(text)) {
    // A lone "k" is the tail of a digit amount ("$5k"), checked as digits.
    if (run.length == 1 && run.single == 'k') continue;
    if (!run.any(_isNumberWord)) continue;
    final value = _value(run);
    if (value == null || !allowed.contains(value)) return false;
  }
  return true;
}

/// Whether [cumulative] (everything said so far, this sentence included) may
/// be said for the reply described by [f].
bool allowsReply(String cumulative, ReplyFacts f) {
  if (cumulative.length > maxReplyChars) return false;
  if (!Blocklist.isClean(cumulative)) return false;
  if (_notSpeech.hasMatch(cumulative)) return false;
  if (_outOfCharacter.hasMatch(cumulative)) return false;
  for (final m in _digits.allMatches(cumulative)) {
    if (!f.allowedNumbers.contains(m.group(0))) return false;
  }
  if (!_numberWordsCleared(cumulative, f)) return false;
  // Only cleared facts count; the hand-written gist does not.
  if (_moneyWords.hasMatch(cumulative) && !f.cleared.any(_aboutMoney)) {
    return false;
  }
  if (_publicShare.hasMatch(cumulative) && !f.cleared.any(_perCent.hasMatch)) {
    return false;
  }
  for (final m in wordPattern.allMatches(cumulative)) {
    final word = m.group(0)!;
    if (!_isCapitalised(word)) continue;
    final before = cumulative.substring(0, m.start);
    if (_sentenceStart.hasMatch(before) && !_titleStop.hasMatch(before)) {
      continue;
    }
    final w = normaliseNameWord(word);
    if (!_alwaysAllowed.contains(w) && !f.allowedNames.contains(w)) {
      return false;
    }
  }
  return true;
}

bool _isCapitalised(String word) {
  final first = word[0];
  return first != first.toLowerCase();
}
