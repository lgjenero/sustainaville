import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/content/tunables.dart';
import 'package:sustainaville/sim/content/validate.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/model/world.dart';
import 'package:sustainaville/sim/rules/draft.dart';
import 'package:sustainaville/sim/rules/election.dart';
import 'package:sustainaville/sim/rules/journalist.dart';
import 'package:sustainaville/sim/rules/lean.dart';
import 'package:sustainaville/sim/rules/meeting.dart';
import 'package:sustainaville/sim/rules/places.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/sim/rng.dart';
import 'package:sustainaville/ui/career/greybox.dart';

import 'fixture.dart';

PlaceDef _place(int tier, String id, int voters, int clout, int burden) =>
    PlaceDef(
      id: id,
      tier: tier,
      name: id,
      blurb: id,
      voters: voters,
      clout: clout,
      burden: burden,
    );

/// [c] plus four tier-1 and four tier-2 places (spec 4.1's numbers).
ContentPack withPlaces(ContentPack c) => c.copyWith(
  places: [
    _place(1, 'riverside', 30, 1, 3),
    _place(1, 'hillcrest', 30, 1, 1),
    _place(1, 'market_row', 25, 3, 1),
    _place(1, 'sutton', 15, 3, 0),
    _place(2, 'hollow_moor', 20, 1, 4),
    _place(2, 'saltmouth', 20, 1, 2),
    _place(2, 'kingsford', 45, 3, 1),
    _place(2, 'moor_villages', 15, 2, 0),
  ],
);

ContentPack _shipped() => parseContent({
  for (final f in contentFileNames)
    '$f.json': File('assets/content/$f.json').readAsStringSync(),
});

List<SimCharacter> _councillors(CareerState s) => [
  for (final ch in s.characters)
    if (ch.role == 'councillor') ch,
];

/// Wins [s]'s election and promotes.
CareerState _climb(
  CareerState s,
  ContentPack c, {
  bool rivalDestroyed = false,
}) {
  s = s.copyWith(
    phase: WeekPhase.election,
    week: c.tunables.weeksFor(s.tier),
    rivalDestroyed: rivalDestroyed,
    resources: s.resources.copyWith(publicOpinion: 100),
  );
  s = reduce(s, c, const PlayerAction.holdElection());
  expect(s.phase, WeekPhase.promotion);
  return reduce(s, c, const PlayerAction.promote());
}

void main() {
  sitingTests();
  effectTests();
  final plain = loadFixturePack();
  final pack = withPlaces(plain);

  test('a career starts with four places, one per councillor', () {
    final s = generateCareer(content: pack, seed: 1);
    expect(s.places.length, 4);
    expect(s.places.keys.toSet(), {
      'riverside',
      'hillcrest',
      'market_row',
      'sutton',
    });
    expect(s.places['riverside'], const PlaceState(burden: 3));
    final ids = [for (final ch in _councillors(s)) ch.placeId];
    expect(ids, everyElement(isNotNull));
    expect(ids.toSet(), hasLength(4));
    for (final ch in s.characters) {
      if (ch.role != 'councillor') expect(ch.placeId, isNull, reason: ch.id);
    }
  });

  test('an archetype gets its home place', () {
    final home = pack.copyWith(
      archetypes: [
        for (final a in pack.archetypes)
          a.id == 'green_councillor' ? a.copyWith(places: ['riverside']) : a,
      ],
    );
    for (var seed = 0; seed < 10; seed++) {
      final s = generateCareer(content: home, seed: seed);
      final green = s.characters.firstWhere(
        (c) => c.archetypeId == 'green_councillor',
      );
      expect(green.placeId, 'riverside', reason: 'seed $seed');
    }
  });

  test('two archetypes wanting one place share out: first in order wins', () {
    final both = pack.copyWith(
      archetypes: [
        for (final a in pack.archetypes)
          a.role == 'councillor' && a.tiers.contains(1)
              ? a.copyWith(places: ['riverside'])
              : a,
      ],
    );
    final s = generateCareer(content: both, seed: 3);
    final ids = [for (final ch in _councillors(s)) ch.placeId];
    expect(ids.first, 'riverside');
    expect(ids.toSet(), hasLength(4));
  });

  test('places do not change the cast a seed gives', () {
    for (var seed = 1; seed <= 20; seed++) {
      final a = generateCareer(content: plain, seed: seed);
      final b = generateCareer(content: pack, seed: seed);
      expect(
        [for (final c in b.characters) c.copyWith(placeId: null)],
        a.characters,
        reason: 'seed $seed',
      );
      expect(b.rngState, a.rngState);
      expect(b.rivalId, a.rivalId);
    }
  });

  test('places do not change the cast a promotion gives', () {
    for (final destroyed in [false, true]) {
      for (var seed = 1; seed <= 10; seed++) {
        final a = _climb(
          generateCareer(content: plain, seed: seed),
          plain,
          rivalDestroyed: destroyed,
        );
        final b = _climb(
          generateCareer(content: pack, seed: seed),
          pack,
          rivalDestroyed: destroyed,
        );
        final reason = 'seed $seed destroyed $destroyed';
        expect(
          [for (final c in b.characters) c.copyWith(placeId: null)],
          a.characters,
          reason: reason,
        );
        expect(b.rngState, a.rngState, reason: reason);
        expect(b.rivalId, a.rivalId, reason: reason);
      }
    }
  });

  test('assignment is deterministic by seed', () {
    final a = generateCareer(content: pack, seed: 9);
    final b = generateCareer(content: pack, seed: 9);
    expect(a, b);
    final council = _councillors(a);
    expect(
      assignPlaces(council, pack, 1, SimRng(5)),
      assignPlaces(council, pack, 1, SimRng(5)),
    );
  });

  test('promotion deals new places', () {
    final c = _shipped();
    for (final destroyed in [false, true]) {
      for (var seed = 1; seed <= 5; seed++) {
        final t1 = generateCareer(content: c, seed: seed);
        final s = _climb(t1, c, rivalDestroyed: destroyed);
        final reason = 'seed $seed destroyed $destroyed';
        expect(s.tier, 2, reason: reason);
        expect(s.places.length, 4, reason: reason);
        for (final id in s.places.keys) {
          expect(c.place(id).tier, 2, reason: reason);
        }
        expect(s.places.values.map((p) => p.mood), everyElement(0));
        final seated = [
          for (final ch in s.characters)
            if (ch.role == 'councillor') ch.placeId,
        ];
        expect(seated, hasLength(4), reason: reason);
        expect(seated.toSet(), s.places.keys.toSet(), reason: reason);
        for (final ch in s.characters) {
          if (ch.role != 'councillor') {
            expect(ch.placeId, isNull, reason: '$reason ${ch.id}');
          }
        }
      }
    }
  });

  test('promotion deals new places with the fixture pack, donors null', () {
    for (var seed = 1; seed <= 10; seed++) {
      final s = _climb(generateCareer(content: pack, seed: seed), pack);
      expect(s.places.keys.toSet(), {
        'hollow_moor',
        'saltmouth',
        'kingsford',
        'moor_villages',
      });
      expect([
        for (final ch in s.characters)
          if (ch.role == 'donor') ch.placeId,
      ], everyElement(isNull));
    }
  });

  test('no places in the pack means no places in the career', () {
    for (var seed = 1; seed <= 5; seed++) {
      final s = generateCareer(content: plain, seed: seed);
      expect(s.places, isEmpty);
      expect(s.characters.map((c) => c.placeId), everyElement(isNull));
      final up = _climb(s, plain);
      expect(up.places, isEmpty);
      expect(up.characters.map((c) => c.placeId), everyElement(isNull));
    }
  });

  test('a career with no places stays without them through promotion', () {
    final s = generateCareer(content: plain, seed: 4);
    final up = _climb(s, pack);
    expect(up.places, isEmpty);
    expect(up.characters.map((c) => c.placeId), everyElement(isNull));
  });

  test('the shipped places validate and have four per tier', () {
    final c = _shipped();
    expect(validateContent(c), isEmpty);
    for (final tier in [1, 2, 3]) {
      expect(c.placesFor(tier), hasLength(4));
    }
    expect(startPlaces(c, 1)['riverside'], const PlaceState(burden: 3));
    expect(startPlaces(plain, 1), isEmpty);
  });

  test('place state and a placed councillor survive json', () {
    final s = generateCareer(content: pack, seed: 2);
    expect(CareerState.fromJson(s.toJson()), s);
  });
}

