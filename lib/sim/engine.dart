import 'dart:math' show max, min;

import 'content/content.dart';
import 'model/action.dart';
import 'model/career.dart';
import 'model/world.dart';
import 'rng.dart';
import 'rules/actions.dart' as actions;
import 'rules/budget.dart';
import 'rules/codex.dart';
import 'rules/debate.dart';
import 'rules/dig.dart';
import 'rules/draft.dart';
import 'rules/election.dart';
import 'rules/ending.dart';
import 'rules/events.dart';
import 'rules/journalist.dart';
import 'rules/meeting.dart';
import 'rules/places.dart';
import 'rules/promotion.dart';
import 'rules/score.dart';
import 'rules/vote.dart';

export 'rules/actions.dart' show careerDonorIds;

/// Thrown by [reduce] for an action not in [legalActions].
class IllegalAction implements Exception {
  IllegalAction(this.action, this.phase);

  final PlayerAction action;
  final WeekPhase phase;

  @override
  String toString() => 'IllegalAction: $action in phase ${phase.name}';
}

/// Who the player can meet: the councillors (the rival is one), the
/// journalist from tier 2 and the media barons at tier 3. Retired characters
/// never.
Iterable<SimCharacter> meetable(CareerState s) => s.characters.where(
  (c) =>
      c.role != 'retired' &&
      (c.role == 'councillor' ||
          (s.tier >= 2 && c.id == s.journalistId) ||
          (s.tier >= 3 && c.role == 'media')),
);

/// Who the player may dig on or leak: anyone still around but the player
/// and the moderator.
Iterable<SimCharacter> _digTargets(CareerState s) => s.characters.where(
  (c) => c.role != 'retired' && c.role != 'moderator' && c.id != s.playerId,
);

/// Every action the player may take now. Empty iff the career has ended.
List<PlayerAction> legalActions(CareerState s, ContentPack c) {
  switch (s.phase) {
    case WeekPhase.briefing:
      return const [PlayerAction.startWeek()];
    case WeekPhase.actions:
      return [
        if (s.actionsLeft > 0) ...[
          for (final ch in meetable(s)) PlayerAction.meet(ch.id),
          for (final id in actions.careerDonorIds(s, c))
            if (!s.donorsTapped.contains(id)) PlayerAction.fundraise(id),
          for (final camp in c.campaignsFor(s.tier))
            if (s.resources.money >= camp.cost &&
                (!camp.tv || actions.hasFriendlyBaron(s, c)))
              PlayerAction.goPublic(camp.id),
          if (canDraft(s, c)) const PlayerAction.draft([]),
          if (s.tier >= 2)
            for (final ch in _digTargets(s)) ...[
              if (!(s.knowledge[ch.id]?.secretKnown ?? false))
                for (final spend in c.tunables.digSpends)
                  if (s.resources.money >= spend)
                    PlayerAction.dig(ch.id, spend),
              if (canLeak(s, ch)) PlayerAction.leak(ch.id),
            ],
        ],
        if (canChooseSite(s, c))
          for (final id in s.places.keys)
            if (id != siteOf(s, c, s.currentBill!)) PlayerAction.chooseSite(id),
        if (canFund(s)) ...[
          for (final id in [null, ...funderChoices(s, c)])
            if (id != s.currentBill!.funderId) PlayerAction.chooseFunder(id),
          if (s.currentBill!.clauseIds.length > 1)
            for (final id in s.currentBill!.clauseIds)
              PlayerAction.dropClause(id),
        ],
        // The vote waits until the bill is paid for.
        if (s.currentBill == null || shortBy(s, c, s.currentBill!) == 0)
          const PlayerAction.toVote(),
      ];
    case WeekPhase.meeting:
      return [for (final m in legalMoves(s, c)) PlayerAction.move(m)];
    case WeekPhase.vote:
      return const [PlayerAction.castVote(true), PlayerAction.castVote(false)];
    case WeekPhase.recap:
      return const [PlayerAction.nextWeek()];
    case WeekPhase.election:
      return const [PlayerAction.holdElection()];
    case WeekPhase.promotion:
      return const [PlayerAction.promote()];
    case WeekPhase.debate:
      return [for (final m in DebateMove.values) PlayerAction.debate(m)];
    case WeekPhase.ended:
      return const [];
  }
}

