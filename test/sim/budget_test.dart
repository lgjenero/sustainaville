import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/bots.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/model/world.dart';
import 'package:sustainaville/sim/rng.dart';
import 'package:sustainaville/sim/rules/actions.dart';
import 'package:sustainaville/sim/rules/budget.dart';
import 'package:sustainaville/sim/rules/election.dart';
import 'package:sustainaville/sim/rules/lean.dart';
import 'package:sustainaville/sim/rules/places.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/ui/career/greybox.dart' show logText;

import 'fixture.dart';

/// The shipped content, with the numbers the balance moves pinned to the
/// design's starting values: these tests are about the rules.
final ContentPack pack = () {
  final shipped = parseContent({
    for (final f in contentFileNames)
      '$f.json': File('assets/content/$f.json').readAsStringSync(),
  });
  const raises = {'wealthy': 4, 'fuel': 6, 'fuel_rebate': 4, 'everyone': 6};
  const costs = {'bus_lanes': 4, 'plant_scrubbers': 5, 'air_monitors': 1};
  return shipped.copyWith(
    tunables: shipped.tunables.copyWith(
      potPerWeek: 4,
      potMax: 12,
      dealSeverity: 2,
      dealHeat: 10,
    ),
    funders: [
      for (final f in shipped.funders)
        f.copyWith(
          raises: raises[f.id]!,
          effects: {
            ...f.effects,
            if (f.effects.containsKey(Stat.emissions)) Stat.emissions: -2,
          },
        ),
    ],
    clauses: [
      for (final x in shipped.clauses)
        x.copyWith(budgetCost: costs[x.id] ?? x.budgetCost),
    ],
  );
}();

// Costs 4, 5 and 1.
const _nine = ['bus_lanes', 'plant_scrubbers'];
const _ten = [..._nine, 'air_monitors'];

/// A week-1 career on the floor with the player's clean air bill.
CareerState floor({
  int seed = 1,
  List<String> clauses = _nine,
  String sponsor = 'player',
  int? pot = 4,
  String? funder,
}) {
  final s = reduce(
    generateCareer(content: pack, seed: seed),
    pack,
    const PlayerAction.startWeek(),
  );
  return s.copyWith(
    crisisTag: null,
    pot: pot,
    currentBill: Bill(
      id: 'b',
      templateId: 'clean_air_act',
      title: 'Clean air',
      sponsor: sponsor,
      clauseIds: clauses,
      publicSupport: 50,
      funderId: funder,
    ),
  );
}

CareerState choose(CareerState s, String? id) =>
    reduce(s, pack, PlayerAction.chooseFunder(id));

bool canVote(CareerState s) =>
    legalActions(s, pack).contains(const PlayerAction.toVote());

int short(CareerState s) => shortBy(s, pack, s.currentBill!);

List<String?> offered(CareerState s) => [
  for (final a in legalActions(s, pack).whereType<ChooseFunder>()) a.funderId,
];

void illegal(CareerState s, PlayerAction a) =>
    expect(() => reduce(s, pack, a), throwsA(isA<IllegalAction>()));

/// [s] serving exactly the donors [ids], on its own donor characters.
CareerState withDonors(CareerState s, List<String> ids) {
  final left = [...ids];
  final out = s.copyWith(
    characters: [
      for (final ch in s.characters)
        if (ch.role != 'donor')
          ch
        else if (left.isNotEmpty)
          ch.copyWith(donorId: left.removeAt(0)),
    ],
  );
  expect(left, isEmpty);
  return out;
}

/// [s]'s bill put to a vote every councillor answers the same way, with the
/// player voting [player].
CareerState voted(CareerState s, {bool pass = true, bool? player}) {
  final lean = pass ? 1000 : -1000;
  s = s.copyWith(
    currentBill: s.currentBill!.copyWith(
      leanShift: {for (final ch in s.characters) ch.id: lean},
    ),
  );
  s = reduce(s, pack, const PlayerAction.toVote());
  return reduce(s, pack, PlayerAction.castVote(player ?? pass));
}

/// What paying for [s]'s bill with [funder] leaves, nothing else applied.
CareerState paid(CareerState s, [String? funder]) {
  final bill = s.currentBill!.copyWith(funderId: funder);
  return payForBill(
    s.copyWith(currentBill: bill, passedBills: [...s.passedBills, bill]),
    pack,
    bill,
  );
}

Map<String, int> moods(CareerState s) => {
  for (final e in s.places.entries) e.key: e.value.mood,
};

Map<Stat, double> moved(CareerState before, CareerState after) => {
  for (final x in Stat.values)
    if (after.world[x] != before.world[x]) x: after.world[x] - before.world[x],
};

List<LogEntry> logged(CareerState s, LogKind kind) => [
  for (final e in s.log)
    if (e.kind == kind) e,
];

/// [bot] from [s] to the ending.
CareerState play(CareerState s, Bot bot, {int seed = 5}) {
  final rng = SimRng(seed);
  for (var step = 0; s.phase != WeekPhase.ended; step++) {
    expect(step, lessThan(5000), reason: 'never ends');
    s = reduce(s, pack, bot.choose(s, pack, rng));
  }
  return s;
}

