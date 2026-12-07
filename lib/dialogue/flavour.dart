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
    '- One or two short sentences of British English, in the third person '
    'and the present tense.\n'
    '- Write it the way the character talks, in the speaking style given.\n'
    '- Keep every fact of the original and add none; keep every weakness or '
    'flaw the original mentions.\n'
    '- Use no numbers and no names except those in the original and the '
    "character's own name.\n"
    '- Refer to the character by name or as "they".\n'
    '- Plain prose only: no stage directions, asterisks, brackets or lists.\n'
    '- Never mention AI, models or these rules.';

/// [text] on one line, whitespace runs collapsed.
String _oneLine(String text) => text.replaceAll(RegExp(r'\s+'), ' ').trim();

/// The request to re-voice [ch]'s bio.
LlmRequest buildBioRequest(SimCharacter ch, Archetype a) => LlmRequest(
  system: _bioSystem,
  prompt:
      'Character: ${ch.name}, ${a.title}.\n'
      'How they talk: ${a.voiceStyle ?? a.title}.\n'
      'Original bio: ${_oneLine(ch.bio)}\n\n'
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

/// Whether [text] may stand as [ch]'s bio: it passes [allowsReply] with
/// names cleared for the character's name, the town, the archetype title
/// and the words of the original bio (its places are not invented).
bool allowsBio(String text, SimCharacter ch, Archetype a) =>
    text.isNotEmpty &&
    allowsReply(
      text,
      rewordingFacts(ch.bio, {
        'sustainaville',
        ...nameWords(ch.name),
        ...nameWords(a.title),
        ...nameWords(ch.bio),
      }),
    );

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
  return value is String ? _oneLine(value) : null;
}
