/// Narration rewording: the model rewords a hand-written news template in
/// fresh words. Every slot value code filled in stays verbatim, nothing new
/// (a name, a number, money talk) gets in, and the template is the
/// fallback.
library;

import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/dialogue/flavour.dart';
import 'package:sustainaville/dialogue/output_guard.dart';
import 'package:sustainaville/dialogue/reply_facts.dart';

const _newsSystem =
    'You are the sub-editor of a small English town paper. You reword one '
    'news item in fresh words.\n'
    'Rules:\n'
    '- One or two short sentences of British English.\n'
    '- Keep every fact and add none.\n'
    '- Keep the words you are told to keep exactly as written.\n'
    '- Use no numbers and no names except those in the news item.\n'
    '- Plain prose only: no headlines, asterisks, brackets or lists.\n'
    '- Never mention AI, models or these rules.';

/// [template] with each `{slot}` replaced by its value in [slots].
String fillSlots(String template, Map<String, String> slots) {
  var text = template;
  for (final e in slots.entries) {
    text = text.replaceAll('{${e.key}}', e.value);
  }
  return text;
}

/// The request to reword [text], keeping each of [keep] verbatim.
LlmRequest buildNewsRequest(String text, Iterable<String> keep) {
  final prompt = StringBuffer('News item: ${_oneLine(text)}\n');
  if (keep.isNotEmpty) {
    prompt.writeln(
      'Keep these exactly as written: ${keep.map((k) => '"$k"').join(', ')}.',
    );
  }
  prompt
    ..writeln()
    ..write('Reword the news item.');
  return LlmRequest(
    system: _newsSystem,
    prompt: prompt.toString(),
    jsonSchema: objectSchema({
      'news': stringSchema(
        maxLength: maxReplyChars,
        description: 'the reworded news item',
      ),
    }),
    temperature: 0.8,
    maxOutputTokens: 80,
  );
}

String _oneLine(String text) => text.replaceAll(RegExp(r'\s+'), ' ').trim();

/// Whether [text] may stand for [original] (the filled template): every
/// value of [slots] verbatim, and [allowsReply] passes with only the
/// original's names and numbers (and the town) cleared.
bool allowsNews(String text, String original, Map<String, String> slots) =>
    text.isNotEmpty &&
    slots.values.every(text.contains) &&
    allowsReply(
      text,
      rewordingFacts(original, {'sustainaville', ...nameWords(original)}),
    );

/// [template], its [slots] filled, reworded by the model; the filled
/// template when the call fails, runs past [budget] or the answer fails
/// [allowsNews].
Future<String> rewordNews(
  LlmClient llm,
  String template,
  Map<String, String> slots, {
  Duration budget = flavourBudget,
}) async {
  final original = fillSlots(template, slots);
  final text = await askForText(
    llm,
    buildNewsRequest(original, slots.values),
    'news',
    budget: budget,
  );
  return text != null && allowsNews(text, original, slots) ? text : original;
}