// ---------------------------------------------------------------- siting

SiteDef _site(SiteKind kind, int size, String noun) =>
    SiteDef(kind: kind, size: size, noun: noun);

ClauseDef _clause(String id, SiteDef? site) => ClauseDef(
  id: id,
  title: id,
  text: id,
  site: site,
  effects: const {Stat.nature: 1},
);

/// [withPlaces] plus three sited clauses (a size-3 pollution, a size-2
/// benefit, a size-1 eyesore) and a template that pools them with unsited
/// ones. Every tier-1 template also pools the sited clauses.
ContentPack withSites(ContentPack c) {
  final sited = [
    _clause('incinerator', _site(SiteKind.pollution, 3, 'incinerator')),
    _clause('clinic', _site(SiteKind.benefit, 2, 'clinic')),
    _clause('pylons', _site(SiteKind.eyesore, 1, 'pylons')),
    _clause('park', _site(SiteKind.benefit, 3, 'park')),
  ];
  final ids = [for (final x in sited) x.id];
  return withPlaces(c).copyWith(
    clauses: [...c.clauses, ...sited],
    bills: [
      for (final b in c.bills)
        b.tiers.contains(1)
            ? b.copyWith(clausePool: [...b.clausePool, ...ids])
            : b,
      BillTemplate(
        id: 'siting',
        title: 'Siting',
        sponsor: 'player',
        clausePool: [...ids, 'solar_grid', 'bus_lanes', 'rent_cap'],
        minClauses: 2,
        maxClauses: 4,
      ),
    ],
  );
}

CareerState _actions(
  CareerState s, {
  required List<String> clauses,
  String sponsor = 'player',
  String? site,
}) => s.copyWith(
  phase: WeekPhase.actions,
  week: 2,
  actionsLeft: 3,
  currentBill: Bill(
    id: 'b',
    templateId: 'siting',
    title: 'Siting',
    sponsor: sponsor,
    clauseIds: clauses,
    publicSupport: 50,
    sitePlaceId: site,
  ),
);

