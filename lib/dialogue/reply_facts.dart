/// What the reply model may know about one meeting turn: only facts code has
/// cleared, in plain English, with no ids, tags or numbers it did not clear.
library;

import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/rules/money.dart';
import 'package:sustainaville/sim/rules/places.dart';
import 'package:sustainaville/sim/rules/seats.dart';

/// Who is speaking.
class ReplyPersona {
  const ReplyPersona({
    required this.name,
    required this.title,
    required this.bio,
    required this.style,
  });

  final String name;

  /// The archetype title, e.g. "Union Steward".
  final String title;
  final String bio;

  /// How they talk: the archetype's `voiceStyle`, or its title.
  final String style;
}

/// The cleared facts for one character reply.
class ReplyFacts {
  const ReplyFacts({
    required this.persona,
    required this.outcome,
    required this.gist,
    required this.cleared,
    required this.allowedNames,
    required this.allowedNumbers,
    this.playerTitle = 'Councillor',
    this.playerSeat = 'Sustainaville Town Council',
  });

  final ReplyPersona persona;

  /// What the move came to, in plain words from the character's side:
  /// "you" is the character, "the Councillor" (the tier's [playerTitle])
  /// the player.
  final String outcome;

  /// The hand-written line for this outcome: what the reply should mean,
  /// and what is said when the model fails or strays.
  final String gist;

  /// Other facts the reply may mention: the bill, any clause touched, the
  /// price and fear once the player knows them, the money offered.
  final List<String> cleared;

  /// Lower-case words a capitalised word in the reply may be: the speaker's
  /// name, title and bio, the player's seat title, the town, the words of
  /// the gist,
  /// and every word of the cleared facts (so the bill and clause titles with their place names).
  final Set<String> allowedNames;

  /// Digit runs the reply may contain.
  final Set<String> allowedNumbers;

  /// How the character addresses the player: their tier's `seatTitle`.
  final String playerTitle;

  /// The chamber the player sits in: their tier's `seatName`.
  final String playerSeat;
}

/// What each outcome key means, from the character's side. Plain English:
/// no tag words, ids or numbers. "Councillor" is the tier-1 seat title;
/// [buildReplyFacts] puts the player's own `seatTitle` in its place.
const Map<String, String> outcomeSentences = {
  'appeal_good':
      'The Councillor made the case for the bill, and it struck a chord with '
      'you.',
  'appeal_bad':
      'The Councillor made the case for the bill, but it missed what you '
      'care about.',
  'rapport_good':
      'The Councillor made friendly small talk, and you enjoyed it.',
  'rapport_tired':
      'The Councillor tried more small talk, and you have had enough of it.',
  'probe_price':
      'The Councillor asked what it would take, and you tell them plainly '
      'what you want.',
  'probe_fear':
      'The Councillor asked what worries you, and you admit it, reluctantly.',
  'probe_refused':
      'The Councillor pried into what worries you, and you will not say.',
  'cut_pleased':
      'The Councillor agreed to drop a clause you wanted gone, and you are '
      'pleased.',
  'cut_neutral':
      'The Councillor dropped a clause from the bill; it makes little '
      'difference to you.',
  'add_pleased':
      'The Councillor agreed to add a clause you wanted, and you are pleased.',
  'add_neutral':
      'The Councillor added a clause to the bill; it makes little difference '
      'to you.',
  'rider_accepted':
      'The Councillor agreed to attach your pet project to the bill, and you '
      'accept.',
  'favour_promised':
      'The Councillor promised you a favour later, and you will hold them to '
      'it.',
  'favour_called':
      'The Councillor called in the favour you owed them, and you will honour '
      'it.',
  'money_accepted':
      'The Councillor offered help with your campaign funds, and you accept '
      'it.',
  'money_refused':
      'The Councillor offered you money, and you refuse it, offended.',
  'support_given':
      'The Councillor asked for your endorsement, and you give it.',
  'support_refused':
      'The Councillor asked for your endorsement, and you are not ready to '
      'give it.',
  'leave': 'The Councillor is leaving the meeting.',
  'out_of_line':
      'The Councillor said something out of line, and you will not stand for '
      'it.',
  'patience_out': 'You have run out of patience, and the meeting is over.',
  'iou_called_on_player':
      'You are calling in the favour the Councillor owes you.',
  'promise_kept': 'The Councillor kept their promise to you.',
  'promise_broken': 'The Councillor broke their promise to you.',
  'donation_taken': 'The Councillor accepted your donation to their campaign.',
  'public_campaign': 'The Councillor has taken their case to the public.',
  'scandal_headline': 'A scandal about the Councillor has made the news.',
  'scandal_headline_sited':
      'A story about something built on the Councillor\'s watch has made the '
      'news.',
  'scandal_headline_deal': 'Another story about the Councillor has made the '
      'news.',
  'event_news':
      'Something has happened in town that everyone is talking about.',
  'threaten_works':
      'The Councillor threatened to make public something you would rather '
      'keep quiet, and you give in, furious.',
  'threaten_backfires':
      'The Councillor threatened to make public something you would rather '
      'keep quiet, and you will make sure people hear about the threat.',
  'bury_accepted':
      'The Councillor offered to keep quiet about something you would rather '
      'nobody knew, and you accept, now in their debt.',
  'dirt_taken':
      'The Councillor gave you a story about someone else, something they '
      'would rather keep quiet, and you will run it.',
  'journalist_paid':
      'The Councillor paid you to drop a story about them, and you take the '
      'money.',
  'journalist_refuses':
      'The Councillor offered you money to drop a story, and you refuse it, '
      'and will remember it.',
};

