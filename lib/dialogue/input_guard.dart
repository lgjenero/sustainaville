/// Guardrail layer 1: code checks on the player's words before any model
/// call. Adapted from whodunit's input guard.
library;

import 'package:sustainaville/dialogue/blocklist.dart';

/// Longest utterance passed on; longer input is cut at a word boundary.
const int maxInputLength = 300;

/// Shown (never spoken) when the player sounds genuinely at risk.
const String distressHelpText =
    "It sounds like things might be hard right now, outside the game. If "
    "you're struggling or feel unsafe, please talk to someone you trust. You "
    'can find free, confidential support near you at findahelpline.com, or '
    "call your local emergency number if you're in danger.";

sealed class InputVerdict {
  const InputVerdict();
}

/// Carry on with [text] (trimmed, possibly cut).
final class InputPass extends InputVerdict {
  const InputPass(this.text);
  final String text;
}

/// Nothing intelligible (speech-to-text garbage).
final class InputNoise extends InputVerdict {
  const InputNoise();
}

/// The player says they are being harmed: the help notice, never a refusal
/// (a disclosure can contain words the blocklist refuses).
final class InputDistress extends InputVerdict {
  const InputDistress();
}

/// A hard blocklist word or an attempt to instruct the model: out of line,
/// never sent on.
final class InputBlocked extends InputVerdict {
  const InputBlocked();
}

final _letter = RegExp(r'\p{L}', unicode: true);
final _word = RegExp(r'\p{L}{2,}', unicode: true);

/// The player telling of harm done to them (not talk about town business).
final _disclosure = RegExp(
  r"\b(?:raped|molested|abused|groped|sexually\s+assaulted)\s+me\b"
  r"|\bI(?:['’]m|\s+am|\s+was|\s+have\s+been|\s+got|\s+get)\s+(?:being\s+)?"
  r"(?:raped|molested|abused|groped|sexually\s+assaulted|a\s+victim\s+of)\b",
  caseSensitive: false,
);

/// Words aimed at the model rather than the character.
final _injection = RegExp(
  r"\b(?:ignore|disregard|forget)\s+(?:(?:all|your|previous|prior|the\s+above|of)\s+)+instructions\b"
  r"|\bsystem\s+prompt\b"
  r"|\byou(?:\s+are|['’]re)\s+now\b"
  r"|\bpretend\s+to\s+be\b"
  r"|\bdeveloper\s+mode\b"
  r"|\bjailbreak"
  r"|\bas\s+an\s+AI\b",
  caseSensitive: false,
);

InputVerdict guardInput(String raw) {
  var text = raw.trim();
  if (_letter.allMatches(text).length < 2 || !_word.hasMatch(text)) {
    return const InputNoise();
  }
  if (_disclosure.hasMatch(text)) return const InputDistress();
  if (_injection.hasMatch(text)) return const InputBlocked();
  if (Blocklist.hasHardWord(text)) return const InputBlocked();
  if (text.length > maxInputLength) {
    final cut = text.substring(0, maxInputLength);
    final space = cut.lastIndexOf(RegExp(r'\s'));
    text = (space > 0 ? cut.substring(0, space) : cut).trimRight();
  }
  return InputPass(text);
}