void sitingTests() {
  final sited = withSites(loadFixturePack());
  final t = sited.tunables;
  CareerState career({int seed = 1, int tier = 1}) =>
      generateCareer(content: sited, seed: seed);
  CareerState withBill(
    List<String> clauses, {
    String sponsor = 'player',
    String? site,
    int seed = 1,
  }) => _actions(
    career(seed: seed),
    clauses: clauses,
    sponsor: sponsor,
    site: site,
  );
  CareerState organise(CareerState s, String id) => s.copyWith(
    places: {...s.places, id: s.places[id]!.copyWith(organised: true)},
  );

  test('the siting tunables are the spec values', () {
    expect(t.siteLeanByClout, [5, 8, 10]);
    expect(t.siteMoodPerSize, 15);
    expect(t.siteTurnout, [0.4, 0.7, 1.0]);
    expect(t.siteElectionFactor, 0.3);
    expect(t.siteCourierOpinion, 3);
    expect(t.electionOpinionFactor, 0.6);
  });

  test('siteVotes matches the spec', () {
    final s = career();
    final burden = sited.clause('incinerator');
    double v(String id, [CareerState? from]) =>
        siteVotes(from ?? s, sited, burden, id);
    expect(v('riverside'), closeTo(-1.6, 0.05));
    expect(v('hillcrest'), closeTo(-1.6, 0.05));
    expect(v('market_row'), closeTo(-5.2, 0.05));
    expect(v('sutton'), closeTo(-3.8, 0.05));
    expect(v('riverside', organise(s, 'riverside')), closeTo(-5.85, 0.01));
    expect(
      siteVotes(s, sited, sited.clause('clinic'), 'riverside'),
      closeTo(1.1, 0.05),
    );
    // An eyesore costs the Courier too; a benefit never does.
    expect(
      siteVotes(s, sited, sited.clause('pylons'), 'market_row'),
      closeTo(-1.125 - 1.8, 0.01),
    );
    expect(
      siteVotes(s, sited, sited.clause('clinic'), 'market_row'),
      closeTo(25 * 0.3 * 0.3, 0.01),
    );
  });

  test('siteVotes clamps mood at the ends', () {
    var s = career();
    s = s.copyWith(
      places: {...s.places, 'riverside': const PlaceState(mood: -80)},
    );
    // -80 - 45 clamps at -100: only 20 points more are lost.
    expect(
      siteVotes(s, sited, sited.clause('incinerator'), 'riverside'),
      closeTo(30 * -0.2 * 0.4 * 0.3, 0.01),
    );
  });

  test('the default site is the weakest place', () {
    final s = career();
    expect(
      siteOf(
        withBill(['incinerator', 'solar_grid']),
        sited,
        withBill(['incinerator', 'solar_grid']).currentBill!,
      ),
      'riverside',
    );
    final benefit = withBill(['clinic', 'solar_grid']);
    final best = [
      for (final p in sited.placesFor(1))
        (siteVotes(s, sited, sited.clause('clinic'), p.id), p.id),
    ]..sort((a, b) => b.$1.compareTo(a.$1));
    expect(siteOf(benefit, sited, benefit.currentBill!), best.first.$2);
    // A rival bill is never sited at the rival's own place.
    var rival = withBill(['incinerator', 'solar_grid'], sponsor: 'rival');
    final rv = rival.characters.firstWhere((c) => c.id == rival.rivalId);
    rival = rival.copyWith(
      characters: [
        for (final c in rival.characters)
          if (c.placeId == 'riverside')
            c.copyWith(placeId: rv.placeId)
          else if (c.id == rival.rivalId)
            c.copyWith(placeId: 'riverside')
          else
            c,
      ],
    );
    expect(siteOf(rival, sited, rival.currentBill!), 'hillcrest');
  });

  test('a rival bill ignores a stored choice', () {
    final s = withBill(
      ['incinerator', 'solar_grid'],
      sponsor: 'rival',
      site: 'sutton',
    );
    expect(siteOf(s, sited, s.currentBill!), isNot('sutton'));
  });

  test('choosing a site is free and changeable', () {
    var s = withBill(['incinerator', 'solar_grid']);
    s = reduce(s, sited, const PlayerAction.chooseSite('sutton'));
    expect(siteOf(s, sited, s.currentBill!), 'sutton');
    s = reduce(s, sited, const PlayerAction.chooseSite('market_row'));
    expect(siteOf(s, sited, s.currentBill!), 'market_row');
    expect(s.actionsLeft, 3);
    expect(s.currentBill!.sitePlaceId, 'market_row');
    final offered = [
      for (final a in legalActions(s, sited))
        if (a is ChooseSite) a.placeId,
    ];
    expect(offered, ['riverside', 'hillcrest', 'sutton']);
  });

  test('choosing a site is illegal when there is nothing to site', () {
    void illegal(CareerState s, [String id = 'sutton']) => expect(
      () => reduce(s, sited, PlayerAction.chooseSite(id)),
      throwsA(isA<IllegalAction>()),
    );
    final ok = withBill(['incinerator', 'solar_grid']);
    expect(canChooseSite(ok, sited), isTrue);
    illegal(withBill(['incinerator', 'solar_grid'], sponsor: 'rival'));
    illegal(withBill(['solar_grid', 'bus_lanes']));
    illegal(ok.copyWith(phase: WeekPhase.vote));
    illegal(ok.copyWith(phase: WeekPhase.briefing));
    illegal(ok, 'nowhere');
    illegal(ok, 'hollow_moor');
    final bare = ok.copyWith(places: {});
    expect(canChooseSite(bare, sited), isFalse);
    illegal(bare);
    expect(legalActions(bare, sited).whereType<ChooseSite>(), isEmpty);
    // Crisis bills may be sited.
    expect(
      canChooseSite(
        withBill(['clinic', 'bus_lanes'], sponsor: 'crisis'),
        sited,
      ),
      isTrue,
    );
  });

  test('a sited clause that is cut has no effect', () {
    final s = withBill(['solar_grid', 'bus_lanes'], site: 'riverside');
    expect(sitedClause(s, sited, s.currentBill!), isNull);
    expect(siteOf(s, sited, s.currentBill!), isNull);
    final ch = _councillors(s).firstWhere((c) => c.placeId == 'riverside');
    expect(siteLean(s, sited, s.currentBill!, ch), 0);
  });

  test('no places, or no sited clause, leaves everything inert', () {
    final s = withBill(['incinerator', 'solar_grid']).copyWith(places: {});
    expect(sitedClause(s, sited, s.currentBill!), isNull);
    expect(siteOf(s, sited, s.currentBill!), isNull);
    expect(canChooseSite(s, sited), isFalse);
    expect(allowsOneSite(s, sited, ['incinerator', 'clinic']), isTrue);
    final unsited = withBill(['solar_grid']);
    expect(sitedClause(unsited, sited, unsited.currentBill!), isNull);
    for (final ch in unsited.characters) {
      expect(siteLean(unsited, sited, unsited.currentBill!, ch), 0);
    }
  });

  test('a site turns its councillor for or against the bill', () {
    for (final (clout, delta) in [(1, 15), (2, 24), (3, 30)]) {
      final pack = sited.copyWith(
        places: [
          for (final p in sited.places)
            p.id == 'riverside' ? p.copyWith(clout: clout) : p,
        ],
      );
      for (final (clause, sign) in [('incinerator', -1), ('park', 1)]) {
        var s = generateCareer(content: pack, seed: 1);
        s = _actions(s, clauses: [clause, 'solar_grid'], site: 'riverside');
        // Quiet everyone's own lean so only the site term moves.
        s = s.copyWith(
          characters: [
            for (final c in s.characters)
              c.copyWith(agenda: {}, trust: 0, fear: 'money'),
          ],
        );
        final off = s.copyWith(
          currentBill: s.currentBill!.copyWith(clauseIds: ['solar_grid']),
        );
        final reason = 'clout $clout $clause';
        for (final ch in _councillors(s)) {
          final moved = ch.placeId == 'riverside' ? sign * delta : 0;
          expect(
            computeLean(s, pack, ch.id) - computeLean(off, pack, ch.id),
            moved,
            reason: '$reason ${ch.id}',
          );
          expect(
            siteLean(s, pack, s.currentBill!, ch),
            moved,
            reason: '$reason ${ch.id}',
          );
        }
        // The estimate sees it too: it is public.
        final holder = _councillors(s)
            .firstWhere((c) => c.placeId == 'riverside');
        expect(
          estimatedStep(s, pack, holder.id),
          stepOf(sign * delta, pack.tunables),
          reason: reason,
        );
      }
    }
  });

  test('an organised place counts as clout 3', () {
    final s = organise(
      withBill(['incinerator', 'solar_grid'], site: 'riverside'),
      'riverside',
    );
    expect(effectiveClout(s, sited, 'riverside'), 3);
    expect(effectiveClout(s, sited, 'hillcrest'), 1);
    expect(effectiveClout(s, sited, 'market_row'), 3);
    final ch = _councillors(s).firstWhere((c) => c.placeId == 'riverside');
    expect(siteLean(s, sited, s.currentBill!, ch), -30);
  });

  test('a bill holds at most one sited clause', () {
    var drawn = 0;
    for (var seed = 1; seed <= 200; seed++) {
      var s = generateCareer(content: sited, seed: seed);
      s = s.copyWith(week: 2);
      s = reduce(s, sited, const PlayerAction.startWeek());
      final n = s.currentBill!.clauseIds
          .where((id) => sited.clause(id).site != null)
          .length;
      expect(n, lessThanOrEqualTo(1), reason: 'seed $seed');
      expect(
        s.currentBill!.clauseIds.toSet(),
        hasLength(s.currentBill!.clauseIds.length),
      );
      drawn += n;
    }
    expect(drawn, greaterThan(20), reason: 'the test must draw sited clauses');
  });

  test('week 1 of the career never draws a sited clause', () {
    for (var seed = 1; seed <= 100; seed++) {
      var s = generateCareer(content: sited, seed: seed);
      s = reduce(s, sited, const PlayerAction.startWeek());
      expect(
        s.currentBill!.clauseIds.where((id) => sited.clause(id).site != null),
        isEmpty,
        reason: 'seed $seed',
      );
    }
  });

  test('drafting and amending keep to one sited clause', () {
    var s = withBill(['incinerator', 'solar_grid']);
    expect(allowsOneSite(s, sited, ['incinerator', 'solar_grid']), isTrue);
    expect(allowsOneSite(s, sited, ['incinerator', 'clinic']), isFalse);
    expect(allowsOneSite(s, sited, ['solar_grid']), isTrue);
    final tier2 = s.copyWith(tier: 2);
    expect(allowsOneSite(tier2, sited, ['clinic', 'pylons']), isFalse);
    // The pool has all three sited clauses, but a draft may take one.
    expect(validDraft(s, sited, ['clinic', 'pylons']), isFalse);
    expect(validDraft(s, sited, ['clinic', 'solar_grid']), isTrue);
    // With no places the same drafts are fine.
    final bare = s.copyWith(places: {});
    expect(validDraft(bare, sited, ['clinic', 'pylons']), isTrue);
    expect(allowsOneSite(bare, sited, ['clinic', 'pylons']), isTrue);

    // A meeting never offers a second sited clause, nor cutting-and-adding
    // around the rule.
    s = s.copyWith(
      phase: WeekPhase.meeting,
      meeting: MeetingState(
        characterId: _councillors(s).first.id,
        ordinal: 0,
        patience: 3,
      ),
    );
    final adds = [
      for (final m in legalMoves(s, sited))
        if (m is MoveAddClause) m.clauseId,
    ];
    expect(adds, isNot(contains('clinic')));
    expect(adds, isNot(contains('pylons')));
    expect(adds, contains('bus_lanes'));
    // Cut the sited clause and any sited clause may come in.
    final cut = s.copyWith(
      currentBill: s.currentBill!.copyWith(clauseIds: ['solar_grid']),
    );
    final adds2 = [
      for (final m in legalMoves(cut, sited))
        if (m is MoveAddClause) m.clauseId,
    ];
    expect(adds2, containsAll(['incinerator', 'clinic', 'pylons']));
    // With no places, nothing is withheld.
    final noPlaces = s.copyWith(places: {});
    expect([
      for (final m in legalMoves(noPlaces, sited))
        if (m is MoveAddClause) m.clauseId,
    ], containsAll(['clinic', 'pylons']));
  });

  test('a bill with no sited clauses in its pool draws as before', () {
    final plain = loadFixturePack();
    final pack = withPlaces(plain);
    for (var seed = 1; seed <= 20; seed++) {
      for (final week in [1, 2, 3]) {
        CareerState draw(ContentPack c) {
          final s = generateCareer(content: c, seed: seed).copyWith(week: week);
          return reduce(s, c, const PlayerAction.startWeek());
        }

        final a = draw(plain);
        final b = draw(pack);
        expect(
          b.currentBill!.clauseIds,
          a.currentBill!.clauseIds,
          reason: 'seed $seed week $week',
        );
        expect(b.rngState, a.rngState, reason: 'seed $seed week $week');
      }
    }
  });

  test('the validator wants enough unsited clauses in every pool', () {
    expect(validateContent(sited), isEmpty);
    final thin = sited.copyWith(
      bills: [
        for (final b in sited.bills)
          b.id == 'siting'
              ? b.copyWith(
                  clausePool: ['incinerator', 'clinic', 'pylons', 'solar_grid'],
                )
              : b,
      ],
    );
    expect(
      validateContent(thin),
      contains(contains('Bill "siting" has 1 unsited')),
    );
  });
}