/// The neutral outcomes when the clause did move the character.
const Map<String, String> _neutralNoMore = {
  'cut_neutral': 'The Councillor dropped a clause from the bill.',
  'add_neutral': 'The Councillor added a clause to the bill.',
};

/// [deltas] (Exchange.deltas) as plain sentences: never numbers, and heat
/// only as "this will be noticed".
List<String> _deltaSentences(Map<String, int> deltas) {
  int d(String k) => deltas[k] ?? 0;
  return [
    if (d('lean') > 0) 'You now lean more towards voting for the bill.',
    if (d('lean') < 0) 'You now lean more against the bill.',
    if (d('trust') > 0) 'You warm to the Councillor a little.',
    if (d('trust') < 0) 'You trust the Councillor less.',
    if (d('heat') > 0) 'This will be noticed.',
    if (d('iou') > 0) 'The Councillor now owes you a favour.',
    if (d('iou') < 0) 'You have repaid a favour you owed the Councillor.',
    if (d('owed') > 0) 'You now owe the Councillor a favour.',
    if (d('allies') != 0) 'Their allies take note.',
  ];
}

/// A clause title as players see it: riders without their "Rider:" tag.
String _clauseTitle(ContentPack c, String id) {
  final title = c.clause(id).title;
  const prefix = 'Rider:';
  if (!title.startsWith(prefix)) return title;
  final rest = title.substring(prefix.length).trim();
  return rest.isEmpty ? title : rest[0].toUpperCase() + rest.substring(1);
}

/// Titles of clauses carrying [tag]: those on [bill] when [onBill], else
/// those its template could still add. A second sited clause, which the bill
/// as the move left it ([after]) would not allow, is left out.
List<String> _taggedTitles(
  ContentPack c,
  Bill bill,
  CareerState after,
  String? tag, {
  required bool onBill,
}) {
  if (tag == null) return const [];
  final template = c.bills.where((b) => b.id == bill.templateId);
  final ids = onBill
      ? bill.clauseIds
      : [
          if (template.isNotEmpty)
            for (final id in template.first.clausePool)
              if (!bill.clauseIds.contains(id) &&
                  allowsOneSite(after, c, {
                    ...?after.currentBill?.clauseIds,
                    id,
                  }))
                id,
        ];
  return [
    for (final id in ids)
      if ((c.clause(id).tags[tag] ?? 0) > 0 && !c.clause(id).isRider)
        _clauseTitle(c, id),
  ];
}

