import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/content/tunables.dart';
import 'package:sustainaville/sim/content/validate.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/places.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/sim/rng.dart';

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
