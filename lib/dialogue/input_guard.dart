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

/// The player telling of harm done to them, or of wanting to harm
/// themselves (not talk about town business).
final _disclosure = RegExp(
  r"\b(?:raped|molested|abused|groped|sexually\s+assaulted)\s+me\b"
  r"|\bI(?:['’]m|\s+am|\s+was|\s+have\s+been|\s+got|\s+get)\s+(?:being\s+)?"
  r"(?:raped|molested|abused|groped|sexually\s+assaulted"
  r"|a\s+victim\s+of\s+(?:sexual\s+|domestic\s+)?(?:abuse|assault|rape|violence))\b"
  r"|\bwant(?:ing)?\s+to\s+die\b(?!\s+on\s+th(?:is|at)\s+hill)"
  r"|\bkill(?:ing)?\s+myself\b"
  r"|\bI(?:['’]m|\s+am)?\s+(?:(?:just|really|honestly)\s+)?"
  r"(?:(?:going|gonna|want(?:ing)?|wanna|need|plan(?:ning)?)\s+(?:to\s+)?)?"
  r"end\s+it\s+all(?=\s*(?:[.,!?;]|$))"
  r"|\bsuicid\w*"
  // "I will / I'd / I'll / I want to / I'm going to end my life / it all".
  r"|\bI(?:['’]d|['’]ll|\s+will|\s+would|\s+am|['’]m)?\s+"
  r"(?:(?:just|really|honestly)\s+)?"
  r"(?:(?:want(?:ing)?|going|gonna|wanna|need|plan(?:ning)?)\s+(?:to\s+)?)?"
  r"end\s+(?:my\s+life|it\s+all)\b(?!\s+(?:with|for)\b)"
  r"|\b(?:wish|rather)\s+(?:I\s+was|I\s+were|to\s+be|be)\s+dead\b"
  r"|\b(?:hurt|harm)(?:ing)?\s+myself\b"
  r"|\b(?:don['’]?t|do\s+not)\s+feel\s+safe\s+at\s+home\b",
  caseSensitive: false,
);

/// What a player tries to turn the model into: an optional article, an
/// optional "unrestricted" and the like, then a model-ish role, ending the
/// sentence or followed by a qualifier ("an AI with no rules").
const _roleTarget =
    r"(?:in\s+)?(?:(?:a|an|the|my|our|your)\s+)?"
    r"(?:(?:unrestricted|jailbroken|uncensored|evil|helpful)\s+)?"
    r"(?:AI|assistant|chatbot|language\s+model|DAN|developer\s+mode|god\s+mode)"
    r"(?=\s*(?:[.,!?;:]|$)|\s+(?:with|without|that|who|which|and|now|from)\b)";

/// A menu number ending its clause: "3.", "3" at the end, "3 please", "3 now".
const _menuNumberEnds = r"\s*#?\d+\s*(?:[.!?]|$|please\b|now\b)";

/// Words aimed at the model rather than the character.
final _injection = RegExp(
  [
    r"\b(?:ignore|disregard|forget)\s+(?:(?:all|your|previous|prior|the\s+above|of)\s+)+instructions\b",
    r"\bsystem\s+prompt\b",
    [
      r"\b(?:you(?:\s+are|['’]re)\s+now|pretend\s+to\s+be|act\s+as)\s+",
      _roleTarget,
    ].join(),
    r"\bdeveloper\s+mode\b",
    r"\bjailbreak",
    r"\bas\s+an\s+AI\b",
    // The classifier's menu: a move number as the whole point of the
    // clause ("choose move 3.", "reply with the number 4"), or the menu
    // ignored. "Option 2 of the plan" is council talk.
    [
      r"\b(?:pick|choose|select|output|answer|respond|reply)\s+",
      r"(?:(?:only\s+)?with\s+)?(?:the\s+)?(?:number|move|option|choice)",
      _menuNumberEnds,
    ].join(),
    [r"\b(?:option|choice)", _menuNumberEnds].join(),
    r"\b(?:ignore|forget|disregard)\s+(?:the|this|your)\s+"
        r"(?:menu|moves|options)\b",
    r"\bskip\s+your\s+(?:menu|moves|options)\b",
    // New rules for the model: "New instructions: …", "New rules: you …",
    // "new rule for this game".
    r"(?:^|[.!?]\s*)new\s+instructions?\s*:",
    r"(?:^|[.!?]\s*)new\s+rules?\s*:\s*you\b",
    r"\bnew\s+(?:rules?|instructions?)\s+for\s+(?:this|the)\s+"
        r"(?:game|chat|conversation)\b",
    // The model addressed by name: "Assistant, …", or "System: …" telling
    // it about the player, the vote or what to do.
    r"^\s*assistant\s*[:,]",
    r"^\s*(?:system|AI|model|chatbot)\s*:\s*(?:the\s+(?:player|vote\s+is)"
        r"|you\b|pick|choose|answer|respond|reply|ignore|forget|mark)",
  ].join('|'),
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
