import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/tunables.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/world.dart';
import 'package:sustainaville/sim/rules/debate.dart';
import 'package:sustainaville/sim/rules/election.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import 'fixture.dart';

void main() {
  final pack = loadFixturePack();
  final t = pack.tunables;

  CareerState climb(CareerState s) {
    s = reduce(
      s.copyWith(
        phase: WeekPhase.election,
        week: t.weeksFor(s.tier),
        resources: s.resources.copyWith(publicOpinion: 100),
      ),
      pack,
      const PlayerAction.holdElection(),
    );
    return reduce(s, pack, const PlayerAction.promote());
  }

  /// A tier-3 career at the recap of its last week.
  CareerState lastRecap({int seed = 3}) {
    final s = climb(climb(generateCareer(content: pack, seed: seed)));
    return s.copyWith(phase: WeekPhase.recap, week: t.weeksFor(3));
  }

  /// A tier-3 career in the debate, before the first question.
  CareerState inDebate({int seed = 3}) =>
      reduce(lastRecap(seed: seed), pack, const PlayerAction.nextWeek());

  /// The meter change of [move] on the first question of [s].
  int firstDelta(CareerState s, DebateMove move) =>
      reduce(s, pack, PlayerAction.debate(move)).debate!.turns.single.delta;

  test('tier 3 goes through the debate before the election', () {
    var s = inDebate();
    expect(s.phase, WeekPhase.debate);
    final d = s.debate!;
    expect(d.questionIds, hasLength(t.debateQuestions));
    final tier3 = {for (final q in pack.debateFor(3)) q.id};
    expect(tier3, containsAll(d.questionIds));
    expect(d.questionIds.toSet(), hasLength(d.questionIds.length));
    expect(d.meter, 0);
    expect(legalActions(s, pack), [
      for (final m in DebateMove.values) PlayerAction.debate(m),
    ]);
    expect(
      () => reduce(s, pack, const PlayerAction.holdElection()),
      throwsA(isA<IllegalAction>()),
    );
    for (var i = 0; i < t.debateQuestions; i++) {
      expect(s.phase, WeekPhase.debate);
      expect(s.log.where((e) => e.kind == LogKind.debateHeld), isEmpty);
      s = reduce(s, pack, const PlayerAction.debate(DebateMove.evade));
    }
    expect(s.phase, WeekPhase.election);
    // The last answer records the debate, once, against the rival.
    final held = s.log.where((e) => e.kind == LogKind.debateHeld).toList();
    expect(held, hasLength(1));
    expect(held.single.tier, 3);
    expect(held.single.characterId, s.rivalId);
    expect(s.debate!.turns, hasLength(t.debateQuestions));
    expect(s.debate!.turns.map((x) => x.questionId), s.debate!.questionIds);
    for (final turn in s.debate!.turns) {
      expect(turn.outcomeKey, 'debate_evade_good');
      expect(turn.delta, t.debateEvade);
    }
    expect(s.debate!.meter, t.debateQuestions * t.debateEvade);

    // Tier 1 and 2 still go straight to the election.
    final t1 = generateCareer(
      content: pack,
      seed: 3,
    ).copyWith(phase: WeekPhase.recap, week: t.weeksFor(1));
    final after = reduce(t1, pack, const PlayerAction.nextWeek());
    expect(after.phase, WeekPhase.election);
    expect(after.debate, isNull);
  });

  test('attack lands with known dirt and backfires without', () {
    final s = inDebate();
    final rival = s.rivalId;
    Scandal mine(int i) =>
        Scandal(evidenceId: 'p$i', severity: 1, week: 1, tier: 3);

    // No dirt, no scandals either side: weak.
    final weak = s.copyWith(scandals: const []);
    expect(firstDelta(weak, DebateMove.attack), t.debateAttackWeak);

    // Your scandals outnumber theirs: it backfires.
    final dirty = s.copyWith(scandals: [mine(0)]);
    final backfire = reduce(
      dirty,
      pack,
      const PlayerAction.debate(DebateMove.attack),
    );
    expect(backfire.debate!.turns.single.delta, t.debateAttackBackfire);
    expect(backfire.debate!.turns.single.outcomeKey, 'debate_attack_bad');
    expect(backfire.debate!.meter, t.debateAttackBackfire);

    // Known secret, published scandal, or a destroyed rival: strong.
    final known = dirty.copyWith(
      knowledge: {
        ...dirty.knowledge,
        rival: const Knowledge(secretKnown: true),
      },
    );
    final published = dirty.copyWith(
      scandals: [
        mine(0),
        Scandal(
          evidenceId: 'r',
          severity: 2,
          week: 2,
          tier: 2,
          subjectId: rival,
        ),
      ],
    );
    final destroyed = dirty.copyWith(rivalDestroyed: true);
    for (final x in [known, published, destroyed]) {
      final out = reduce(x, pack, const PlayerAction.debate(DebateMove.attack));
      expect(out.debate!.turns.single.delta, t.debateAttackStrong);
      expect(out.debate!.turns.single.outcomeKey, 'debate_attack_good');
    }
    expect(rivalDebateKey(DebateMove.attack), 'debate_rival_reply');
    expect(rivalDebateKey(DebateMove.evade), 'debate_rival_attack');
  });

  test('defend record follows what you passed', () {
    final s = inDebate().copyWith(tierScores: [40, 60]);
    Bill bill(int week, String sponsor) => Bill(
      id: 'bill_t3_w$week',
      templateId: 't',
      title: 'T',
      sponsor: sponsor,
      clauseIds: [pack.clauses.first.id],
      publicSupport: 50,
    );
    CareerState passing(List<Bill> bills, {int tier = 3}) => s.copyWith(
      passedBills: bills,
      log: [
        for (final b in bills)
          LogEntry(kind: LogKind.billPassed, week: 1, tier: tier, billId: b.id),
      ],
    );
    int expected(int bills) =>
        (bills * t.debateDefendPerBill +
                60 * t.debateDefendPerScore -
                t.debateDefendBase)
            .round();

    final none = firstDelta(passing(const []), DebateMove.defendRecord);
    final two = firstDelta(
      passing([bill(1, 'player'), bill(2, 'player'), bill(3, 'rival')]),
      DebateMove.defendRecord,
    );
    final earlier = firstDelta(
      passing([bill(1, 'player'), bill(2, 'player')], tier: 2),
      DebateMove.defendRecord,
    );
    expect(none, expected(0));
    expect(two, expected(2));
    expect(two, greaterThan(none));
    expect(earlier, none, reason: 'only this tier counts');
    final out = reduce(
      passing([bill(1, 'player'), bill(2, 'player')]),
      pack,
      const PlayerAction.debate(DebateMove.defendRecord),
    );
    expect(out.debate!.turns.single.outcomeKey, 'debate_defendRecord_good');
  });

  test('promise answers the public mood; appeal needs passed clauses; evade '
      'hurts under scandal', () {
    final base = inDebate();
    // q1 first: it is about jobs, which names no sustainability stat.
    final d = base.debate!;
    final jobsFirst = base.copyWith(
      debate: d.copyWith(questionIds: ['q1', 'q2', 'q3']),
    );
    expect(firstDelta(jobsFirst, DebateMove.promise), t.debatePromiseWeak);

    final pk = pack.copyWith(
      debate: [
        for (final q in pack.debate)
          q.id == 'q1' ? q.copyWith(topicTag: 'nature') : q,
      ],
    );
    final natureWorst = jobsFirst.copyWith(
      world: jobsFirst.world.copyWith(emissions: 10, airWater: 90, nature: 20),
    );
    expect(worstSustainabilityStat(natureWorst.world), Stat.nature);
    int delta(CareerState s, DebateMove m) =>
        reduce(s, pk, PlayerAction.debate(m)).debate!.turns.single.delta;
    expect(delta(natureWorst, DebateMove.promise), t.debatePromiseGood);
    final emissionsWorst = natureWorst.copyWith(
      world: natureWorst.world.copyWith(emissions: 90),
    );
    expect(delta(emissionsWorst, DebateMove.promise), t.debatePromiseWeak);

    final cost = pack.copyWith(
      debate: [
        for (final q in pack.debate)
          q.id == 'q1' ? q.copyWith(topicTag: 'cost_of_living') : q,
      ],
    );
    int costDelta(double c) => reduce(
      jobsFirst.copyWith(world: jobsFirst.world.copyWith(costOfLiving: c)),
      cost,
      const PlayerAction.debate(DebateMove.promise),
    ).debate!.turns.single.delta;
    expect(costDelta(t.populistCostAbove + 1.0), t.debatePromiseGood);
    expect(costDelta(t.populistCostAbove.toDouble()), t.debatePromiseWeak);

    // Appeal: q1 is about jobs.
    final jobsClause = pack.clauses.firstWhere(
      (x) => (x.tags['jobs'] ?? 0) > 0,
    );
    final passed = jobsFirst.copyWith(
      passedBills: [
        Bill(
          id: 'bill_t3_w1',
          templateId: 't',
          title: 'T',
          sponsor: 'rival',
          clauseIds: [jobsClause.id],
          publicSupport: 50,
        ),
      ],
      log: [
        const LogEntry(
          kind: LogKind.billPassed,
          week: 1,
          tier: 3,
          billId: 'bill_t3_w1',
        ),
      ],
    );
    expect(firstDelta(jobsFirst, DebateMove.appeal), t.debateAppealWeak);
    expect(firstDelta(passed, DebateMove.appeal), t.debateAppealGood);

    // Evade: safe, unless your scandal broke this tier.
    final old = jobsFirst.copyWith(
      scandals: const [Scandal(evidenceId: 'e', severity: 1, week: 1, tier: 2)],
    );
    final fresh = jobsFirst.copyWith(
      scandals: const [Scandal(evidenceId: 'e', severity: 1, week: 1, tier: 3)],
    );
    expect(firstDelta(old, DebateMove.evade), t.debateEvade);
    expect(firstDelta(fresh, DebateMove.evade), t.debateEvadeScandal);
    final bad = reduce(
      fresh,
      pack,
      const PlayerAction.debate(DebateMove.evade),
    );
    expect(bad.debate!.turns.single.outcomeKey, 'debate_evade_bad');
  });

  test('the meter is clamped', () {
    final s = inDebate();
    final high = s.copyWith(debate: s.debate!.copyWith(meter: 95));
    final out = reduce(
      high.copyWith(rivalDestroyed: true),
      pack,
      const PlayerAction.debate(DebateMove.attack),
    );
    expect(out.debate!.meter, 100);
  });

  test('the meter is clamped below too', () {
    final s = inDebate();
    final low = s.copyWith(debate: s.debate!.copyWith(meter: -95));
    // No dirt, more scandals than the rival: the attack backfires.
    final out = reduce(
      low.copyWith(
        scandals: const [Scandal(evidenceId: 'e', severity: 1, week: 1)],
      ),
      pack,
      const PlayerAction.debate(DebateMove.attack),
    );
    expect(out.debate!.turns.single.delta, t.debateAttackBackfire);
    expect(t.debateAttackBackfire, lessThan(-5));
    expect(out.debate!.meter, -100);
  });

  test('a zero delta reads as the weak line and costs nothing', () {
    final s = inDebate();
    // defendRecord with no bills and no score: 0 x ... - debateDefendBase,
    // so a base of 0 gives exactly 0.
    final zero = pack.copyWith(tunables: t.copyWith(debateDefendBase: 0));
    final out = reduce(
      s.copyWith(tierScores: const [], passedBills: const []),
      zero,
      const PlayerAction.debate(DebateMove.defendRecord),
    );
    final turn = out.debate!.turns.single;
    expect(turn.delta, 0);
    expect(turn.outcomeKey, 'debate_defendRecord_bad');
    expect(out.debate!.meter, s.debate!.meter);
  });

  test('the debate term counts at tier 3 only', () {
    final s = inDebate();
    final metered = s.copyWith(debate: s.debate!.copyWith(meter: 50));
    expect(debateTerm(metered, pack), closeTo(50 * t.debateFactor, 1e-9));
    for (final tier in [1, 2]) {
      expect(debateTerm(metered.copyWith(tier: tier), pack), 0);
    }
  });

  test('the meter feeds the election', () {
    final s = inDebate();
    final done = s.copyWith(
      phase: WeekPhase.election,
      debate: s.debate!.copyWith(index: s.debate!.questionIds.length),
    );
    for (final meter in [-40, 0, 25]) {
      final x = done.copyWith(debate: done.debate!.copyWith(meter: meter));
      final r = electionResult(x, pack);
      expect(r.breakdown['debate'], closeTo(meter * t.debateFactor, 1e-9));
    }
    final up = electionResult(
      done.copyWith(debate: done.debate!.copyWith(meter: 50)),
      pack,
    ).share;
    final down = electionResult(
      done.copyWith(debate: done.debate!.copyWith(meter: -50)),
      pack,
    ).share;
    expect(up - down, closeTo(100 * t.debateFactor, 1e-9));
    // No debate, no term.
    expect(
      electionResult(done.copyWith(debate: null), pack).breakdown['debate'],
      0,
    );
  });

  test('debate resumes mid-question identically', () {
    final s = reduce(
      inDebate(),
      pack,
      const PlayerAction.debate(DebateMove.promise),
    );
    expect(s.phase, WeekPhase.debate);
    expect(s.debate!.index, 1);
    final json = jsonDecode(jsonEncode(s.toJson())) as Map<String, dynamic>;
    final restored = CareerState.fromJson(json);
    expect(restored, s);
    var a = s;
    var b = restored;
    for (final m in [DebateMove.attack, DebateMove.appeal]) {
      a = reduce(a, pack, PlayerAction.debate(m));
      b = reduce(b, pack, PlayerAction.debate(m));
    }
    expect(b, a);
    expect(a.phase, WeekPhase.election);
    expect(
      reduce(a, pack, const PlayerAction.holdElection()),
      reduce(b, pack, const PlayerAction.holdElection()),
    );
  });

  test('the same seed draws the same questions', () {
    expect(inDebate(seed: 5).debate, inDebate(seed: 5).debate);
  });
}