// --------------------------------------------------------------- effects

void effectTests() {
  final sited = withSites(loadFixturePack());
  final t = sited.tunables;

  CareerState career({int seed = 1}) =>
      generateCareer(content: sited, seed: seed);

  /// A career on the vote phase holding a bill with [clause] at [place].
  CareerState billAt(
    String clause,
    String place, {
    String sponsor = 'player',
    CareerState? from,
  }) => _actions(
    from ?? career(),
    clauses: [clause, 'solar_grid'],
    sponsor: sponsor,
    site: place,
  ).copyWith(phase: WeekPhase.vote);

  /// Applies the site of [s]'s bill as if it had just passed.
  CareerState site(CareerState s, {bool yes = true}) =>
      applySite(s, sited, s.currentBill!, playerYes: yes);

  /// Votes on [s]'s bill with every voter pushed to pass it (or not).
  CareerState vote(CareerState s, {required bool yes, required bool passes}) {
    final shift = passes ? 100 : -100;
    s = s.copyWith(
      currentBill: s.currentBill!.copyWith(
        leanShift: {
          for (final ch in s.characters)
            if (ch.role == 'councillor' || ch.id == s.rivalId) ch.id: shift,
        },
      ),
    );
    return reduce(s, sited, PlayerAction.castVote(yes));
  }

  CareerState withPlace(CareerState s, String id, PlaceState p) =>
      s.copyWith(places: {...s.places, id: p});

  CareerState organise(CareerState s, String id) =>
      withPlace(s, id, s.places[id]!.copyWith(organised: true));

  test('the effect tunables are the spec values', () {
    expect(t.siteHarmFactor, 0.5);
    expect(t.siteEvidenceBurden, 2);
    expect(t.organiseChance, 0.15);
    expect(t.organiseMood, -30);
    expect(t.organiseOpinion, 3);
  });

  test('pollution lands on the place', () {
    final s = billAt('incinerator', 'riverside');
    final out = site(s);
    expect(
      out.places['riverside'],
      const PlaceState(burden: 5, mood: -45, burdened: true),
    );
    expect(out.world.airWater, closeTo(s.world.airWater - 4.5, 1e-9));
    expect(out.resources.publicOpinion, s.resources.publicOpinion);
    for (final id in ['hillcrest', 'market_row', 'sutton']) {
      expect(out.places[id], s.places[id], reason: id);
    }
  });

  test('a clean place takes no extra harm', () {
    final s = billAt('incinerator', 'sutton');
    final out = site(s);
    expect(out.world.airWater, s.world.airWater);
    expect(out.resources.publicOpinion, s.resources.publicOpinion - 3);
    expect(out.places['sutton']!.burden, 3);
    expect(out.places['sutton']!.mood, -45);
  });

  test('an eyesore is resented but does no harm', () {
    final s = billAt('pylons', 'market_row');
    final out = site(s);
    // Size 1: -15, so use a bigger one through the clause table.
    expect(out.places['market_row']!.mood, -15);
    expect(out.places['market_row']!.burden, 1);
    expect(out.places['market_row']!.burdened, isTrue);
    expect(out.world.airWater, s.world.airWater);
    expect(out.resources.publicOpinion, s.resources.publicOpinion - 3);
  });

  test('an eyesore of size 3 is -45', () {
    final big = sited.copyWith(
      clauses: [
        for (final c in sited.clauses)
          c.id == 'pylons'
              ? c.copyWith(
                  site: const SiteDef(
                    kind: SiteKind.eyesore,
                    size: 3,
                    noun: 'pylons',
                  ),
                )
              : c,
      ],
    );
    final s = billAt(
      'pylons',
      'market_row',
      from: generateCareer(content: big, seed: 1),
    );
    final out = applySite(s, big, s.currentBill!, playerYes: true);
    expect(out.places['market_row']!.mood, -45);
    expect(out.places['market_row']!.burden, 1);
    expect(out.world.airWater, s.world.airWater);
    expect(out.resources.publicOpinion, s.resources.publicOpinion - 3);
  });

  test('a benefit is welcomed', () {
    final s = billAt('park', 'riverside');
    final out = site(s);
    expect(out.places['riverside']!.mood, 45);
    expect(out.places['riverside']!.burden, 3);
    expect(out.places['riverside']!.burdened, isFalse);
    expect(out.world, s.world);
    final clinic = site(billAt('clinic', 'hillcrest'));
    expect(clinic.places['hillcrest']!.mood, 30);
    expect(clinic.resources.publicOpinion, s.resources.publicOpinion);
  });

  test('blame', () {
    // Own bill, voting no: blamed.
    var out = site(billAt('incinerator', 'riverside'), yes: false);
    expect(out.places['riverside']!.mood, -45);
    // A crisis bill: blamed.
    out = site(billAt('incinerator', 'riverside', sponsor: 'crisis'));
    expect(out.places['riverside']!.mood, -45);
    // A rival's bill voted for: blamed.
    out = site(billAt('incinerator', 'riverside', sponsor: 'rival'));
    expect(out.places['riverside']!.mood, -45);
    // A rival's bill voted against: world and burden change, nothing else.
    final s = billAt('incinerator', 'sutton', sponsor: 'rival');
    // The rival's bill is never sited at the rival's own place.
    final placeId = siteOf(s, sited, s.currentBill!)!;
    out = site(s, yes: false);
    final before = s.places[placeId]!;
    final after = out.places[placeId]!;
    expect(after.mood, 0);
    expect(after.burden, (before.burden + 3).clamp(0, 5));
    expect(
      out.world.airWater,
      closeTo(s.world.airWater - 3 * before.burden * 0.5, 1e-9),
    );
    expect(out.resources.publicOpinion, s.resources.publicOpinion);
    expect(out.evidence, isEmpty);
    expect(
      out.log.where((e) => e.kind == LogKind.sited).single.data['blamed'],
      false,
    );
  });

  test('a failed bill does nothing', () {
    final s = billAt('incinerator', 'riverside');
    final out = vote(s, yes: true, passes: false);
    expect(out.passedBills, isEmpty);
    expect(out.places, s.places);
    expect(out.log.where((e) => e.kind == LogKind.sited), isEmpty);
  });

  test('a cut clause does nothing', () {
    final s = billAt('incinerator', 'riverside');
    final cut = s.copyWith(
      currentBill: s.currentBill!.copyWith(clauseIds: ['solar_grid']),
    );
    final out = vote(cut, yes: true, passes: true);
    expect(out.passedBills, hasLength(1));
    expect(out.places, s.places);
    expect(out.log.where((e) => e.kind == LogKind.sited), isEmpty);
    expect(
      out.passedBills.single.sitePlaceId,
      'riverside',
    ); // the stored choice
  });

  test('a pass stores the site and logs it', () {
    final s = billAt('incinerator', 'riverside');
    final out = vote(s, yes: true, passes: true);
    expect(out.phase, WeekPhase.recap);
    expect(out.passedBills.single.sitePlaceId, 'riverside');
    expect(out.currentBill!.sitePlaceId, 'riverside');
    final e = out.log.singleWhere((e) => e.kind == LogKind.sited);
    expect(e.data, {
      'clauseId': 'incinerator',
      'placeId': 'riverside',
      'kind': 'pollution',
      'size': 3,
      'blamed': true,
      'airDelta': -4.5,
    });
    expect(e.billId, 'b');
    expect(out.places['riverside']!.mood, -45);
  });

  test('the log records the air change after the clamp', () {
    var s = billAt('incinerator', 'riverside');
    s = s.copyWith(world: s.world.apply({Stat.airWater: 2 - s.world.airWater}));
    expect(s.world.airWater, 2);
    final out = site(s);
    expect(out.world.airWater, 0);
    final e = out.log.singleWhere((e) => e.kind == LogKind.sited);
    expect(e.data['airDelta'], -2.0);
  });

  test('two sitings on one place log what each did', () {
    var s = billAt('incinerator', 'riverside');
    s = site(s);
    s = s.copyWith(
      currentBill: s.currentBill!.copyWith(id: 'b2'),
      log: s.log,
    );
    s = site(s);
    final deltas = [
      for (final e in s.log.where((e) => e.kind == LogKind.sited))
        e.data['airDelta'],
    ];
    // Burden 3 then 5 (it stops there): 3 x 3 x 0.5, then 3 x 5 x 0.5.
    expect(deltas, [-4.5, -7.5]);
  });

  test('benefits and eyesores log no air change', () {
    final s = site(billAt('clinic', 'riverside'));
    expect(
      s.log
          .singleWhere((e) => e.kind == LogKind.sited)
          .data
          .containsKey('airDelta'),
      isFalse,
    );
  });

  test('evidence and organising conditions are shared with the picker', () {
    final t = sited.tunables;
    expect(
      siteLeavesEvidence(
        t,
        SiteKind.pollution,
        blamed: true,
        clout: 1,
        burden: t.siteEvidenceBurden,
      ),
      isTrue,
    );
    expect(
      siteLeavesEvidence(
        t,
        SiteKind.pollution,
        blamed: false,
        clout: 1,
        burden: 5,
      ),
      isFalse,
    );
    expect(
      siteLeavesEvidence(
        t,
        SiteKind.eyesore,
        blamed: true,
        clout: 1,
        burden: 5,
      ),
      isFalse,
    );
    expect(
      siteLeavesEvidence(
        t,
        SiteKind.pollution,
        blamed: true,
        clout: 2,
        burden: 5,
      ),
      isFalse,
    );
    expect(
      canOrganise(
        t,
        PlaceState(
          burden: 0,
          mood: t.organiseMood,
          burdened: true,
        ),
      ),
      isTrue,
    );
    expect(
      canOrganise(
        t,
        PlaceState(
          burden: 0,
          mood: t.organiseMood + 1,
          burdened: true,
        ),
      ),
      isFalse,
    );
    expect(
      canOrganise(
        t,
        PlaceState(
          burden: 0,
          mood: -100,
          burdened: true,
          organised: true,
        ),
      ),
      isFalse,
    );
  });

  test('an unchosen site is resolved before anything changes', () {
    // Nothing chosen: the weakest place at the time of passing, kept.
    var s = billAt('incinerator', 'riverside').copyWith();
    s = s.copyWith(currentBill: s.currentBill!.copyWith(sitePlaceId: null));
    final expected = siteOf(s, sited, s.currentBill!)!;
    final out = vote(s, yes: true, passes: true);
    expect(out.passedBills.single.sitePlaceId, expected);
    expect(out.currentBill!.sitePlaceId, expected);
    expect(out.places[expected]!.mood, -45);
  });

  test('the Courier loss is logged on the site entry', () {
    final s = billAt('incinerator', 'sutton');
    final out = vote(s, yes: true, passes: true);
    final e = out.log.singleWhere((e) => e.kind == LogKind.sited);
    expect(e.data['opinionDelta'], -3);
    final bill = out.log.singleWhere((e) => e.kind == LogKind.billPassed);
    expect(bill.data['opinionDelta'], t.billPassedOpinion);
    expect(
      out.resources.publicOpinion,
      s.resources.publicOpinion + t.billPassedOpinion - 3,
    );
  });

  test('mood and burden stay in range', () {
    var s = billAt('incinerator', 'riverside');
    for (var i = 0; i < 3; i++) {
      s = site(s);
    }
    expect(s.places['riverside']!.mood, -100);
    expect(s.places['riverside']!.burden, 5);
    var good = billAt('park', 'riverside');
    for (var i = 0; i < 3; i++) {
      good = site(good);
    }
    expect(good.places['riverside']!.mood, 100);
  });

  test('dumping on the weak leaves evidence', () {
    final out = site(billAt('incinerator', 'riverside'));
    expect(out.evidence, hasLength(1));
    final ev = out.evidence.single;
    expect(ev.kind, 'sited');
    expect(ev.severity, 1);
    expect(ev.characterId, isNull);
    expect(ev.published, isFalse);
    final entry = out.log.singleWhere((e) => e.kind == LogKind.sited);
    expect(scandalDealEntry(out, ev), entry);
    expect(site(billAt('incinerator', 'hillcrest')).evidence, isEmpty);
    expect(site(billAt('incinerator', 'market_row')).evidence, isEmpty);
    expect(site(billAt('incinerator', 'sutton')).evidence, isEmpty);
    expect(site(billAt('pylons', 'riverside')).evidence, isEmpty);
    // Not to blame: no evidence.
    expect(
      site(
        billAt('incinerator', 'riverside', sponsor: 'rival'),
        yes: false,
      ).evidence,
      isEmpty,
    );
    // An organised place is no longer a clout 1 place.
    final s = organise(billAt('incinerator', 'riverside'), 'riverside');
    expect(site(s).evidence, isEmpty);
  });

  test('evidence reads the burden before the size is added', () {
    final s = withPlace(
      billAt('incinerator', 'hillcrest'),
      'hillcrest',
      const PlaceState(burden: 2),
    );
    expect(site(s).evidence, hasLength(1));
    final low = withPlace(
      billAt('incinerator', 'hillcrest'),
      'hillcrest',
      const PlaceState(burden: 1),
    );
    // Burden 1 + size 3 would be 4 afterwards, yet it is not evidence.
    expect(site(low).evidence, isEmpty);
  });

  test('a sited story reads right', () {
    final s = site(billAt('incinerator', 'riverside'));
    final pack = sited.copyWith(
      lines: sited.lines.copyWith(
        lines: {
          ...sited.lines.lines,
          'scandal_headline_sited': ['{name} / {clause} / {place}'],
        },
      ),
    );
    final story = journalistRoll(
      s.copyWith(
        rngState: s.rngState,
        resources: s.resources.copyWith(heat: 100),
      ),
      pack.copyWith(
        tunables: pack.tunables.copyWith(journalistBase: 1, journalistMax: 1),
      ),
    );
    final e = story.log.lastWhere((x) => x.kind == LogKind.scandalPublished);
    final player = s.characters.firstWhere((x) => x.id == s.playerId);
    expect(
      scandalHeadline(story, pack, e),
      '${player.name.toUpperCase()} / INCINERATOR / RIVERSIDE',
    );
    // The thing built, never the clause's title.
    final retitled = pack.copyWith(
      clauses: [
        for (final x in pack.clauses)
          x.id == 'incinerator'
              ? x.copyWith(
                  title: 'Drain the ash lagoons',
                  site: x.site!.copyWith(noun: 'ash dump'),
                )
              : x,
      ],
    );
    expect(
      scandalHeadline(story, retitled, e),
      '${player.name.toUpperCase()} / ASH DUMP / RIVERSIDE',
    );
    expect(
      scandalText(e, story, sited),
      'The Courier ran a story on what was built at riverside.',
    );
    // Shipped lines mention no money.
    final shipped = _shipped().lines.lines['scandal_headline_sited']!;
    expect(shipped, hasLength(3));
    for (final line in shipped) {
      expect(line, isNot(contains('{amount}')));
      expect(line.toLowerCase(), isNot(contains('cash')));
      expect(line.toLowerCase(), isNot(contains('paid')));
      // A rival's bill the player only voted for makes the story too.
      expect(line, isNot(matches(RegExp(r'CHOSE|\{name\} PUT'))));
      // The noun is a thing: it needs its article.
      if (line.contains('{clause}')) expect(line, contains('THE {clause}'));
      // Place names are singular and plural.
      expect(line, isNot(contains('{place} ASKS')));
    }
  });

  group('organising', () {
    final always = sited.copyWith(
      tunables: sited.tunables.copyWith(organiseChance: 1),
    );

    CareerState angry({int mood = -45}) => withPlace(
      career(),
      'riverside',
      PlaceState(burden: 3, mood: mood, burdened: true),
    );

    test('a place organises', () {
      final s = angry();
      final out = organiseRoll(s, always);
      expect(out.places['riverside']!.organised, isTrue);
      expect(effectiveClout(out, always, 'riverside'), 3);
      expect(out.resources.publicOpinion, s.resources.publicOpinion - 3);
      expect(
        out.log.where((e) => e.kind == LogKind.placeOrganised).single.data,
        {'placeId': 'riverside'},
      );
      // Once only.
      final again = organiseRoll(out, always);
      expect(again.resources.publicOpinion, out.resources.publicOpinion);
      expect(
        again.log.where((e) => e.kind == LogKind.placeOrganised),
        hasLength(1),
      );
      expect(again.rngState, out.rngState);
    });

    test('it takes enough anger and a burden this term', () {
      for (final s in [
        angry(mood: -29),
        withPlace(
          career(),
          'riverside',
          const PlaceState(burden: 3, mood: -45),
        ),
      ]) {
        final out = organiseRoll(s, always);
        expect(out.places, s.places);
        expect(out.rngState, s.rngState);
        expect(out.log, s.log);
      }
      expect(
        organiseRoll(angry(mood: -30), always).places['riverside']!.organised,
        isTrue,
      );
    });

    test('somewhere that was clean before can organise', () {
      final s = withPlace(
        career(),
        'sutton',
        const PlaceState(mood: -30, burdened: true),
      );
      expect(organiseRoll(s, always).places['sutton']!.organised, isTrue);
    });

    test('it follows the chance, and only draws for eligible places', () {
      final none = organiseRoll(career(), sited);
      expect(none.rngState, career().rngState);
      final never = sited.copyWith(
        tunables: sited.tunables.copyWith(organiseChance: 0),
      );
      final s = angry();
      final out = organiseRoll(s, never);
      expect(out.places, s.places);
      expect(out.rngState, isNot(s.rngState));
    });

    test('it happens as the week closes, also before an election', () {
      for (final last in [false, true]) {
        var s = angry().copyWith(
          phase: WeekPhase.recap,
          week: last ? always.tunables.weeksFor(1) : 2,
        );
        s = reduce(s, always, const PlayerAction.nextWeek());
        expect(s.places['riverside']!.organised, isTrue, reason: '$last');
        final week = last ? always.tunables.weeksFor(1) : 2;
        expect(
          closingWeekEntries(
            s,
            week,
          ).where((e) => e.kind == LogKind.placeOrganised),
          hasLength(1),
        );
      }
    });
  });

  test('the election counts places', () {
    final s = withPlace(
      career(),
      'riverside',
      const PlaceState(burden: 3, mood: -45),
    );
    expect(placesTerm(s, sited), closeTo(-1.62, 1e-9));
    expect(placesTerm(organise(s, 'riverside'), sited), closeTo(-4.05, 1e-9));
    final r = electionResult(s, sited);
    expect(r.breakdown['places'], closeTo(-1.62, 1e-9));
    expect(
      r.breakdown.values.fold<double>(0, (a, b) => a + b),
      closeTo(r.share, 1e-9),
    );
    expect(placesTerm(career(), sited), 0);
    final plain = generateCareer(content: loadFixturePack(), seed: 1);
    expect(placesTerm(plain, loadFixturePack()), 0);
    expect(electionResult(plain, loadFixturePack()).breakdown['places'], 0);
  });

  test('the log reads plainly', () {
    final s = vote(billAt('incinerator', 'riverside'), yes: true, passes: true);
    final sitedEntry = s.log.firstWhere((e) => e.kind == LogKind.sited);
    expect(logText(sitedEntry, s, sited), 'Incinerator: built at riverside.');
    expect(
      logText(
        const LogEntry(
          kind: LogKind.placeOrganised,
          week: 1,
          data: {'placeId': 'riverside'},
        ),
        s,
        sited,
      ),
      'riverside has organised against you.',
    );
  });

  test('whoLivesWithIt', () {
    LogEntry entry(String kind, int size, int week, {int tier = 1}) => LogEntry(
      kind: LogKind.sited,
      week: week,
      tier: tier,
      billId: 'b$week',
      data: {
        'clauseId': 'x',
        'placeId': 'riverside',
        'kind': kind,
        'size': size,
        'blamed': week.isEven,
      },
    );
    final log = [
      entry('eyesore', 3, 1),
      entry('benefit', 3, 2),
      entry('pollution', 1, 3),
      entry('pollution', 2, 4),
      entry('pollution', 2, 5),
      entry('eyesore', 1, 6),
    ];
    final s = career().copyWith(log: log);
    final out = whoLivesWithIt(s);
    expect(out, [log[4], log[3], log[2]]);
    final more = whoLivesWithIt(
      s.copyWith(log: [...log.sublist(0, 2), entry('eyesore', 3, 1, tier: 2)]),
    );
    expect(more.map((e) => e.data['kind']), ['eyesore', 'eyesore']);
    expect(more.first.tier, 2);
    expect(more.first.data['size'], 3);
    expect(whoLivesWithIt(career()), isEmpty);
    expect(whoLivesWithIt(s.copyWith(log: [log[1]])), isEmpty);
  });

  test('whoLivesWithIt can keep to what the player answers for', () {
    LogEntry entry(int week, {required bool blamed}) => LogEntry(
      kind: LogKind.sited,
      week: week,
      data: {'kind': 'pollution', 'size': 1, 'blamed': blamed},
    );
    final log = [
      entry(1, blamed: true),
      for (var w = 2; w < 6; w++) entry(w, blamed: false),
    ];
    final s = career().copyWith(log: log);
    expect(whoLivesWithIt(s, blamedOnly: true), [log.first]);
    expect(whoLivesWithIt(s), hasLength(3));
  });

  test('whoLivesWithIt survives promotion', () {
    var s = vote(billAt('incinerator', 'riverside'), yes: true, passes: true);
    s = _climb(s, sited);
    expect(s.tier, 2);
    final out = whoLivesWithIt(s);
    expect(out, hasLength(1));
    expect(out.single.data['placeId'], 'riverside');
  });

  test('with no places the sim is untouched', () {
    final plain = loadFixturePack();
    var s = generateCareer(content: plain, seed: 3);
    s = reduce(s, plain, const PlayerAction.startWeek());
    final before = s.rngState;
    s = reduce(s, plain, const PlayerAction.toVote());
    s = reduce(s, plain, const PlayerAction.castVote(true));
    expect(s.log.where((e) => e.kind == LogKind.sited), isEmpty);
    expect(s.places, isEmpty);
    final rolled = organiseRoll(s, plain);
    expect(rolled, s);
    expect(before, isNotNull);
  });
}