/// Applies [a] to [s]. Throws [IllegalAction] unless [a] is in
/// [legalActions] (by equality).
CareerState reduce(CareerState s, ContentPack c, PlayerAction a) {
  // Drafts are not enumerated: the sentinel says one is possible, and any
  // non-empty list is checked on its own.
  final legal = a is Draft
      ? a.clauseIds.isNotEmpty &&
            canDraft(s, c) &&
            validDraft(s, c, a.clauseIds)
      : legalActions(s, c).contains(a);
  if (!legal) throw IllegalAction(a, s.phase);
  return switch (a) {
    StartWeek() => _startWeek(s, c),
    Meet(:final characterId) => _meet(s, characterId),
    MakeMove(:final move) => applyMove(s, c, move).state,
    Fundraise(:final donorId) => _spendAction(
      actions.fundraise(s, c, donorId),
    ).copyWith(donorsTapped: {...s.donorsTapped, donorId}),
    GoPublic(:final campaignId) => _spendAction(
      actions.goPublic(s, c, campaignId),
    ),
    ToVote() => s.copyWith(phase: WeekPhase.vote),
    CastVote(:final yes) => _castVote(s, c, yes),
    NextWeek() => _nextWeek(s, c),
    HoldElection() => _holdElection(s, c),
    Dig(:final characterId, :final spend) => dig(
      _spendAction(s),
      c,
      characterId,
      spend,
    ),
    Leak(:final characterId) => leak(_spendAction(s), c, characterId),
    Draft(:final clauseIds) => draft(s, c, clauseIds),
    ChooseSite(:final placeId) => s.copyWith(
      currentBill: s.currentBill!.copyWith(sitePlaceId: placeId),
    ),
    ChooseFunder(:final funderId) => s.copyWith(
      currentBill: s.currentBill!.copyWith(funderId: funderId),
    ),
    DropClause(:final clauseId) => dropClause(s, c, clauseId),
    Promote() => promoteCareer(s, c),
    DebateAnswer(:final move) => answerDebate(s, c, move),
  };
}

/// Weeks in [s]'s running term: the length of the schedule it was dealt, so a
/// career saved under shorter terms finishes them.
int termWeeks(CareerState s) => s.billSchedule.length;

CareerState _spendAction(CareerState s) =>
    s.copyWith(actionsLeft: s.actionsLeft - 1);

CareerState _startWeek(CareerState s, ContentPack c) {
  final t = c.tunables;
  final pot = s.pot;
  var out = drawWeekEvent(s, c);
  final resolved = resolveWeekBillTemplate(out, c);
  final template = c.bill(resolved.templateId);
  final rng = SimRng(resolved.rngState);
  final pool = [
    for (final id in template.clausePool)
      if (!c.clause(id).isRider) id,
  ];
  final n =
      template.minClauses +
      rng.nextInt(template.maxClauses - template.minClauses + 1);
  final drawn = rng.sample(pool, n < pool.length ? n : pool.length);
  final siteSlot = s.places.isNotEmpty && s.billSchedule[s.week - 1] == 'sited';
  final sited = firstSitedInPool(c, template);
  if (siteSlot &&
      sited != null &&
      drawn.isNotEmpty &&
      !drawn.any((id) => c.clause(id).site != null)) {
    // The draw missed every site: the last clause gives way to one.
    drawn[drawn.length - 1] = sited;
  }
  final clauseIds = _oneSite(s, c, pool, drawn);
  out = out.copyWith(
    rngState: rng.state,
    currentBill: Bill(
      // Tier 1 keeps its M1 ids; later tiers say which tier they are from.
      id: s.tier == 1 ? 'bill_w${s.week}' : 'bill_t${s.tier}_w${s.week}',
      templateId: template.id,
      title: template.title,
      sponsor: template.sponsor,
      clauseIds: clauseIds,
      publicSupport: template.publicSupport,
      whip: s.tier >= 3 ? template.whip : null,
    ),
    phase: WeekPhase.actions,
    actionsLeft: t.actionsPerWeek,
    pot: pot == null ? null : min(pot + t.potPerWeek, t.potMax),
    lastMeeting: null,
    playerVote: null,
  );
  return out;
}

/// [drawn] with at most one sited clause when the career has places: the
/// first stays and the rest give way to undrawn unsited pool clauses, in pool
/// order. The very first bill of a career has none. Draws nothing.
List<String> _oneSite(
  CareerState s,
  ContentPack c,
  List<String> pool,
  List<String> drawn,
) {
  if (s.places.isEmpty) return drawn;
  final none = s.tier == 1 && s.week == 1;
  var keep = none ? 0 : 1;
  final spare = [
    for (final id in pool)
      if (!drawn.contains(id) && c.clause(id).site == null) id,
  ];
  return [
    for (final id in drawn)
      if (c.clause(id).site == null || keep-- > 0)
        id
      else if (spare.isNotEmpty)
        spare.removeAt(0),
  ];
}

CareerState _meet(CareerState s, String characterId) {
  final ch = s.characters.firstWhere((x) => x.id == characterId);
  // An M1 save has no meeting numbers (both read as 0): never reuse the
  // number of a meeting already held, whose lines are keyed by it.
  final ordinal = max(
    s.meetingsStarted,
    max(s.meeting?.ordinal ?? -1, s.lastMeeting?.ordinal ?? -1) + 1,
  );
  return _spendAction(s).copyWith(
    phase: WeekPhase.meeting,
    lastMeeting: null,
    meeting: MeetingState(
      characterId: ch.id,
      ordinal: ordinal,
      patience: ch.patienceMax,
    ),
    meetingsStarted: ordinal + 1,
  );
}

