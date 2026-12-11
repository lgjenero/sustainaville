import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/election.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import 'fixture.dart';

void main() {
  final pack = loadFixturePack();
  final t = pack.tunables;

  CareerState state({
    int seed = 1,
    int opinion = 50,
    int money = 0,
    double? jobs,
    double? cost,
    int endorsements = 0,
    int scandals = 0,
  }) {
    final s = generateCareer(content: pack, seed: seed);
    return s.copyWith(
      phase: WeekPhase.election,
      resources: s.resources.copyWith(publicOpinion: opinion, money: money),
      world: s.world.copyWith(
        jobs: jobs ?? s.world.jobs,
        costOfLiving: cost ?? s.world.costOfLiving,
      ),
      endorsements: {for (var i = 0; i < endorsements; i++) 'c$i'},
      scandals: [
        for (var i = 0; i < scandals; i++)
          Scandal(evidenceId: 'e$i', severity: 1, week: 1),
      ],
    );
  }

  test('election breakdown sums to share', () {
    for (var seed = 0; seed < 50; seed++) {
      final s = state(
        seed: seed,
        opinion: 30 + seed,
        money: seed,
        endorsements: seed % 4,
        scandals: seed % 3,
        jobs: seed.isEven ? 40 : 60,
      );
      final r = electionResult(s, pack);
      expect(r.breakdown.keys.toSet(), {
        'base',
        'opinion',
        'money',
        'endorsements',
        'scandals',
        'populist',
        'party',
        'debate',
        'places',
        'noise',
      });
      final sum = r.breakdown.values.fold<double>(0, (a, b) => a + b);
      expect(sum, closeTo(r.share, 1e-9));
      expect(r.breakdown['base'], 50);
      expect(
        r.breakdown['opinion'],
        closeTo((30 + seed - 50) * t.electionOpinionFactor, 1e-9),
      );
      expect(
        r.breakdown['money'],
        closeTo(
          (seed / t.electionMoneyDivisor).clamp(0, t.electionMoneyCaps[0]),
          1e-9,
        ),
      );
      expect(r.breakdown['endorsements'], (seed % 4) * t.endorsementPoints);
      expect(
        r.breakdown['scandals'],
        seed % 3 == 0 ? 0 : -t.scandalElectionPenalty,
      );
      expect(r.breakdown['noise']!.abs(), lessThanOrEqualTo(t.electionNoise));
    }
  });

  test('money contribution is capped', () {
    final r = electionResult(state(money: 1000), pack);
    expect(r.breakdown['money'], t.electionMoneyCaps[0]);
  });

  test('the money cap is the election tier\'s', () {
    final capped = pack.copyWith(
      tunables: t.copyWith(electionMoneyCaps: const [6, 15, 20]),
    );
    for (final (tier, cap) in [(1, 6), (2, 15), (3, 20)]) {
      final s = state(money: 1000).copyWith(tier: tier);
      expect(electionResult(s, capped).breakdown['money'], cap);
    }
  });

  test('populist challenger appears when jobs fall', () {
    final ok = electionResult(
      state(jobs: t.populistJobsBelow.toDouble(), cost: 50),
      pack,
    );
    expect(ok.breakdown['populist'], 0);
    final low = electionResult(
      state(jobs: t.populistJobsBelow - 1.0, cost: 50),
      pack,
    );
    expect(low.breakdown['populist'], -t.populistPenalty);
    final pricey = electionResult(
      state(jobs: 80, cost: t.populistCostAbove + 1.0),
      pack,
    );
    expect(pricey.breakdown['populist'], -t.populistPenalty);
    expect(ok.share - low.share, closeTo(t.populistPenalty, 1e-9));
  });

  test('election result is deterministic', () {
    final s = state(seed: 9);
    final a = electionResult(s, pack);
    final b = electionResult(s, pack);
    expect(a.share, b.share);
    expect(a.breakdown, b.breakdown);
  });
}
