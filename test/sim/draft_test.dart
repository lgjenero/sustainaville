import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/bots.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/rng.dart';
import 'package:sustainaville/sim/rules/draft.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import 'fixture.dart';

void main() {
  final pack = loadFixturePack();

  CareerState tier1(int seed) => generateCareer(content: pack, seed: seed);

  /// Tier 2, actions phase, on a player-sponsored `clean_energy` bill.
  CareerState tier2() {
    var s = tier1(1)
        .copyWith(phase: WeekPhase.promotion, tierScores: const [50.0]);
    s = reduce(s, pack, const PlayerAction.promote());
    s = reduce(s, pack, const PlayerAction.startWeek());
    final voter = s.characters.firstWhere((c) => c.role == 'councillor');
    return s.copyWith(
      characters: [
        for (final c in s.characters)
          c.id == voter.id
              ? c.copyWith(
                  price: const PriceDef(kind: 'cutClauseTag', tag: 'growth'),
                )
              : c,
      ],
      currentBill: Bill(
        id: 'bill_t2_w1',
        templateId: 'clean_energy',
        title: 'Clean energy',
        sponsor: 'player',
        clauseIds: const ['solar_grid', 'factory_retrofit'],
        riderClauseIds: const ['rider_park'],
        publicSupport: 50,
        leanShift: {voter.id: 1},
        priceMetFor: {voter.id},
      ),
    );
  }

  String voterId(CareerState s) =>
      s.characters.firstWhere((c) => c.role == 'councillor').id;

  test('draft only at tier 2+ on your own bill', () {
    final s = tier2();
    expect(legalActions(s, pack), contains(const PlayerAction.draft([])));
    expect(canDraft(s, pack), isTrue);

    final rival = s.copyWith(
      currentBill: s.currentBill!.copyWith(sponsor: 'rival'),
    );
    expect(
      legalActions(rival, pack),
      isNot(contains(const PlayerAction.draft([]))),
    );
    expect(
      () => reduce(rival, pack, const PlayerAction.draft(['solar_grid'])),
      throwsA(isA<IllegalAction>()),
    );

    var t1 = reduce(tier1(1), pack, const PlayerAction.startWeek());
    t1 = t1.copyWith(currentBill: s.currentBill);
    expect(t1.tier, 1);
    expect(
      legalActions(t1, pack),
      isNot(contains(const PlayerAction.draft([]))),
    );

    final none = s.copyWith(actionsLeft: 0);
    expect(
      legalActions(none, pack),
      isNot(contains(const PlayerAction.draft([]))),
    );
  });

  test('draft replaces clauses and keeps riders', () {
    final s = tier2();
    final out = reduce(
      s,
      pack,
      const PlayerAction.draft(['smoke_filters', 'factory_retrofit']),
    );
    expect(out.currentBill!.clauseIds.toSet(), {
      'smoke_filters',
      'factory_retrofit',
    });
    expect(out.currentBill!.riderClauseIds, ['rider_park']);
    expect(out.currentBill!.leanShift, s.currentBill!.leanShift);
    expect(out.actionsLeft, s.actionsLeft - pack.tunables.draftActionCost);
    expect(out.log.last.kind, LogKind.drafted);
    // A met price survives when the cut clause stays out.
    expect(out.currentBill!.priceMetFor, contains(voterId(s)));
  });

  /// [tier2] with nothing latched and room for several actions.
  CareerState fresh() {
    final s = tier2();
    return s.copyWith(
      actionsLeft: 5,
      currentBill: s.currentBill!.copyWith(priceMetFor: {}, leanShift: {}),
    );
  }

  /// One real meeting with the councillor: the moves, then leave.
  CareerState meeting(CareerState s, List<Move> moves) {
    var out = reduce(s, pack, PlayerAction.meet(voterId(s)));
    for (final m in [...moves, const Move.leave()]) {
      out = reduce(out, pack, PlayerAction.move(m));
    }
    return out;
  }

  test('a draft that leaves the tagged clause alone keeps a latched price', () {
    var s = meeting(fresh(), [const Move.cutClause('solar_grid')]);
    expect(s.currentBill!.priceMetFor, contains(voterId(s)));
    s = reduce(
      s,
      pack,
      const PlayerAction.draft(['factory_retrofit', 'smoke_filters']),
    );
    expect(s.currentBill!.priceMetFor, contains(voterId(s)));
  });

  test('a latch reverted in a meeting survives an unrelated draft', () {
    var s = meeting(fresh(), [const Move.cutClause('solar_grid')]);
    s = meeting(s, [const Move.addClause('solar_grid')]);
    expect(s.currentBill!.clauseIds, contains('solar_grid'));
    expect(s.currentBill!.priceMetFor, contains(voterId(s)));
    s = reduce(
      s,
      pack,
      const PlayerAction.draft(['solar_grid', 'smoke_filters']),
    );
    expect(s.currentBill!.priceMetFor, contains(voterId(s)));
  });

  test('a draft that re-adds the cut clause drops the price it met', () {
    var s = meeting(fresh(), [const Move.cutClause('solar_grid')]);
    expect(s.currentBill!.priceMetFor, contains(voterId(s)));
    s = reduce(
      s,
      pack,
      const PlayerAction.draft(['solar_grid', 'smoke_filters']),
    );
    expect(s.currentBill!.priceMetFor, isNot(contains(voterId(s))));
  });

  test('draft rejects clauses outside the template pool', () {
    final s = tier2();
    for (final ids in [
      ['solar_grid', 'bus_lanes'],
      ['solar_grid', 'rider_park'],
      ['solar_grid', 'solar_grid'],
      ['solar_grid'],
      ['factory_retrofit', 'solar_grid'], // same set as the current clauses
    ]) {
      expect(validDraft(s, pack, ids), isFalse, reason: '$ids');
      expect(
        () => reduce(s, pack, PlayerAction.draft(ids)),
        throwsA(isA<IllegalAction>()),
        reason: '$ids',
      );
    }
  });

  test('empty draft is rejected', () {
    final s = tier2();
    expect(
      () => reduce(s, pack, const PlayerAction.draft([])),
      throwsA(isA<IllegalAction>()),
    );
  });

  test('RandomBot never plays the sentinel and builds a valid draft', () {
    final s = tier2();
    final rng = SimRng(7);
    var drafted = 0;
    for (var i = 0; i < 300; i++) {
      final a = RandomBot().choose(s, pack, rng);
      if (a is Draft) {
        expect(a.clauseIds, isNotEmpty);
        expect(validDraft(s, pack, a.clauseIds), isTrue);
        drafted++;
      }
      reduce(s, pack, a);
    }
    expect(drafted, greaterThan(0));
  });
}
