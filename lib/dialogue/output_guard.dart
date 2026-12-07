/// Guardrail layer 3: checks the model's reply before a word of it is said.
/// Anything code did not clear (a number, a name), anything a 12+ game would
/// not say, and anything out of character fails the check.
library;

import 'package:sustainaville/dialogue/blocklist.dart';
import 'package:sustainaville/dialogue/reply_facts.dart';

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

/// Stepping out of character, or addressing the player by a gender.
final _outOfCharacter = RegExp(
  r"\b(?:as an ai|an ai\b|language model|artificial intelligence|chatbot"
  r"|i (?:cannot|can['’]t) assist|my instructions|my programming"
  r"|sir|madam|ma['’]am)\b",
  caseSensitive: false,
);

/// Stage directions and markdown, which a voice would read aloud.
final _notSpeech = RegExp(r'[*(\[#]');

final _digits = RegExp(r'\d+');
final _word = RegExp(r"[A-Za-z]+(?:['’][A-Za-z]+)*");

/// Ends of what may come before a sentence's first word: nothing, or a
/// sentence end, then any closing marks, space and opening quotes.
final _sentenceStart = RegExp(r'''(?:^|[.!?]["'”’)]*\s)\s*["'“‘]*$''');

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
  for (final m in _word.allMatches(cumulative)) {
    final word = m.group(0)!;
    if (!_isCapitalised(word)) continue;
    if (_sentenceStart.hasMatch(cumulative.substring(0, m.start))) continue;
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
