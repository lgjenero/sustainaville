import '../content/content.dart';
import '../model/career.dart';
import '../model/world.dart';
import '../rng.dart';

/// The agenda tags that name a sustainability stat: a promise on one of
/// them answers the public mood when that stat is the worst off.
const Map<String, Stat> _statTags = {
  'nature': Stat.nature,
  'air': Stat.airWater,
  'emissions': Stat.emissions,
};

/// The tag a debate question about the cost of living carries.
const _costOfLivingTag = 'cost_of_living';

/// The rival's line after a turn: a reply when the player attacked, an
/// attack of their own otherwise.
String rivalDebateKey(DebateMove move) =>
    move == DebateMove.attack ? 'debate_rival_reply' : 'debate_rival_attack';

/// [s] at the start of the tier-3 debate: `debateQuestions` questions drawn
/// from `debateFor(3)` with the career's rng. With no questions to ask it
/// goes straight to the election.
CareerState startDebate(CareerState s, ContentPack c) {
  final rng = SimRng(s.rngState);
  final pool = [for (final q in c.debateFor(s.tier)) q.id];
  final n = c.tunables.debateQuestions;
  final ids = rng.sample(pool, n < pool.length ? n : pool.length);
  return s.copyWith(
    rngState: rng.state,
    phase: ids.isEmpty ? WeekPhase.election : WeekPhase.debate,
    debate: DebateState(questionIds: ids),
  );
}

/// Answers the current question with [move]; after the last question the
/// phase is `election` and the log records `debateHeld`.
CareerState answerDebate(CareerState s, ContentPack c, DebateMove move) {
  final d = s.debate!;
  final question = c.debate.firstWhere((q) => q.id == d.questionIds[d.index]);
  final delta = debateDelta(s, c, question, move);
  // A delta of 0 leaves the meter alone, so it is no penalty; it earns no
  // `_good` line either, and reads as the `_bad` one, which content keeps
  // mild ("the room seems unconvinced") for that reason.
  final turn = DebateTurn(
    questionId: question.id,
    move: move,
    outcomeKey: 'debate_${move.name}_${delta > 0 ? 'good' : 'bad'}',
    delta: delta,
  );
  final next = d.copyWith(
    index: d.index + 1,
    meter: (d.meter + delta).clamp(-100, 100),
    turns: [...d.turns, turn],
  );
  final done = next.index >= next.questionIds.length;
  return s.copyWith(
    debate: next,
    phase: done ? WeekPhase.election : WeekPhase.debate,
    log: [
      ...s.log,
      if (done)
        LogEntry(
          kind: LogKind.debateHeld,
          week: s.week,
          tier: s.tier,
          characterId: s.rivalId,
        ),
    ],
  );
}

/// What [move] on [question] does to the audience meter.
int debateDelta(
  CareerState s,
  ContentPack c,
  DebateQuestion question,
  DebateMove move,
) {
  final t = c.tunables;
  switch (move) {
    case DebateMove.attack:
      final rivalScandals = s.scandals
          .where((x) => x.subjectId == s.rivalId)
          .length;
      // A destroyed rival's scandal is public.
      final dirt =
          s.rivalDestroyed ||
          rivalScandals > 0 ||
          (s.knowledge[s.rivalId]?.secretKnown ?? false);
      if (dirt) return t.debateAttackStrong;
      return s.playerScandals.length > rivalScandals
          ? t.debateAttackBackfire
          : t.debateAttackWeak;
    case DebateMove.defendRecord:
      final bills = _passedThisTier(s)
          .where((b) => b.sponsor == 'player')
          .length;
      final last = s.tierScores.isEmpty ? 0.0 : s.tierScores.last;
      return (bills * t.debateDefendPerBill +
              last * t.debateDefendPerScore -
              t.debateDefendBase)
          .round();
    case DebateMove.promise:
      return _answersMood(s, c, question.topicTag)
          ? t.debatePromiseGood
          : t.debatePromiseWeak;
    case DebateMove.evade:
      return s.playerScandals.any((x) => x.tier == s.tier)
          ? t.debateEvadeScandal
          : t.debateEvade;
    case DebateMove.appeal:
      final backed = _passedThisTier(s).any(
        (b) => [
          ...b.clauseIds,
          ...b.riderClauseIds,
        ].any((id) => (c.clause(id).tags[question.topicTag] ?? 0) > 0),
      );
      return backed ? t.debateAppealGood : t.debateAppealWeak;
  }
}

/// Bills passed at the tier [s] is playing, from the log.
Iterable<Bill> _passedThisTier(CareerState s) {
  final ids = {
    for (final e in s.log)
      if (e.kind == LogKind.billPassed && e.tier == s.tier) e.billId,
  };
  return s.passedBills.where((b) => ids.contains(b.id));
}

/// The public mood: [tag] names the worst-off sustainability stat, or the
/// cost of living while it is above `populistCostAbove`.
bool _answersMood(CareerState s, ContentPack c, String tag) {
  if (tag == _costOfLivingTag) {
    return s.world.costOfLiving > c.tunables.populistCostAbove;
  }
  final stat = _statTags[tag];
  return stat != null && stat == worstSustainabilityStat(s.world);
}

/// The sustainability stat in the worst state, reading emissions upside
/// down (lower is better); the first in `sustainabilityStats` on a tie.
Stat worstSustainabilityStat(WorldStats w) {
  double health(Stat x) => lowerIsBetter.contains(x) ? 100 - w[x] : w[x];
  var worst = sustainabilityStats.first;
  for (final x in sustainabilityStats.skip(1)) {
    if (health(x) < health(worst)) worst = x;
  }
  return worst;
}
