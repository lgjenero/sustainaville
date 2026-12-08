import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/events.dart';

import 'fixture.dart';
import 'lean_helpers.dart';

void main() {
  final pack = loadFixturePack();
  CareerState base() => neutralState(pack);

  test('bad air raises heatwave weight', () {
    // smog_week has baseWeight 1 and doubles when emissions > 60.
    final lo = base().copyWith(
      world: base().world.apply({}).copyWith(emissions: 30),
    );
    final hi = lo.copyWith(world: lo.world.copyWith(emissions: 80));
    int count(CareerState s) {
      var n = 0;
      for (var i = 0; i < 1000; i++) {
        if (drawWeekEvent(
              s.copyWith(rngState: i * 7919 + 1),
              pack,
            ).currentEventId ==
            'smog_week') {
          n++;
        }
      }
      return n;
    }

    expect(count(hi), greaterThan(count(lo) + 100));
  });

  test("events don't repeat", () {
    var s = base();
    final seen = <String>{};
    for (var i = 0; i < pack.eventsFor(1).length; i++) {
      s = drawWeekEvent(s, pack);
      expect(seen.add(s.currentEventId!), isTrue);
    }
    expect(s.seenEventIds.toSet(), seen);
    final before = s;
    final after = drawWeekEvent(s, pack);
    expect(after.currentEventId, isNull);
    expect(after.crisisTag, isNull);
    expect(
      after.copyWith(
        currentEventId: before.currentEventId,
        crisisTag: before.crisisTag,
      ),
      before,
    );
  });

  test('event applies effects and logs crisis', () {
    final s = base().copyWith(
      seenEventIds: [
        for (final e in pack.events)
          if (e.id != 'flood') e.id,
      ],
    );
    final n = drawWeekEvent(s, pack);
    expect(n.currentEventId, 'flood');
    expect(n.crisisTag, 'flood');
    expect(n.world.nature, s.world.nature - 3);
    expect(n.resources.publicOpinion, s.resources.publicOpinion - 2);
    expect(n.log.last.kind, LogKind.crisis);
  });

  test('crisis event spawns the crisis bill in a crisis slot', () {
    final s = base().copyWith(
      week: 3,
      billSchedule: const ['player', 'rival', 'crisisOrPlayer', 'player'],
      currentEventId: 'flood',
      crisisTag: 'flood',
    );
    expect(resolveWeekBillTemplate(s, pack).templateId, 'flood_response');
    final calm = s.copyWith(currentEventId: 'smog_week', crisisTag: null);
    expect(
      pack.bill(resolveWeekBillTemplate(calm, pack).templateId).sponsor,
      'player',
    );
  });

  test('bill template avoids used ones unless exhausted', () {
    Bill used(String t) => Bill(
      id: t,
      templateId: t,
      title: t,
      sponsor: 'player',
      clauseIds: const [],
      publicSupport: 50,
    );
    final s = base().copyWith(
      week: 1,
      billSchedule: const ['player', 'rival', 'player', 'player'],
      passedBills: [used('clean_energy')],
    );
    for (var i = 0; i < 20; i++) {
      expect(
        resolveWeekBillTemplate(s.copyWith(rngState: i), pack).templateId,
        'transit',
      );
    }
    final all = s.copyWith(failedBills: [used('transit')]);
    final r = resolveWeekBillTemplate(all, pack);
    expect(['clean_energy', 'transit'], contains(r.templateId));
  });
}
