import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/tunables.dart';
import 'package:sustainaville/sim/content/validate.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/actions.dart';
import 'package:sustainaville/sim/rules/election.dart';
import 'package:sustainaville/sim/rules/lean.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import 'fixture.dart';
import 'lean_helpers.dart';

void main() {
  final pack = loadFixturePack();
  final t = pack.tunables;

  /// Wins [s]'s election and promotes.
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

  /// A neutral tier-3 career in party_a. Voters 0 and 1 sit for party_a
  /// (0 fears the whip), voter 2 for party_b (fears the whip), voter 3 for
  /// no party; the rival sits for party_b.
  CareerState tier3({String sponsor = 'player', String? whip = 'yes'}) {
    var s = neutralState(pack).copyWith(
      tier: 3,
      playerPartyId: 'party_a',
      partyLoyalty: t.partyLoyaltyStart,
      partyEndorsed: true,
    );
    final ids = voterIds(s);
    final parties = <String, (String?, String)>{
      ids[0]: ('party_a', 'whip'),
      ids[1]: ('party_a', 'money'),
      ids[2]: ('party_b', 'whip'),
      ids[3]: (null, 'whip'),
      s.rivalId: ('party_b', 'money'),
    };
    for (final MapEntry(:key, :value) in parties.entries) {
      s = editChar(
        s,
        key,
        (x) => x.copyWith(partyId: value.$1, fear: value.$2),
      );
    }
    return s.copyWith(
      currentBill: s.currentBill!.copyWith(sponsor: sponsor, whip: whip),
    );
  }

  Map<String, int> whipShift(CareerState s) {
    final free = s.copyWith(currentBill: s.currentBill!.copyWith(whip: null));
    return {
      for (final id in voterIds(s))
        id: computeLean(s, pack, id) - computeLean(free, pack, id),
    };
  }

  test('whip moves party members who fear it hardest', () {
    final s = tier3();
    final ids = voterIds(s);
    final full = t.whipLean;
    final half = t.whipLean ~/ 2;
    expect(full, greaterThan(half));
    expect(whipFor(s, ids[0]), 1);
    expect(whipFor(s, s.playerId), 1);
    expect(whipFor(s, ids[2]), 0);
    expect(whipFor(s, ids[3]), 0);
    expect(whipShift(s), {
      ids[0]: full,
      ids[1]: half,
      ids[2]: 0,
      ids[3]: 0,
      s.rivalId: 0,
    });

    // A no whip pushes the other way.
    final no = tier3(whip: 'no');
    expect(whipFor(no, ids[0]), -1);
    expect(whipShift(no)[ids[0]], -full);
    expect(whipShift(no)[ids[1]], -half);

    // A rival bill whips the rival's party.
    final rival = tier3(sponsor: 'rival');
    expect(whipFor(rival, s.playerId), 0);
    expect(whipShift(rival), {
      ids[0]: 0,
      ids[1]: 0,
      ids[2]: full,
      ids[3]: 0,
      s.rivalId: half,
    });

    // A crisis bill whips both parties yes.
    final crisis = tier3(sponsor: 'crisis');
    expect(whipFor(crisis, s.playerId), 1);
    expect(whipShift(crisis), {
      ids[0]: full,
      ids[1]: half,
      ids[2]: full,
      ids[3]: 0,
      s.rivalId: half,
    });

    // A free vote whips no one.
    final free = tier3(whip: 'free');
    expect(whipFor(free, ids[0]), 0);
    expect(whipShift(free).values.toSet(), {0});
  });

  test('no whip below tier 3', () {
    for (var seed = 0; seed < 10; seed++) {
      var s = generateCareer(content: pack, seed: seed);
      s = reduce(s, pack, const PlayerAction.startWeek());
      expect(s.currentBill!.whip, isNull);
      expect(s.partyEndorsed, isFalse);

      s = climb(generateCareer(content: pack, seed: seed));
      expect(s.tier, 2);
      expect(s.partyEndorsed, isFalse);
      s = reduce(s, pack, const PlayerAction.startWeek());
      expect(s.currentBill!.whip, isNull);
      expect(whipFor(s, s.playerId), 0);

      s = climb(climb(generateCareer(content: pack, seed: seed)));
      expect(s.tier, 3);
      expect(s.partyLoyalty, t.partyLoyaltyStart);
      expect(s.partyEndorsed, isTrue);
      s = reduce(s, pack, const PlayerAction.startWeek());
      expect(s.currentBill!.whip, pack.bill(s.currentBill!.templateId).whip);
      expect(s.currentBill!.whip, isNotNull);
    }
  });

  test('the whip fear is for tier-3 archetypes only', () {
    final a = pack.archetypes.firstWhere((x) => x.tiers.every((t) => t == 3));
    final low = pack.archetypes.firstWhere((x) => !x.tiers.contains(3));
    final p = pack.copyWith(
      archetypes: [
        for (final x in pack.archetypes)
          x.id == a.id || x.id == low.id
              ? x.copyWith(fears: [...x.fears, 'whip'])
              : x,
      ],
    );
    final problems = validateContent(p);
    expect(problems.where((x) => x.contains(a.id)), isEmpty);
    expect(
      problems,
      contains(
        'Archetype "${low.id}" fear "whip" is for tier-3 archetypes '
        'only',
      ),
    );
  });

  test('defying the whip costs money and loyalty', () {
    final s = tier3().copyWith(
      resources: tier3().resources.copyWith(money: 12),
    );
    // Toeing the line costs nothing.
    expect(resolvePlayerVote(s, pack, true), s);

    final defied = resolvePlayerVote(s, pack, false);
    expect(defied.resources.money, 12 - t.defyWhipMoney);
    expect(defied.partyLoyalty, t.partyLoyaltyStart + t.defyWhipLoyalty);
    expect(defied.partyEndorsed, isTrue);
    final entry = defied.log.last;
    expect(entry.kind, LogKind.defiedWhip);
    expect(entry.tier, 3);
    expect(entry.billId, s.currentBill!.id);
    expect(entry.data['partyId'], 'party_a');
    expect(logKindNames, contains('defiedWhip'));

    // Loyalty under the line loses the party endorsement; money and loyalty
    // never go below 0.
    final broke = s.copyWith(
      resources: s.resources.copyWith(money: 2),
      partyLoyalty: 10,
    );
    final again = resolvePlayerVote(broke, pack, false);
    expect(again.resources.money, 0);
    expect(again.partyLoyalty, 0);
    expect(again.partyEndorsed, isFalse);

    // A free vote or another party's whip cannot be defied.
    final free = tier3(whip: 'free');
    expect(resolvePlayerVote(free, pack, false), free);
    final rival = tier3(sponsor: 'rival');
    expect(resolvePlayerVote(rival, pack, false), rival);

    // The engine records it with the vote.
    final voted = reduce(
      s.copyWith(phase: WeekPhase.vote),
      pack,
      const PlayerAction.castVote(false),
    );
    expect(voted.log.map((e) => e.kind), contains(LogKind.defiedWhip));
    expect(voted.partyLoyalty, t.partyLoyaltyStart + t.defyWhipLoyalty);
  });

  test("a defied whip can flip the tally: the player's vote decides", () {
    // Party_a's two whipped members vote yes; the rest sit at 0 and vote
    // no. With the player that is 3 of 5: the bill passes only if the
    // player toes the line.
    final s = tier3().copyWith(phase: WeekPhase.vote);
    final ids = voterIds(s);
    expect(computeLean(s, pack, ids[0]), greaterThan(0));
    expect(computeLean(s, pack, ids[1]), greaterThan(0));
    for (final id in [ids[2], ids[3], s.rivalId]) {
      expect(computeLean(s, pack, id), lessThanOrEqualTo(0));
    }
    final loyal = reduce(s, pack, const PlayerAction.castVote(true));
    expect(loyal.passedBills.map((b) => b.id), [s.currentBill!.id]);
    expect(loyal.log.map((e) => e.kind), isNot(contains(LogKind.defiedWhip)));

    final defied = reduce(s, pack, const PlayerAction.castVote(false));
    expect(defied.failedBills.map((b) => b.id), [s.currentBill!.id]);
    expect(defied.passedBills, isEmpty);
    expect(
      defied.log.map((e) => e.kind),
      containsAllInOrder([LogKind.defiedWhip, LogKind.billFailed]),
    );
    expect(defied.partyLoyalty, t.partyLoyaltyStart + t.defyWhipLoyalty);
    // Only the player's vote changed.
    expect(
      {...defied.playerVote!}..remove(s.playerId),
      {...loyal.playerVote!}..remove(s.playerId),
    );
  });

  test('loyalty feeds the tier-3 election', () {
    final s = tier3().copyWith(partyLoyalty: 80);
    final r = electionResult(s, pack);
    expect(
      r.breakdown['party'],
      closeTo(30 * t.partyLoyaltyElectionFactor, 1e-9),
    );
    expect(r.breakdown['endorsements'], t.endorsementPoints);
    final unendorsed = electionResult(s.copyWith(partyEndorsed: false), pack);
    expect(unendorsed.breakdown['endorsements'], 0);

    // Defying the whip lowers the share.
    final defied = resolvePlayerVote(tier3(), pack, false);
    expect(
      electionResult(defied, pack).share,
      lessThan(electionResult(tier3(), pack).share),
    );
  });
}
