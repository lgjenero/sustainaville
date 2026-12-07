import 'dart:math';

import '../content/content.dart';
import '../model/career.dart';
import '../rng.dart';

/// The player's vote share at the tier-1 election, with each term listed in
/// [breakdown] (the terms sum to `share`). A share of 50 or more wins.
/// Reads the noise from `s.rngState` without advancing it.
({double share, Map<String, double> breakdown}) electionResult(
  CareerState s,
  ContentPack c,
) {
  final t = c.tunables;
  final populist =
      s.world.jobs < t.populistJobsBelow ||
      s.world.costOfLiving > t.populistCostAbove;
  final rng = SimRng(s.rngState);
  final breakdown = <String, double>{
    'base': 50,
    'opinion': (s.resources.publicOpinion - 50) * t.electionOpinionFactor,
    'money': min(
      s.resources.money / t.electionMoneyDivisor,
      t.electionMoneyCap.toDouble(),
    ),
    'endorsements': (s.endorsements.length * t.endorsementPoints).toDouble(),
    'scandals': -(s.scandals.length * t.scandalElectionPenalty).toDouble(),
    'populist': populist ? -t.populistPenalty.toDouble() : 0,
    'noise': (rng.nextDouble() * 2 - 1) * t.electionNoise,
  };
  final share = breakdown.values.fold<double>(0, (a, b) => a + b);
  return (share: share, breakdown: breakdown);
}
