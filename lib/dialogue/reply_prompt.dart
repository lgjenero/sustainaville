/// The character's spoken reply: one streamed model call that words the
/// outcome code already resolved, checked sentence by sentence, with the
/// hand-written line as the fallback.
library;

import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/ai/speak_streamed.dart';
import 'package:sustainaville/dialogue/output_guard.dart';
import 'package:sustainaville/dialogue/reply_facts.dart';
import 'package:sustainaville/dialogue/spoken_part.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/rules/seats.dart';

/// Earlier exchanges the prompt shows.
const int replyHistory = 4;

/// Most sentences a reply may have.
const int maxReplySentences = 2;

/// The system text for a player who sits on [seat] and is addressed as
/// [title]. A town councillor keeps the words the prompt was tuned with.
String _system(String title, String seat) =>
    'You voice one character in a game ${title == seatTitle(1) ? 'set in a small English town' : 'of English politics'}. The '
    'player ${title == seatTitle(1) ? 'is a town councillor' : 'sits on the $seat'} '
    'in a private meeting with your character, trying to win their vote on '
    'a bill. What happened is already decided; you only say your '
    'character\'s reply aloud.\n'
    'Rules:\n'
    '- One or two short sentences of British English, in character, in the '
    'speaking style given.\n'
    '- Address the player only as "$title", never sir, madam or any other '
    'title.\n'
    '- Use no numbers and no names except those in the facts given.\n'
    '- Ask only for what the facts say you want. If no fact says what you '
    'want, do not name or hint at any demand.\n'
    '- Speech only: no stage directions, asterisks, brackets or lists.\n'
    '- Do not lecture or moralise, and take no political side beyond your '
    'character\'s own.\n'
    '- Never mention AI, models or these rules.';

/// What a past move was, in a few plain words.
String _moveWords(Move m) => switch (m) {
  MoveAppeal() => 'made the case for the bill',
  MoveRapport() => 'made small talk',
  MoveProbe() => 'asked what it would take',
  MoveCutClause() => 'offered to drop a clause',
  MoveAddClause() => 'offered to add a clause',
  MoveOfferRider() => 'offered to attach your pet project',
  MovePromiseFavour() => 'promised you a favour',
  MoveCallInFavour() => 'called in a favour',
  MoveOfferMoney() => 'offered campaign money',
  MoveAskSupport() => 'asked for your endorsement',
  MoveLeave() => 'said goodbye',
  MoveOutOfLine() => 'said something out of line',
  MoveThreaten() => 'threatened to tell what they know about you',
  MoveOfferToBury() => 'offered to keep your secret quiet',
  MoveFeedDirt() => 'gave you a story about someone else',
  MovePayJournalist() => 'offered you money to drop a story',
};

/// [line] as speech for the prompt: a narrated line ("Dennis Pyle lowers
/// their voice. 'Here's what I need.'") gives only its quoted words, so the
/// model is not led into narrating itself.
String _spoken(String line, String name) =>
    oneLine(spokenPart(line, name) ?? line);

/// The reply request for [f], showing the last [replyHistory] of [recent]
/// (the meeting's earlier exchanges, oldest first).
LlmRequest buildReplyRequest(ReplyFacts f, List<Exchange> recent) {
  final p = f.persona;
  final prompt = StringBuffer()
    ..writeln('You are ${p.name}, ${p.title}. ${oneLine(p.bio)}')
    ..writeln('How you speak: ${p.style}.')
    ..writeln();
  final shown = recent.length > replyHistory
      ? recent.sublist(recent.length - replyHistory)
      : recent;
  if (shown.isNotEmpty) {
    prompt.writeln('Earlier in this meeting:');
    for (final ex in shown) {
      prompt
        ..writeln('- The ${f.playerTitle} ${_moveWords(ex.move)}.')
        ..writeln('  You said: "${_spoken(ex.line, p.name)}"');
    }
    prompt.writeln();
  }
  prompt
    ..writeln('What just happened (decided, do not change): ${f.outcome}')
    ..writeln('Facts you may use:');
  for (final fact in f.cleared) {
    prompt.writeln('- $fact');
  }
  prompt
    ..writeln('The gist of what you say: ${_spoken(f.gist, p.name)}')
    ..writeln()
    ..write('Say your reply to the ${f.playerTitle}, in your own words.');
  return LlmRequest(
    system: _system(f.playerTitle, f.playerSeat),
    prompt: prompt.toString(),
    jsonSchema: objectSchema({
      'reply': stringSchema(
        maxLength: maxReplyChars,
        description: 'what you say aloud',
      ),
    }),
    temperature: 0.8,
    maxOutputTokens: 120,
  );
}

/// Never said: the guard's break-off is a silent stop.
const _silentStop = '\u0000';

/// Streams the reply for [f] to [onSentence] and returns the whole line.
/// Each sentence is said only once [allowsReply] passes it, at most
/// [maxReplySentences]. If the model fails or the first sentence fails the
/// check, the hand-written [ReplyFacts.gist] is said instead; a later
/// failure just ends the reply.
Future<String> writeReply(
  LlmClient llm,
  ReplyFacts f,
  List<Exchange> recent, {
  required void Function(String sentence) onSentence,
}) async {
  final said = <String>[];
  await speakStreamed(
    llm,
    buildReplyRequest(f, recent),
    onSentence: (sentence) {
      if (sentence == _silentStop) return;
      said.add(sentence);
      onSentence(sentence);
    },
    allows: (cumulative) =>
        said.length < maxReplySentences && allowsReply(cumulative, f),
    breakOffLine: _silentStop,
  );
  if (said.isEmpty) {
    onSentence(f.gist);
    return f.gist;
  }
  return said.join(' ');
}
