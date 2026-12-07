/// Run-start flavour: the model re-voices a character's hand-written bio in
/// their speaking style. Decoration only: the bio's facts stay code's, the
/// guard lets through no name or number the original did not have, and
/// the hand-written bio is the fallback.
library;

import 'dart:async';

import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/dialogue/output_guard.dart';
import 'package:sustainaville/dialogue/reply_facts.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/model/career.dart';

/// Longest a flavour call may take; past it the hand-written text stands.
const Duration flavourBudget = Duration(seconds: 10);

const _bioSystem =
    'You rewrite a short character biography for a game set in a small '
    'English town, Sustainaville.\n'
    'Rules:\n'
    '- One or two short sentences of British English, in the third person.\n'
    '- Present tense for who they are, past tense for what they did.\n'
    '- Write it the way the character talks, in the speaking style given.\n'
    '- Keep every fact of the original and add none; keep every weakness or '
    'flaw the original mentions.\n'
    '- Add no traits, opinions or descriptions the original does not state.\n'
    '- Keep every number and place.\n'
    '- Use no numbers and no names except those in the original and the '
    "character's own name.\n"
    '- Refer to the character by name or with the pronouns given, never '
    'any others.\n'
    '- Plain prose only: no stage directions, asterisks, brackets or lists.\n'
    '- Never mention AI, models or these rules.\n'
    '\n'
    'Example:\n'
    'Character: Mabel Thorne, Beekeeper. Pronouns: she/her.\n'
    'How they talk: chatty, fond of a tangent.\n'
    'Original bio: Kept bees on the library roof for nine years before '
    'anyone noticed. Still sulks about it.\n'
    'Rewritten: Mabel Thorne kept bees up on the library roof for nine '
    'whole years before a soul noticed, and she still sulks about it.';

/// The pronouns [ch]'s bio uses: by the voice their name was written for.
String _pronouns(SimCharacter ch) => switch (ch.voice) {
  'f' => 'she/her',
  'm' => 'he/him',
  _ => 'they/them',
};

/// The request to re-voice [ch]'s bio.
LlmRequest buildBioRequest(SimCharacter ch, Archetype a) => LlmRequest(
  system: _bioSystem,
  prompt:
      'Character: ${ch.name}, ${a.title}. Pronouns: ${_pronouns(ch)}.\n'
      'How they talk: ${a.voiceStyle ?? a.title}.\n'
      'Original bio: ${oneLine(ch.bio)}\n\n'
      'Rewrite the bio so it sounds like them.',
  jsonSchema: objectSchema({
    'bio': stringSchema(
      maxLength: maxReplyChars,
      description: 'the rewritten bio',
    ),
  }),
  temperature: 0.8,
  maxOutputTokens: 80,
);

/// Digit runs and spelled-out numbers of [text], as the guard's cleared
/// numbers: a rewording may keep them, in words or digits.
Set<String> textNumbers(String text) => {
  for (final m in RegExp(r'\d+').allMatches(text)) m.group(0)!,
  for (final n in spelledNumbers(text)) '$n',
};

/// The output guard's facts for a rewording of [original]: only
/// [allowedNames] and the original's own numbers; money talk only if the
/// original talks money.
ReplyFacts rewordingFacts(String original, Set<String> allowedNames) =>
    ReplyFacts(
      persona: const ReplyPersona(name: '', title: '', bio: '', style: ''),
      outcome: '',
      gist: original,
      cleared: [original],
      allowedNames: allowedNames,
      allowedNumbers: textNumbers(original),
    );

/// He-words: pronouns and gendered nouns.
final _he = RegExp(
  r'\b(?:he|him|his|himself|bloke|lad|chap|guy|man)\b',
  caseSensitive: false,
);

/// She-words: pronouns and gendered nouns.
final _she = RegExp(
  r'\b(?:she|her|hers|herself|lass|woman|gal|lady)\b',
  caseSensitive: false,
);

/// The first person: a bio is about the character, not by them.
final _firstPerson = RegExp(
  r"\b(?:i|me|my|mine|we|us|our|ours)\b|\bi['’](?:m|ll|ve|d)\b",
  caseSensitive: false,
);

/// A whole sentence's end, with any closing quotes: an answer cut off at
/// the token limit has none.
final _sentenceEnd = RegExp(r'''[.!?]["'”’)]*$''');

/// Whether [text] may stand as [ch]'s bio:
/// - it passes [allowsReply] with names cleared for the character's name,
///   the town, the archetype title and the words of the original bio (its
///   places are not invented), and only the original's numbers;
/// - it keeps every number the original claims;
/// - it is in the third person, with only [ch]'s pronouns and gendered
///   nouns (none at all for a character with no voice);
/// - it ends a sentence, and is at most half as long again as the original.
bool allowsBio(String text, SimCharacter ch, Archetype a) {
  if (text.isEmpty || text.length > ch.bio.length * 1.5) return false;
  if (!_sentenceEnd.hasMatch(text)) return false;
  if (_firstPerson.hasMatch(text)) return false;
  if (ch.voice != 'm' && _he.hasMatch(text)) return false;
  if (ch.voice != 'f' && _she.hasMatch(text)) return false;
  final kept = textNumbers(text);
  if (!numberClaims(ch.bio).every(kept.contains)) return false;
  return allowsReply(
    text,
    rewordingFacts(ch.bio, {
      'sustainaville',
      ...nameWords(ch.name),
      ...nameWords(a.title),
      ...nameWords(ch.bio),
    }),
  );
}

/// [ch]'s bio re-voiced by the model in [a]'s speaking style, or the
/// hand-written bio when the call fails, runs past [budget] or the answer
/// fails [allowsBio].
Future<String> revoiceBio(
  LlmClient llm,
  SimCharacter ch,
  Archetype a, {
  Duration budget = flavourBudget,
}) async {
  final text = await askForText(
    llm,
    buildBioRequest(ch, a),
    'bio',
    budget: budget,
  );
  return text != null && allowsBio(text, ch, a) ? text : ch.bio;
}

/// The string [field] of [request]'s JSON answer, on one line; null when
/// the call fails, does not parse or takes longer than [budget] (the call
/// is then dropped: a streaming model stops writing).
Future<String?> askForText(
  LlmClient llm,
  LlmRequest request,
  String field, {
  Duration budget = flavourBudget,
}) async {
  final raw = StringBuffer();
  final done = Completer<bool>();
  void finish(bool ok) {
    if (!done.isCompleted) done.complete(ok);
  }

  final sub = streamReply(llm, request).listen(
    raw.write,
    onError: (Object _) => finish(false),
    onDone: () => finish(true),
    cancelOnError: true,
  );
  final timer = Timer(budget, () => finish(false));
  final ok = await done.future;
  timer.cancel();
  unawaited(sub.cancel());
  if (!ok) return null;
  final value = extractJsonObject(raw.toString())?[field];
  return value is String ? oneLine(value) : null;
}