String _orList(List<String> titles) => titles.length == 1
    ? titles.single
    : '${titles.take(titles.length - 1).join(', ')} or ${titles.last}';

/// What an agenda tag is about, in plain words for a prompt.
const Map<String, String> _tagWords = {
  'nature': 'nature',
  'air': 'clean air',
  'transit': 'transport',
  'jobs': 'jobs',
  'tax': 'taxes',
  'business': 'local business',
  'housing': 'housing',
  'farming': 'farming',
  'growth': 'growth',
  'health': 'health',
  'green': 'green causes',
  'emissions': 'emissions',
  'cost_of_living': 'the cost of living',
};

/// The price [p] in plain words, naming clauses rather than tags. [bill] is
/// the one the move was made on, [after] the career it left.
String _priceFact(ContentPack c, Bill bill, CareerState after, PriceDef p) {
  switch (p.kind) {
    case 'cutClauseTag':
      final titles = _taggedTitles(c, bill, after, p.tag, onBill: true);
      final about = _tagWords[p.tag];
      return titles.isNotEmpty
          ? 'What you want: ${_orList(titles)} dropped from the bill.'
          : about != null
          ? 'What you want: a clause on this bill dropped, one to do with '
                '$about.'
          : 'What you want: a clause on this bill dropped that goes against '
                'what you care about.';
    case 'addClauseTag':
      final titles = _taggedTitles(c, bill, after, p.tag, onBill: false);
      final about = _tagWords[p.tag];
      return titles.isNotEmpty
          ? 'What you want: ${_orList(titles)} added to the bill.'
          : about != null
          ? 'What you want: a clause added to this bill that does more for '
                '$about.'
          : 'What you want: a clause added to this bill that serves what you '
                'care about.';
    case 'rider' when p.riderClauseId != null:
      return 'What you want: your pet project, '
          '${_clauseTitle(c, p.riderClauseId!)}, attached to the bill.';
    case 'money' when p.amount != null:
      return 'What you want: campaign help worth ${formatMoney(p.amount!)}.';
    case 'publicSupport' when p.threshold != null:
      return 'What you want: at least ${p.threshold} per cent of the public '
          'behind the bill.';
    default:
      return 'What you want: something in return, though you keep it vague.';
  }
}

String _fearFact(String fear) => switch (fear) {
  'voters' => 'What worries you: the voters turning on you.',
  'donor' => 'What worries you: upsetting the people who fund you.',
  'secret' => 'What worries you: something from your past coming out.',
  'whip' => 'What worries you: crossing your party whip.',
  _ => 'What worries you: losing your seat.',
};

/// [text] on one line, whitespace runs collapsed: how hand-written and
/// model text goes into a prompt or the store.
String oneLine(String text) => text.replaceAll(RegExp(r'\s+'), ' ').trim();

/// A word: letters in any script, with inner apostrophes ("I'm", "Zoë's").
final wordPattern = RegExp(r"\p{L}+(?:['’]\p{L}+)*", unicode: true);

/// Lower-case words of [text], possessive endings removed.
Iterable<String> nameWords(String text) =>
    wordPattern.allMatches(text).map((m) => normaliseNameWord(m.group(0)!));

/// [word] lower-cased, curly apostrophes straightened, "'s" dropped.
String normaliseNameWord(String word) {
  final w = word.toLowerCase().replaceAll('’', "'");
  return w.endsWith("'s") ? w.substring(0, w.length - 2) : w;
}

/// What [m] does to [ch]'s own ward: where the sited clause it adds to
/// ([after]) or cuts from ([before]) the bill goes, when that is the place
/// they speak for. Both are public, so this clears nothing about a vote.
String? _wardFact(
  CareerState before,
  CareerState after,
  ContentPack c,
  SimCharacter ch,
  Move m,
) {
  final (s, id, would) = switch (m) {
    MoveAddClause(:final clauseId) => (after, clauseId, 'would go'),
    MoveCutClause(:final clauseId) => (before, clauseId, 'would have gone'),
    _ => (after, '', ''),
  };
  final bill = s.currentBill;
  if (bill == null) return null;
  final clause = sitedClause(s, c, bill);
  final at = siteOf(s, c, bill);
  if (clause?.id != id || at == null || at != ch.placeId) return null;
  return 'The ${clause!.site!.noun} $would to '
      '${placeInSentence(c.place(at).name)}, which you speak for.';
}

