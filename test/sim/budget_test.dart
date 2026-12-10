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
import 'package:sustainaville/sim/rng.dart';
import 'package:sustainaville/sim/rules/budget.dart';
import 'package:sustainaville/sim/rules/lean.dart';
import 'package:sustainaville/sim/rules/places.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import 'fixture.dart';

final ContentPack pack = parseContent({
  for (final f in contentFileNames)
    '$f.json': File('assets/content/$f.json').readAsStringSync(),
});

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
            currentBill: s.currentBill!.copyWith(clauseIds: ['clean_air_zone']),
          ),
          pack,
          const PlayerAction.toVote(),
        ),
        WeekPhase.vote => reduce(s, pack, const PlayerAction.castVote(false)),
        _ => reduce(s, pack, const PlayerAction.nextWeek()),
      };
      if (s.phase == WeekPhase.actions) {
        // Whatever a vote does to the pot, this test spends nothing.
        pots.add(s.pot);
        expect(s.currentBill, isNotNull);
      }
      if (s.phase == WeekPhase.recap && s.pot != null) {
        s = s.copyWith(pot: pots.last);
      }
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
