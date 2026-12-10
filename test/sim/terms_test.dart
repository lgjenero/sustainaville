import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/bots.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/content/tunables.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/world.dart';
import 'package:sustainaville/sim/rng.dart';
import 'package:sustainaville/sim/rules/places.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import 'fixture.dart';
import 'places_test.dart' show withPlaces;

ClauseDef _plain(String id) =>
    ClauseDef(id: id, title: id, text: id, effects: const {Stat.nature: 1});

/// [withPlaces] plus two tier-1 player templates that pool one sited clause
/// among five plain ones and draw a single clause, so sampling mostly misses
/// the sited one.
ContentPack _shaped(ContentPack c) {
  final plain = [for (var i = 0; i < 5; i++) _plain('plain$i')];
  final sited = [
    _plain('dump').copyWith(
      site: const SiteDef(kind: SiteKind.pollution, size: 2, noun: 'dump'),
    ),
    _plain('hall').copyWith(
      site: const SiteDef(kind: SiteKind.benefit, size: 2, noun: 'hall'),
    ),
  ];
  BillTemplate template(String id, ClauseDef s) => BillTemplate(
    id: id,
    title: id,
    sponsor: 'player',
    clausePool: [for (final p in plain) p.id, s.id],
    minClauses: 1,
    maxClauses: 1,
  );
  return withPlaces(c).copyWith(
    clauses: [...c.clauses, ...plain, ...sited],
    bills: [
      ...c.bills,
      template('site_a', sited[0]),
      template('site_b', sited[1]),
    ],
  );
}

CareerState _week4(ContentPack c, int seed) {
  var s = generateCareer(content: c, seed: seed);
  s = s.copyWith(week: 4, phase: WeekPhase.briefing);
  return reduce(s, c, const PlayerAction.startWeek());
}

void main() {
  final plain = loadFixturePack();
  final shaped = _shaped(plain);

  test('billScheduleFor puts the sited bill in week 4', () {
    expect(billScheduleFor(5), [
      'player',
      'rival',
      'crisisOrPlayer',
      'sited',
      'rival',
    ]);
    expect(billScheduleFor(6)[3], 'sited');
    expect(billScheduleFor(7)[3], 'sited');
    expect(billScheduleFor(7), [
      'player',
      'rival',
      'crisisOrPlayer',
      'sited',
      'rival',
      'player',
      'player',
    ]);
  });

  test('terms run 5, 6 and 7 weeks and termWeeks reads the schedule', () {
    final t = shaped.tunables;
    expect([t.weeksFor(1), t.weeksFor(2), t.weeksFor(3)], [5, 6, 7]);
    final s = generateCareer(content: shaped, seed: 1);
    expect(termWeeks(s), 5);
    expect(termWeeks(s.copyWith(billSchedule: const ['player'])), 1);
  });

  test('week 4 always has a sited clause', () {
    for (var seed = 1; seed <= 50; seed++) {
      final s = _week4(shaped, seed);
      final bill = s.currentBill!;
      expect(bill.sponsor, 'player', reason: '$seed');
      expect(bill.templateId, anyOf('site_a', 'site_b'), reason: '$seed');
      expect(sitedClause(s, shaped, bill), isNotNull, reason: '$seed');
      expect(bill.clauseIds, hasLength(1), reason: '$seed');
    }
  });

  test('week 4 takes a template not yet passed or failed first', () {
    for (var seed = 1; seed <= 20; seed++) {
      var s = generateCareer(content: shaped, seed: seed);
      final used = Bill(
        id: 'old',
        templateId: 'site_a',
        title: 'old',
        sponsor: 'player',
        clauseIds: const ['plain0'],
        publicSupport: 50,
      );
      s = s.copyWith(week: 4, phase: WeekPhase.briefing, passedBills: [used]);
      s = reduce(s, shaped, const PlayerAction.startWeek());
      expect(s.currentBill!.templateId, 'site_b', reason: '$seed');
    }
  });

  test('week 4 is any player bill when no template has a sited clause', () {
    final none = withPlaces(plain);
    for (var seed = 1; seed <= 20; seed++) {
      final s = _week4(none, seed);
      expect(s.currentBill!.sponsor, 'player', reason: '$seed');
    }
  });

  test('week 4 is any player bill when the career has no places', () {
    final off = shaped.copyWith(places: const []);
    var picked = <String>{};
    for (var seed = 1; seed <= 50; seed++) {
      final s = _week4(off, seed);
      expect(s.places, isEmpty);
      expect(s.currentBill!.sponsor, 'player', reason: '$seed');
      picked.add(s.currentBill!.templateId);
    }
    // Not steered to the sited templates.
    expect(picked.difference({'site_a', 'site_b'}), isNotEmpty);
  });

  test('week 1 of a career still has no sited clause', () {
    for (var seed = 1; seed <= 20; seed++) {
      var s = generateCareer(content: shaped, seed: seed);
      s = reduce(s, shaped, const PlayerAction.startWeek());
      expect(sitedClause(s, shaped, s.currentBill!), isNull, reason: '$seed');
    }
  });

  group('an M4 save', () {
    final assets = parseContent({
      for (final f in contentFileNames)
        '$f.json': File('assets/content/$f.json').readAsStringSync(),
    });
    final save = CareerState.fromJson(
      jsonDecode(File('test/fixtures/m4_save.json').readAsStringSync())
          as Map<String, dynamic>,
    );

    test('loads without places and keeps its four weeks', () {
      expect(save.places, isEmpty);
      expect(save.billSchedule, hasLength(4));
      expect(termWeeks(save), 4);
      expect(save.tier, 1);
      expect(save.week, 3);
    });

    test(
      'finishes: election after its saved 4 weeks, then on to an ending',
      () {
        var s = save;
        final bot = CleanBot();
        final rng = SimRng(5);
        var electionWeek = -1;
        var steps = 0;
        while (s.phase != WeekPhase.ended) {
          if (s.phase == WeekPhase.election && electionWeek < 0) {
            electionWeek = s.week;
          }
          s = reduce(s, assets, bot.choose(s, assets, rng));
          expect(++steps, lessThan(5000));
        }
        expect(electionWeek, 4);
        expect(s.places, isEmpty);
      },
    );
  });
}