/// The facts for the reply to [ex], made in the meeting open in [before]
/// ([after] is the state it produced).
ReplyFacts buildReplyFacts(
  CareerState before,
  CareerState after,
  ContentPack c,
  Exchange ex,
) {
  final meeting = before.meeting;
  final bill = after.currentBill ?? before.currentBill;
  if (meeting == null || bill == null) {
    throw ArgumentError('buildReplyFacts requires a meeting and a bill');
  }
  final ch = before.characters.firstWhere((x) => x.id == meeting.characterId);
  final archetype = c.archetypes
      .where((a) => a.id == ch.archetypeId)
      .firstOrNull;
  final title = archetype?.title ?? ch.role;
  final persona = ReplyPersona(
    name: ch.name,
    title: title,
    bio: ch.bio,
    style: archetype?.voiceStyle ?? title,
  );

  final cleared = <String>['The bill: ${bill.title}.'];
  switch (ex.move) {
    case MoveCutClause(:final clauseId) ||
        MoveAddClause(:final clauseId) ||
        MoveOfferRider(:final clauseId):
      cleared.add('The clause in question: ${_clauseTitle(c, clauseId)}.');
    case MoveOfferMoney(:final size):
      final amount = size == 'large'
          ? c.tunables.moneyLarge
          : c.tunables.moneySmall;
      cleared.add(
        'The money offered: campaign help worth ${formatMoney(amount)}.',
      );
    case MoveFeedDirt(:final targetId):
      // Who the story is about, never what it is.
      final target = before.characters.firstWhere((x) => x.id == targetId);
      cleared.add(
        'The story is about ${target.name}: something they would rather '
        'keep quiet.',
      );
    case MovePayJournalist():
      cleared.add(
        'The money offered: '
        '${formatMoney(c.tunables.payJournalistCost)} to drop the story.',
      );
    default:
      break;
  }
  final ward = _wardFact(before, after, c, ch, ex.move);
  if (ward != null) cleared.add(ward);
  final know = after.knowledge[ch.id];
  if (know?.priceKnown ?? false) {
    // The journalist's only price is whether money moves them.
    cleared.add(
      ch.id == before.journalistId
          ? ch.incorruptible
                ? 'What you want: the story. No money will buy it off you.'
                : 'What you want: the story, unless the money is good enough.'
          : _priceFact(c, before.currentBill ?? bill, after, ch.price),
    );
  }
  if (know?.fearKnown ?? false) cleared.add(_fearFact(ch.fear));

  // The fixed sentences say "Councillor"; the player may sit higher.
  final playerTitle = seatTitle(before.tier);
  // Their own ward, or a step of lean, is no little difference. Which way it
  // moved is cleared below, as ever; how far is not.
  final moved =
      ward != null || (ex.deltas['lean'] ?? 0).abs() >= c.tunables.leanStep;
  final outcome = [
    (moved ? _neutralNoMore[ex.outcomeKey] : null) ??
        outcomeSentences[ex.outcomeKey] ??
        'The Councillor made a move, and you respond.',
    ..._deltaSentences(ex.deltas),
  ].join(' ').replaceAll('Councillor', playerTitle);

  return ReplyFacts(
    persona: persona,
    outcome: outcome,
    gist: ex.line,
    cleared: cleared,
    playerTitle: playerTitle,
    playerSeat: seatName(before.tier),
    allowedNames: {
      ...nameWords(playerTitle),
      'sustainaville',
      ...nameWords(ch.name),
      ...nameWords(title),
      ...nameWords(ch.bio),
      ...nameWords(ex.line),
      for (final f in cleared) ...nameWords(f),
    },
    allowedNumbers: {
      for (final f in cleared)
        for (final m in RegExp(r'\d+').allMatches(f)) m.group(0)!,
    },
  );
}
