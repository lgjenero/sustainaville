import 'dart:math';

import '../content/content.dart';
import '../model/career.dart';
import '../rng.dart';
import 'places.dart';

/// The player's vote share at the election ending the current tier, with
/// each term listed in [breakdown] (the terms sum to `share`). A share of 50
/// or more wins. Only scandals that broke at this tier count. Reads the noise
/// from `s.rngState` without advancing it.
({double share, Map<String, double> breakdown}) electionResult(
  CareerState s,
  ContentPack c,
) {
  final t = c.tunables;
  final populist =
      s.world.jobs < t.populistJobsBelow ||
      s.world.costOfLiving > t.populistCostAbove;
  // The first story at full price, the rest at `scandalRepeat` of it.
  final stories = s.playerScandals.where((x) => x.tier == s.tier).length;
  final scandals = stories == 0 ? 0 : 1 + (stories - 1) * t.scandalRepeat;
  final rng = SimRng(s.rngState);
  final breakdown = <String, double>{
    'base': 50,
    'opinion': (s.resources.publicOpinion - 50) * t.electionOpinionFactor,
    'money': min(
      s.resources.money / t.electionMoneyDivisor,
      t.electionMoneyCaps[s.tier - 1].toDouble(),
    ),
    'endorsements':
        ((s.endorsements.length + (s.partyEndorsed ? 1 : 0)) *
                t.endorsementPoints)
            .toDouble(),
    'scandals': -scandals.toDouble() * t.scandalElectionPenalty,
    'populist': populist ? -t.populistPenalty.toDouble() : 0,
    'party': partyTerm(s, c),
    'debate': debateTerm(s, c),
    'places': placesTerm(s, c),
    'noise': (rng.nextDouble() * 2 - 1) * t.electionNoise,
  };
  final share = breakdown.values.fold<double>(0, (a, b) => a + b);
  return (share: share, breakdown: breakdown);
}

/// Tier 3: the party's backing, `(partyLoyalty - 50) x
/// partyLoyaltyElectionFactor`. 0 below tier 3.
double partyTerm(CareerState s, ContentPack c) => s.tier < 3
    ? 0
    : (s.partyLoyalty - 50) * c.tunables.partyLoyaltyElectionFactor;

/// Tier 3: the debate's audience meter x `debateFactor`. 0 with no debate,
/// and 0 below tier 3 whatever a debate says.
double debateTerm(CareerState s, ContentPack c) =>
    s.tier < 3 ? 0 : (s.debate?.meter ?? 0) * c.tunables.debateFactor;