void main() {
  test('the pot fills each week', () {
    var s = generateCareer(content: pack, seed: 1);
    expect(s.pot, 0);
    final pots = <int?>[];
    while (s.phase != WeekPhase.election) {
      s = switch (s.phase) {
        WeekPhase.briefing => reduce(s, pack, const PlayerAction.startWeek()),
        // Nothing is spent: every bill is made one that costs nothing.
        WeekPhase.actions => reduce(
          s.copyWith(
            currentBill: s.currentBill!.copyWith(clauseIds: ['pay_as_you_throw']),
          ),
          pack,
          const PlayerAction.toVote(),
        ),
        WeekPhase.vote => reduce(s, pack, const PlayerAction.castVote(false)),
        _ => reduce(s, pack, const PlayerAction.nextWeek()),
      };
      if (s.phase == WeekPhase.actions) pots.add(s.pot);
    }
    expect(pots, [4, 8, 12, 12, 12]);

    s = s.copyWith(resources: s.resources.copyWith(publicOpinion: 100));
    s = reduce(s, pack, const PlayerAction.holdElection());
    expect(s.phase, WeekPhase.promotion);
    s = reduce(s, pack, const PlayerAction.promote());
    expect(s.pot, 0);
    s = reduce(s, pack, const PlayerAction.startWeek());
    expect(s.pot, 4);
  });

  test('only your own bills cost public money', () {
    expect(short(floor()), 5);
    for (final sponsor in ['rival', 'crisis']) {
      final s = floor(sponsor: sponsor, pot: 0);
      expect(billCost(pack, s.currentBill!), 9);
      expect(short(s), 0);
      expect(canVote(s), isTrue);
    }
  });

  test('the bill cost leaves riders out and may be negative', () {
    final s = floor(clauses: ['clean_air_zone']);
    expect(billCost(pack, s.currentBill!), -1);
    final rider = pack.clauses.firstWhere((x) => x.isRider).id;
    expect(
      billCost(pack, s.currentBill!.copyWith(riderClauseIds: [rider])),
      -1,
    );
    expect(short(s.copyWith(pot: 0)), 0);
  });

  test('a short bill cannot go to the vote', () {
    final s = floor();
    expect(canVote(s), isFalse);
    illegal(s, const PlayerAction.toVote());

    final ten = floor(clauses: _ten);
    expect(canVote(choose(ten, 'fuel')), isTrue);
    expect(short(choose(ten, 'wealthy')), 2);
    expect(canVote(choose(ten, 'wealthy')), isFalse);

    final dealt = choose(
      withDonors(floor(clauses: _ten, pot: 0), ['kessler_homes']),
      'deal:kessler_homes',
    );
    expect(raisedBy(dealt, pack, dealt.currentBill!), 10);
    expect(canVote(dealt), isTrue);
    expect(
      reduce(dealt, pack, const PlayerAction.toVote()).phase,
      WeekPhase.vote,
    );
  });

  test('what a funder raises', () {
    final s = withDonors(floor(pot: 12), ['kessler_homes']);
    int raised(String? id) =>
        raisedBy(s, pack, s.currentBill!.copyWith(funderId: id));
    expect(raised(null), 0);
    expect(raised('wealthy'), 4);
    expect(raised('fuel'), 6);
    // A deal raises exactly the shortfall, and there is none.
    expect(raised('deal:kessler_homes'), 0);
    // Choices that mean nothing are nobody.
    expect(raised('gone'), 0);
    expect(raised('deal:gone'), 0);
    final rival = floor(sponsor: 'rival', funder: 'fuel');
    expect(raisedBy(rival, pack, rival.currentBill!), 0);
  });

  test('a choice that stops being valid counts as nobody', () {
    var s = withDonors(floor(), ['kessler_homes']);
    s = choose(s, 'deal:kessler_homes');
    expect(canVote(s), isTrue);
    final gone = s.copyWith(
      characters: [
        for (final ch in s.characters)
          ch.role == 'donor' ? ch.copyWith(role: 'retired') : ch,
      ],
    );
    expect(short(gone), 5);
    expect(canVote(gone), isFalse);
    expect(offered(gone), isNot(contains('deal:kessler_homes')));
    expect(canVote(choose(gone, 'fuel')), isTrue);
    for (final id in ['gone', 'deal:gone', 'deal:']) {
      final bad = floor(funder: id);
      final ch = bad.characters.firstWhere((x) => x.role == 'councillor');
      expect(funderLean(bad, pack, bad.currentBill!, ch), 0);
      expect(funderVotes(bad, pack, id), 0);
      expect(canVote(bad), isFalse);
    }
  });

  test('who would pay as things stand', () {
    String? of(CareerState s) => funderOf(s, pack, s.currentBill!);
    final s = withDonors(floor(), ['kessler_homes']);
    CareerState on(String? id, [CareerState? from]) => (from ?? s).copyWith(
      currentBill: (from ?? s).currentBill!.copyWith(funderId: id),
    );
    expect(of(s), isNull);
    expect(of(on('fuel_rebate')), 'fuel_rebate');
    expect(of(on('deal:kessler_homes')), 'deal:kessler_homes');
    // Not serving, not a funder at all: nobody.
    expect(of(on('deal:brightmarket')), isNull);
    expect(of(on('gone')), isNull);
    expect(of(on('fuel', floor(sponsor: 'rival'))), isNull);
    expect(of(on('fuel', floor(pot: null))), isNull);
  });

  test('what would be left in the pot', () {
    int? left(CareerState s) => potAfter(s, pack, s.currentBill!);
    for (final (pot, funder, want) in [
      (9, null, 0),
      (11, null, 2),
      (4, 'fuel', 1),
      (12, 'fuel', 9),
    ]) {
      final s = floor(pot: pot, funder: funder);
      expect(left(s), want, reason: '$pot $funder');
      expect(paid(s, funder).pot, want, reason: '$pot $funder');
    }
    expect(left(floor(pot: 12, clauses: ['air_monitors'], funder: 'fuel')), 12);
    expect(left(floor(pot: null)), isNull);
    expect(left(floor(sponsor: 'rival')), 4);
  });

  test('choosing who pays is free and changeable', () {
    var s = withDonors(floor(), ['kessler_homes']);
    const taxes = ['wealthy', 'fuel', 'fuel_rebate', 'everyone'];
    expect(funderChoices(s, pack), [...taxes, 'deal:kessler_homes']);
    expect(offered(s), [...taxes, 'deal:kessler_homes']);
    illegal(s, const PlayerAction.chooseFunder(null));
    s = choose(s, 'fuel');
    expect(s.currentBill!.funderId, 'fuel');
    expect(s.actionsLeft, 3);
    expect(offered(s), [
      null,
      'wealthy',
      'fuel_rebate',
      'everyone',
      'deal:kessler_homes',
    ]);
    illegal(s, const PlayerAction.chooseFunder('fuel'));
    s = choose(s, 'everyone');
    s = choose(s, null);
    expect(s.currentBill!.funderId, isNull);
    expect(s.actionsLeft, 3);
    // Still open with no actions left.
    expect(offered(s.copyWith(actionsLeft: 0)), contains('fuel'));

    const fuel = PlayerAction.chooseFunder('fuel');
    illegal(s, const PlayerAction.chooseFunder('nobody'));
    for (final no in [
      floor(sponsor: 'rival'),
      floor(sponsor: 'crisis'),
      floor().copyWith(phase: WeekPhase.vote),
      floor().copyWith(phase: WeekPhase.briefing),
      floor(pot: null),
    ]) {
      expect(canFund(no), isFalse);
      expect(offered(no), isEmpty);
      illegal(no, fuel);
    }
  });

  test('deals come from dirty donors', () {
    const deal = 'deal:kessler_homes';
    // Kessler is dirty; the residents and Wendlight are not.
    final s = withDonors(floor(), [
      'residents_fund',
      'kessler_homes',
      'wendlight_solar',
    ]);
    List<String> deals(CareerState s, [ContentPack? c]) => [
      for (final id in funderChoices(s, c ?? pack))
        if (dealDonorId(id) != null) id,
    ];
    expect(deals(s), [deal]);
    expect(dealDonorId(deal), 'kessler_homes');
    expect(dealDonorId('fuel'), isNull);
    expect(dealDonorId(null), isNull);
    // Tapped for a donation already: still there.
    expect(deals(s.copyWith(donorsTapped: {'kessler_homes'})), [deal]);
    // A donor who wants nothing has nothing to sell.
    final wantless = pack.copyWith(
      donors: [for (final d in pack.donors) d.copyWith(demandTag: null)],
    );
    expect(deals(s, wantless), isEmpty);
    // Not of this tier, or retired.
    expect(deals(s.copyWith(tier: 3)), isEmpty);
    expect(
      deals(
        s.copyWith(
          characters: [
            for (final ch in s.characters)
              ch.role == 'donor' ? ch.copyWith(role: 'retired') : ch,
          ],
        ),
      ),
      isEmpty,
    );
    // One bill a term each.
    LogEntry funded(int tier) => LogEntry(
      kind: LogKind.corporateDeal,
      week: 1,
      tier: tier,
      data: const {'donorId': 'kessler_homes', 'raised': 3},
    );
    expect(deals(s.copyWith(log: [funded(1)])), isEmpty);
    expect(deals(s.copyWith(log: [funded(2)])), [deal]);
  });

  test('dropping a clause is free', () {
    var s = floor(clauses: _ten, pot: 0);
    expect(s.tier, 1);
    s = reduce(s, pack, const PlayerAction.dropClause('bus_lanes'));
    expect(s.currentBill!.clauseIds, ['plant_scrubbers', 'air_monitors']);
    expect(s.actionsLeft, 3);
    illegal(s, const PlayerAction.dropClause('bus_lanes'));
    s = s.copyWith(actionsLeft: 0);
    s = reduce(s, pack, const PlayerAction.dropClause('air_monitors'));
    expect(s.currentBill!.clauseIds, ['plant_scrubbers']);
    expect(legalActions(s, pack).whereType<DropClause>(), isEmpty);
    illegal(s, const PlayerAction.dropClause('plant_scrubbers'));

    const drop = PlayerAction.dropClause('bus_lanes');
    illegal(floor(sponsor: 'rival'), drop);
    illegal(floor(sponsor: 'crisis'), drop);
    illegal(floor(pot: null), drop);
    illegal(floor().copyWith(phase: WeekPhase.vote), drop);
  });

  test('a price only the dropped clause met stops being met', () {
    var s = floor(clauses: _ten);
    final [a, b, d, ...] = [
      for (final ch in s.characters)
        if (ch.role == 'councillor') ch.id,
    ];
    final transit = pack.clause('bus_lanes').tags['transit'] ?? 0;
    expect(transit, greaterThan(0));
    for (final id in ['plant_scrubbers', 'air_monitors']) {
      expect(pack.clause(id).tags['transit'] ?? 0, lessThanOrEqualTo(0));
    }
    PriceDef price(String id, PriceDef old) => id == a
        ? const PriceDef(kind: 'addClauseTag', tag: 'transit')
        : id == b
        ? const PriceDef(kind: 'money', amount: 5)
        : id == d
        ? const PriceDef(kind: 'cutClauseTag', tag: 'transit')
        : old;
    s = s.copyWith(
      characters: [
        for (final ch in s.characters)
          ch.copyWith(price: price(ch.id, ch.price)),
      ],
      currentBill: s.currentBill!.copyWith(priceMetFor: {a, b, d}),
    );
    final other = reduce(
      s,
      pack,
      const PlayerAction.dropClause('air_monitors'),
    );
    expect(other.currentBill!.priceMetFor, {a, b, d});
    s = reduce(s, pack, const PlayerAction.dropClause('bus_lanes'));
    expect(s.currentBill!.priceMetFor, {b, d});
  });

  test('a bill can always be made to fit', () {
    for (final b in pack.bills.where((b) => b.sponsor == 'player')) {
      final pool = [
        for (final id in b.clausePool)
          if (!pack.clause(id).isRider) id,
      ];
      var s = floor(clauses: pool, pot: 0);
      s = s.copyWith(
        tier: b.tiers.first,
        currentBill: s.currentBill!.copyWith(templateId: b.id),
      );
      final costliest = [...pool]
        ..sort(
          (x, y) =>
              pack.clause(y).budgetCost.compareTo(pack.clause(x).budgetCost),
        );
      for (final id in costliest.take(pool.length - 1)) {
        s = reduce(s, pack, PlayerAction.dropClause(id));
      }
      s = choose(s, 'everyone');
      expect(s.currentBill!.clauseIds, [costliest.last]);
      expect(canVote(s), isTrue, reason: b.id);
    }
  });

  test('the choice outlives an edit', () {
    var s = choose(floor(clauses: ['bus_lanes', 'cycle_network']), 'wealthy');
    expect(canVote(s), isTrue);
    final ch = s.characters.firstWhere((x) => x.role == 'councillor');
    s = reduce(s, pack, PlayerAction.meet(ch.id));
    s = reduce(
      s,
      pack,
      const PlayerAction.move(Move.addClause('plant_scrubbers')),
    );
    if (s.phase == WeekPhase.meeting) {
      s = reduce(s, pack, const PlayerAction.move(Move.leave()));
    }
    expect(s.phase, WeekPhase.actions);
    expect(s.currentBill!.clauseIds, contains('plant_scrubbers'));
    expect(s.currentBill!.funderId, 'wealthy');
    expect(canVote(s), isFalse);
    s = reduce(s, pack, const PlayerAction.dropClause('plant_scrubbers'));
    expect(s.currentBill!.funderId, 'wealthy');
    expect(canVote(s), isTrue);
  });

  test('councillors react to a tax', () {
    var s = withDonors(floor(), ['kessler_homes']);
    final id = s.characters.firstWhere((x) => x.role == 'councillor').id;
    s = s.copyWith(
      characters: [
        for (final x in s.characters)
          x.id == id
              ? x.copyWith(agenda: {'tax': -2}, trust: 0, fear: 'money')
              : x,
      ],
    );
    final ch = s.characters.firstWhere((x) => x.id == id);
    final clauses = [for (final x in _nine) pack.clause(x)];
    final agenda = agendaTerm(ch.agenda, clauses, pack.tunables);
    final before = computeLean(s, pack, id);
    for (final (funder, moved) in [
      ('wealthy', -12),
      ('fuel', -12),
      ('everyone', -24),
      ('deal:kessler_homes', 0),
    ]) {
      final next = choose(s, funder);
      expect(computeLean(next, pack, id) - before, moved, reason: funder);
      expect(funderLean(next, pack, next.currentBill!, ch), moved);
      expect(
        estimatedStep(next, pack, id),
        stepOf(agenda + moved, pack.tunables),
        reason: funder,
      );
    }
    // No budget, no reaction.
    final off = s.copyWith(
      pot: null,
      currentBill: s.currentBill!.copyWith(funderId: 'everyone'),
    );
    expect(computeLean(off, pack, id), before);
  });

  test('funderVotes matches what passing would do', () {
    void check(CareerState s) {
      for (final f in pack.funders) {
        final after = s.copyWith(
          places: {
            for (final e in s.places.entries)
              e.key: e.value.copyWith(
                mood: (e.value.mood + (f.mood[pack.place(e.key).wealth] ?? 0))
                    .clamp(-100, 100),
              ),
          },
        );
        expect(
          funderVotes(s, pack, f.id),
          closeTo(
            placesTerm(after, pack) -
                placesTerm(s, pack) +
                f.opinion * pack.tunables.electionOpinionFactor,
            1e-9,
          ),
          reason: f.id,
        );
      }
    }

    final s = withDonors(floor(), ['kessler_homes']);
    check(s);
    // Moods stop at the floor, and an organised place turns out in force.
    check(
      s.copyWith(
        places: {
          for (final e in s.places.entries)
            e.key: e.value.copyWith(mood: -95, organised: true),
        },
      ),
    );
    expect(funderVotes(s, pack, 'wealthy'), closeTo(-0.9, 0.05));
    expect(funderVotes(s, pack, 'deal:kessler_homes'), 0);
  });

  group('a payer that brings the populist penalty', () {
    CareerState at({
      double jobs = 80,
      double cost = 40,
      int? pot = 4,
      String sponsor = 'player',
    }) {
      final s = floor(pot: pot, sponsor: sponsor, clauses: ['air_monitors']);
      return s.copyWith(
        world: s.world.copyWith(jobs: jobs, costOfLiving: cost),
      );
    }

    final t = pack.tunables;
    double clause(Stat x) => pack.clause('air_monitors').effects[x] ?? 0;
    // Where the bill alone lands exactly on a line.
    final costLine = t.populistCostAbove - clause(Stat.costOfLiving);
    final jobsLine = t.populistJobsBelow - clause(Stat.jobs);
    Set<Stat> by(CareerState s, String? id) =>
        funderPopulist(s, pack, s.currentBill!, id);

    test('is named by the line it crosses', () {
      expect(by(at(cost: costLine), 'fuel'), {Stat.costOfLiving});
      expect(by(at(jobs: jobsLine), 'wealthy'), {Stat.jobs});
      // On the line is not over it.
      expect(by(at(cost: costLine - 2), 'fuel'), isEmpty);
      expect(by(at(cost: costLine - 1.5), 'fuel'), {Stat.costOfLiving});
      // It does nothing to that stat.
      expect(by(at(cost: costLine), 'wealthy'), isEmpty);
    });

    test('counts the whole bill', () {
      final s = floor(clauses: ['bus_lanes']);
      final levy = pack.copyWith(
        clauses: [
          for (final x in pack.clauses)
            x.id == 'bus_lanes'
                ? x.copyWith(effects: {Stat.costOfLiving: 5})
                : x,
        ],
      );
      Set<Stat> from(double cost) {
        final at = s.copyWith(
          world: s.world.copyWith(jobs: 80, costOfLiving: cost),
        );
        return funderPopulist(at, levy, at.currentBill!, 'fuel');
      }

      expect(from(50), isEmpty);
      expect(from(54), {Stat.costOfLiving});
      // Over without this payer.
      expect(from(56), isEmpty);
    });

    test('is not named when voters would punish the player anyway', () {
      expect(by(at(cost: costLine + 1), 'fuel'), isEmpty);
      // The penalty comes once, so a second line adds nothing.
      expect(by(at(cost: costLine, jobs: jobsLine - 1), 'fuel'), isEmpty);
    });

    test('is never nobody, a deal, or anyone without a pot', () {
      final s = withDonors(at(cost: costLine), ['kessler_homes']);
      expect(by(s, null), isEmpty);
      expect(by(s, 'deal:kessler_homes'), isEmpty);
      expect(by(at(cost: costLine, pot: null), 'fuel'), isEmpty);
      expect(by(at(cost: costLine, sponsor: 'rival'), 'fuel'), isEmpty);
    });

    test('matches the election', () {
      for (final cost in [costLine - 2, costLine - 1, costLine]) {
        for (final id in ['wealthy', 'fuel', 'fuel_rebate', 'everyone']) {
          double penalty(String? id) {
            final start = at(cost: cost);
            final s = voted(id == null ? start : choose(start, id));
            expect(s.passedBills, hasLength(1));
            return electionResult(s, pack).breakdown['populist']!;
          }

          expect(
            by(at(cost: cost), id).isNotEmpty,
            penalty(id) < penalty(null),
            reason: '$cost $id',
          );
        }
      }
    });
  });

  group('paying', () {
    test('a passed bill is charged', () {
      final s = voted(choose(floor(), 'fuel'));
      expect(s.passedBills, hasLength(1));
      expect(s.pot, 1);
      expect(logged(s, LogKind.taxed), hasLength(1));
      // Nobody needed: the pot pays.
      expect(voted(floor(pot: 12)).pot, 3);

      // A bill that raises money fills the pot, as far as it goes.
      final levy = ['empty_homes_tax'];
      expect(voted(floor(clauses: levy)).pot, 6);
      expect(voted(floor(clauses: levy, pot: 11)).pot, 12);
      // So does what a tax has left over.
      expect(voted(floor(clauses: levy, funder: 'everyone')).pot, 12);

      // Voted against, and passed all the same.
      final against = voted(choose(floor(), 'fuel'), player: false);
      expect(against.passedBills, hasLength(1));
      expect(against.pot, 1);
      expect(logged(against, LogKind.taxed), hasLength(1));
    });

    test('a failed bill costs nothing', () {
      final plain = voted(floor(pot: 12), pass: false);
      for (final id in ['fuel', 'everyone', 'deal:kessler_homes']) {
        final s = voted(
          withDonors(floor(pot: 12, funder: id), ['kessler_homes']),
          pass: false,
        );
        expect(s.failedBills, hasLength(1));
        expect(s.pot, 12);
        expect(s.world, plain.world);
        expect(s.resources, plain.resources);
        expect(s.places, plain.places);
        expect(s.evidence, isEmpty);
        expect(s.ious, isEmpty);
        expect(s.log, plain.log);
      }
    });

    test('nothing is charged without a pot, or for another\'s bill', () {
      for (final s in [
        floor(pot: null, funder: 'fuel'),
        floor(sponsor: 'rival', funder: 'fuel'),
        floor(sponsor: 'crisis', funder: 'everyone'),
      ]) {
        expect(payForBill(s, pack, s.currentBill!), s);
        final done = voted(s);
        expect(done.passedBills, hasLength(1));
        expect(done.pot, s.pot);
        expect(logged(done, LogKind.taxed), isEmpty);
      }
      // A choice that means nothing is nobody: only the bill is charged.
      for (final id in ['gone', 'deal:gone']) {
        final s = floor(pot: 12);
        final done = paid(s, id);
        expect(done.pot, 3);
        expect(done.log, s.log);
        expect(done.evidence, isEmpty);
        expect(done.ious, isEmpty);
      }
    });

    test('paying draws nothing', () {
      final s = withDonors(floor(), ['kessler_homes']);
      for (final id in [null, ...funderChoices(s, pack)]) {
        expect(paid(s, id).rngState, s.rngState, reason: id);
      }
    });

    test('the wealthy notice', () {
      final s = floor();
      var after = paid(s, 'wealthy');
      expect(moods(after), {
        for (final id in s.places.keys) id: id == 'sutton' ? -20 : 0,
      });
      expect(moved(s, after), {Stat.jobs: -1});
      expect(after.resources, s.resources);
      expect(logged(after, LogKind.taxed).single.data, {
        'funderId': 'wealthy',
        'raised': 4,
        'opinionDelta': 0,
      });
      expect(logged(after, LogKind.taxed).single.billId, 'b');

      void gives(CareerState s, String id, int amount) =>
          expect(donationAmount(s, pack, pack.donor(id)), amount, reason: id);
      for (final d in pack.donors) {
        gives(s, d.id, d.amount);
        // A third less, rounded down, but never nothing.
        gives(after, d.id, d.amount == 1 ? 1 : d.amount * 2 ~/ 3);
        // The other taxes leave donors alone.
        gives(paid(s, 'everyone'), d.id, d.amount);
      }
      gives(after, 'silver_wend_club', 1);
      // Not again by a second wealth tax.
      after = paid(after.copyWith(week: 2), 'wealthy');
      expect(logged(after, LogKind.taxed), hasLength(2));
      gives(after, 'kessler_homes', 8);
      // What fundraising brings in is what was quoted.
      final rich = fundraise(
        withDonors(after, ['kessler_homes']),
        pack,
        'kessler_homes',
      );
      expect(rich.resources.money, after.resources.money + 8);
      // Full after promotion.
      gives(after.copyWith(tier: 2), 'kessler_homes', 12);
    });

    test('fuel tax falls hardest on the poor', () {
      final s = floor();
      final plain = paid(s, 'fuel');
      expect(moved(s, plain), {Stat.emissions: -2, Stat.costOfLiving: 2});
      expect(moods(plain), {
        'riverside': -15,
        'hillcrest': -15,
        'market_row': -8,
        'sutton': 0,
      });
      final rebate = paid(s, 'fuel_rebate');
      expect(moved(s, rebate), {Stat.emissions: -2});
      expect(moods(rebate), {
        'riverside': -5,
        'hillcrest': -5,
        'market_row': -8,
        'sutton': 0,
      });
    });

    test('everyone pays', () {
      final s = floor();
      final after = paid(s, 'everyone');
      expect(moods(after).values.toSet(), {-8});
      expect(moved(s, after), {Stat.costOfLiving: 1});
      expect(
        after.resources,
        s.resources.copyWith(publicOpinion: s.resources.publicOpinion - 2),
      );
      expect(logged(after, LogKind.taxed).single.data['opinionDelta'], -2);
      // What the floor left of it, not what was asked for.
      final low = paid(
        s.copyWith(resources: s.resources.copyWith(publicOpinion: 1)),
        'everyone',
      );
      expect(low.resources.publicOpinion, 0);
      expect(logged(low, LogKind.taxed).single.data['opinionDelta'], -1);
    });

    test('a tax adds to what a site did', () {
      final s = floor(clauses: ['incinerator'], pot: 12, funder: 'fuel');
      final built = voted(
        s.copyWith(
          currentBill: s.currentBill!.copyWith(sitePlaceId: 'riverside'),
        ),
      );
      expect(moods(built), {
        'riverside': -60,
        'hillcrest': -15,
        'market_row': -8,
        'sutton': 0,
      });
      expect(
        [
          for (final e in built.places.entries)
            if (e.value.burdened) e.key,
        ],
        ['riverside'],
      );

      // Taxed to the floor, and nothing built: no place organises.
      final always = pack.copyWith(
        tunables: pack.tunables.copyWith(organiseChance: 1),
      );
      var taxed = floor();
      for (var i = 0; i < 15; i++) {
        taxed = paid(taxed, 'everyone');
      }
      expect(moods(taxed).values.toSet(), {-100});
      expect(taxed.places.values.any((x) => x.burdened), isFalse);
      expect(organiseRoll(taxed, always), taxed);
    });

    test('a deal leaves a trail', () {
      final s = withDonors(floor(), ['kessler_homes']);
      final donor = s.characters.firstWhere(
        (x) => x.donorId == 'kessler_homes',
      );
      final after = paid(s, 'deal:kessler_homes');
      expect(after.pot, 0);
      expect(
        after.evidence.single,
        Evidence(
          id: after.evidence.single.id,
          kind: LogKind.corporateDeal.name,
          characterId: donor.id,
          severity: 2,
          week: s.week,
        ),
      );
      expect(after.resources, s.resources.copyWith(heat: 10));
      expect(after.donorsTapped, s.donorsTapped);
      expect(
        after.ious.single,
        Iou(
          id: after.ious.single.id,
          creditorId: donor.id,
          debtorId: 'player',
          demandTag: 'growth',
        ),
      );
      expect(after.places, s.places);
      expect(after.world, s.world);
      expect(after.characters, s.characters);
      final e = after.log.last;
      expect(e.kind, LogKind.corporateDeal);
      expect(e.characterId, donor.id);
      expect(e.billId, 'b');
      expect(e.data, {'donorId': 'kessler_homes', 'raised': 5});
      expect(after.log, hasLength(s.log.length + 1));

      // One bill a term, and another after a promotion if still serving.
      const deal = 'deal:kessler_homes';
      expect(funderChoices(after, pack), isNot(contains(deal)));
      final climbs = pack.copyWith(
        donors: [
          for (final d in pack.donors)
            d.id == 'kessler_homes' ? d.copyWith(tiers: [1, 2]) : d,
        ],
      );
      expect(funderChoices(after.copyWith(tier: 2), climbs), contains(deal));

      // Heat stops at the top.
      final hot = s.copyWith(resources: s.resources.copyWith(heat: 95));
      expect(paid(hot, deal).resources.heat, 100);
    });

    test('a deal the bill did not need still happens', () {
      final s = withDonors(floor(pot: 12), ['kessler_homes']);
      final after = paid(s, 'deal:kessler_homes');
      expect(after.pot, 3);
      expect(after.evidence, hasLength(1));
      expect(after.ious, hasLength(1));
      expect(after.resources.heat, 10);
      expect(after.log.last.data, {'donorId': 'kessler_homes', 'raised': 0});
    });

    test('the debt is for a later bill', () {
      // The bypass is just what Kessler wants; voting no would break faith.
      final s = withDonors(
        floor(clauses: ['northern_bypass'], pot: 0),
        ['kessler_homes'],
      );
      final done = voted(choose(s, 'deal:kessler_homes'), player: false);
      expect(done.pot, 0);
      expect(done.ious.single.calledIn, isFalse);
      expect(logged(done, LogKind.favourBroken), isEmpty);
      final next = done.copyWith(
        currentBill: s.currentBill!.copyWith(id: 'next'),
      );
      expect(demandForBill(next, pack)?.id, done.ious.single.id);
      final broken = resolvePlayerVote(next, pack, false);
      expect(logged(broken, LogKind.favourBroken), hasLength(1));
    });

    test('who paid for it', () {
      LogEntry entry(LogKind kind, int raised, {int tier = 1, int week = 1}) =>
          LogEntry(
            kind: kind,
            week: week,
            tier: tier,
            data: {'raised': raised},
          );
      final small = entry(LogKind.taxed, 4);
      final deal = entry(LogKind.corporateDeal, 9, tier: 2);
      final early = entry(LogKind.taxed, 6, week: 2);
      final late = entry(LogKind.taxed, 6, tier: 3);
      final s = floor().copyWith(
        tier: 3,
        log: [
          small,
          early,
          entry(LogKind.sited, 99),
          deal,
          late,
        ],
      );
      expect(whoPaidForIt(s), [deal, late, early]);
      expect(whoPaidForIt(s.copyWith(log: [small])), [small]);
      expect(whoPaidForIt(s.copyWith(pot: null)), isEmpty);
      expect(whoPaidForIt(floor()), isEmpty);
    });

    test('the log says who paid', () {
      final s = withDonors(floor(), ['kessler_homes']);
      String said(String id) {
        final after = paid(s, id);
        return logText(after.log.last, after, pack);
      }

      expect(said('wealthy'), 'To pay for Clean air, you chose to tax the '
          'wealthy.');
      expect(said('fuel_rebate'), 'To pay for Clean air, you chose to tax '
          'fuel, with a rebate.');
      expect(said('everyone'), 'To pay for Clean air, you chose to tax '
          'everyone — public opinion −2.');
      final name = s.characters
          .firstWhere((x) => x.donorId == 'kessler_homes')
          .name;
      expect(said('deal:kessler_homes'), 'You let $name pay for Clean air.');
    });
  });

  test('the budget and the choice survive json', () {
    final s = choose(floor(), 'fuel');
    expect(
      CareerState.fromJson(
        jsonDecode(jsonEncode(s.toJson())) as Map<String, dynamic>,
      ),
      s,
    );
    for (final a in const [
      PlayerAction.chooseFunder('fuel'),
      PlayerAction.chooseFunder(null),
      PlayerAction.dropClause('bus_lanes'),
    ]) {
      expect(PlayerAction.fromJson(a.toJson()), a);
    }
  });

  test('an old save has no budget', () {
    final m4 = jsonDecode(
      File('test/fixtures/m4_save.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final placed = jsonDecode(
      jsonEncode(generateCareer(content: pack, seed: 4).toJson()),
    ) as Map<String, dynamic>..remove('pot');
    for (final json in [m4, placed]) {
      var s = CareerState.fromJson(json);
      expect(s.pot, isNull);
      for (final bot in [CleanBot(), DirtyBot(), RandomBot()]) {
        final rng = SimRng(5);
        var at = s;
        for (var step = 0; at.phase != WeekPhase.ended; step++) {
          expect(step, lessThan(5000));
          final legal = legalActions(at, pack);
          expect(legal.whereType<ChooseFunder>(), isEmpty);
          expect(legal.whereType<DropClause>(), isEmpty);
          expect(funderChoices(at, pack), isEmpty);
          if (at.phase == WeekPhase.actions) expect(canVote(at), isTrue);
          at = reduce(at, pack, bot.choose(at, pack, rng));
          expect(at.pot, isNull);
        }
      }
      // A promotion does not switch it on.
      if (s.tier == 1) {
        s = reduce(
          s.copyWith(phase: WeekPhase.promotion, tierScores: const [50.0]),
          pack,
          const PlayerAction.promote(),
        );
        expect(s.pot, isNull);
      }
    }
  });

  test('a pack with no funders has no budget', () {
    final plain = loadFixturePack();
    var s = generateCareer(content: plain, seed: 1);
    expect(s.pot, isNull);
    s = reduce(s, plain, const PlayerAction.startWeek());
    expect(s.pot, isNull);
    expect(funderChoices(s, plain), isEmpty);
  });

  test('the budget leaves a seed its cast, bills and events', () {
    final bare = pack.copyWith(funders: const []);
    for (var seed = 1; seed <= 10; seed++) {
      var a = generateCareer(content: pack, seed: seed);
      var b = generateCareer(content: bare, seed: seed);
      a = reduce(a, pack, const PlayerAction.startWeek());
      b = reduce(b, bare, const PlayerAction.startWeek());
      expect(a.copyWith(pot: null), b);
      if (canVote(a)) continue;
      // Nor does choosing or dropping draw.
      expect(choose(a, 'fuel').rngState, b.rngState);
      final id = a.currentBill!.clauseIds.first;
      expect(reduce(a, pack, PlayerAction.dropClause(id)).rngState, b.rngState);
    }
  });

  test('every bot finishes', () {
    for (final make in <Bot Function()>[
      RandomBot.new,
      CleanBot.new,
      DirtyBot.new,
      OpportunistBot.new,
    ]) {
      for (var seed = 1; seed <= 50; seed++) {
        final s = play(
          generateCareer(content: pack, seed: seed),
          make(),
          seed: seed * 31,
        );
        expect(s.ending, isNotNull);
      }
    }
  });
}