CareerState _castVote(CareerState s, ContentPack c, bool yes) {
  var out = actions.resolvePlayerVote(s, c, yes);
  final tally = tallyVote(out, c, playerYes: yes);
  final bill = out.currentBill!;
  if (tally.passed) {
    final deltas = <Stat, double>{};
    for (final id in [...bill.clauseIds, ...bill.riderClauseIds]) {
      c.clause(id).effects.forEach((stat, v) {
        deltas[stat] = (deltas[stat] ?? 0) + v;
      });
    }
    out = out.copyWith(
      world: out.world.apply(deltas),
      passedBills: [...out.passedBills, bill],
    );
  } else {
    out = out.copyWith(failedBills: [...out.failedBills, bill]);
  }
  int? opinionDelta;
  if (bill.sponsor == 'player') {
    final t = c.tunables;
    final delta = tally.passed ? t.billPassedOpinion : -t.billFailedOpinion;
    final before = out.resources.publicOpinion;
    final after = (before + delta).clamp(0, 100);
    opinionDelta = after - before;
    out = out.copyWith(resources: out.resources.copyWith(publicOpinion: after));
  }
  out = out.copyWith(
    phase: WeekPhase.recap,
    playerVote: tally.votes,
    log: [
      ...out.log,
      LogEntry(
        kind: tally.passed ? LogKind.billPassed : LogKind.billFailed,
        week: out.week,
        tier: out.tier,
        billId: bill.id,
        data: {'opinionDelta': ?opinionDelta},
      ),
    ],
  );
  if (tally.passed) {
    out = applySite(out, c, bill, playerYes: yes);
    out = payForBill(out, c, bill);
  }
  out = journalistRoll(out, c);
  return out.phase == WeekPhase.ended ? _endCareer(out, c) : out;
}

CareerState _nextWeek(CareerState s, ContentPack c) {
  s = rivalDigRoll(s, c);
  s = _papersDrift(s, c);
  s = organiseRoll(s, c);
  if (s.week >= termWeeks(s)) {
    // Tier 3 debates the rival before the election.
    return s.tier == 3
        ? startDebate(s, c)
        : s.copyWith(phase: WeekPhase.election);
  }
  return s.copyWith(
    week: s.week + 1,
    phase: WeekPhase.briefing,
    currentBill: null,
    crisisTag: null,
    currentEventId: null,
  );
}

/// What happened as [week] of the current tier closed, after its recap:
/// the papers' drift, the rival's digging and a place organising (logged by
/// `nextWeek`), in log order. The next week's recap shows them; after the
/// last week, election night does.
List<LogEntry> closingWeekEntries(CareerState s, int week) => [
  for (final e in s.log)
    if (e.tier == s.tier &&
        e.week == week &&
        (e.kind == LogKind.papersDrift ||
            e.kind == LogKind.rivalDug ||
            e.kind == LogKind.placeOrganised))
      e,
];

/// Each hostile media baron drags opinion once a week.
CareerState _papersDrift(CareerState s, ContentPack c) {
  final amount =
      actions.hostileBaronCount(s, c) * c.tunables.mediaHostileOpinion;
  final opinion = s.resources.publicOpinion;
  final after = (opinion + amount).clamp(0, 100);
  if (after == opinion) return s;
  return s.copyWith(
    resources: s.resources.copyWith(publicOpinion: after),
    log: [
      ...s.log,
      LogEntry(
        kind: LogKind.papersDrift,
        week: s.week,
        tier: s.tier,
        data: {'amount': after - opinion},
      ),
    ],
  );
}

/// A win below tier 3 records the tier's score and goes to promotion; a win
/// at tier 3 completes the career; a loss ends it. Campaign money is spent
/// either way.
CareerState _holdElection(CareerState s, ContentPack c) {
  final won = electionResult(s, c).share >= 50;
  final out = s.copyWith(
    resources: s.resources.copyWith(money: 0),
    log: [
      ...s.log,
      LogEntry(
        kind: won ? LogKind.electionWon : LogKind.electionLost,
        week: s.week,
        tier: s.tier,
      ),
    ],
  );
  if (won && s.tier < 3) {
    return out.copyWith(
      phase: WeekPhase.promotion,
      tierScores: [...s.tierScores, tierScore(s)],
    );
  }
  return _endCareer(
    out.copyWith(
      phase: WeekPhase.ended,
      ending: won ? Ending.completed : Ending.votedOut,
    ),
    c,
  );
}

/// Final score and Codex unlocks, for every ending; the ending's title,
/// graded on the final score, unlocks its `ending:` entries.
CareerState _endCareer(CareerState s, ContentPack c) {
  final scored = s.copyWith(finalScore: tierScore(s));
  final title = careerEndingTitle(scored, c);
  return scored.copyWith(
    codexUnlocked: {
      ...s.codexUnlocked,
      ...unlockCodex(scored, c, title: title),
    }.toList(),
  );
}
