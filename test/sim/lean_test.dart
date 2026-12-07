import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/lean.dart';

import 'fixture.dart';
import 'lean_helpers.dart';

void main() {
  final base = loadFixturePack();
  final pack = packWith(base);
  final t = pack.tunables;

  test('agenda matching clauses leans yes', () {
    var s = neutralState(pack);
    final id = voterIds(s).first;
    s = editChar(s, id, (c) => c.copyWith(agenda: {'jobs': 2}));
    expect(computeLean(s, pack, id), 2 * t.leanPerTagPoint);
    s = editChar(s, id, (c) => c.copyWith(agenda: {'jobs': -2}));
    expect(computeLean(s, pack, id), -2 * t.leanPerTagPoint);
  });

  test('riders count and trust adds trust ~/ divisor', () {
    var s = neutralState(pack);
    final id = voterIds(s).first;
    s = editChar(s, id, (c) => c.copyWith(agenda: {'jobs': 1}, trust: 35));
    s = s.copyWith(
      currentBill: s.currentBill!.copyWith(
        riderClauseIds: [pack.clauses[0].id],
      ),
    );
    expect(
      computeLean(s, pack, id),
      2 * t.leanPerTagPoint + 35 ~/ t.trustToLeanDivisor,
    );
  });

  test('price met adds priceMetBonus', () {
    var s = neutralState(pack);
    final id = voterIds(s).first;
    s = s.copyWith(currentBill: s.currentBill!.copyWith(priceMetFor: {id}));
    expect(computeLean(s, pack, id), t.priceMetBonus);
  });

  test('a publicSupport price is met once support reaches the threshold', () {
    var s = neutralState(pack, publicSupport: 59);
    final id = voterIds(s).first;
    s = editChar(
      s,
      id,
      (c) => c.copyWith(
        price: const PriceDef(kind: 'publicSupport', threshold: 60),
      ),
    );
    expect(computeLean(s, pack, id), 0);
    s = s.copyWith(currentBill: s.currentBill!.copyWith(publicSupport: 60));
    expect(computeLean(s, pack, id), t.priceMetBonus);
    // Not counted twice when also recorded as met.
    s = s.copyWith(currentBill: s.currentBill!.copyWith(priceMetFor: {id}));
    expect(computeLean(s, pack, id), t.priceMetBonus);
  });

  test('leanShift is added', () {
    var s = neutralState(pack);
    final id = voterIds(s).first;
    s = s.copyWith(currentBill: s.currentBill!.copyWith(leanShift: {id: 7}));
    expect(computeLean(s, pack, id), 7);
  });

  test('voter-fearing character follows public support', () {
    var s = neutralState(pack, publicSupport: 80);
    final id = voterIds(s).first;
    expect(computeLean(s, pack, id), 0);
    s = editChar(s, id, (c) => c.copyWith(fear: 'voters'));
    expect(computeLean(s, pack, id), ((80 - 50) * t.voterFearFactor).round());
    s = s.copyWith(currentBill: s.currentBill!.copyWith(publicSupport: 20));
    expect(computeLean(s, pack, id), ((20 - 50) * t.voterFearFactor).round());
  });

  test('crisis bonus only applies to matching clauses', () {
    final cp = packWith(base, crisisA: 'flood');
    var s = neutralState(cp).copyWith(crisisTag: 'flood');
    final id = voterIds(s).first;
    expect(computeLean(s, cp, id), t.crisisClauseBonus);
    // Non-matching crisis: no bonus.
    expect(computeLean(s.copyWith(crisisTag: 'drought'), cp, id), 0);
    // Anti-nature agenda gets no bonus.
    s = editChar(s, id, (c) => c.copyWith(agenda: {'nature': -1}));
    expect(computeLean(s, cp, id), 0);
  });

  test('lean clamps to ±100', () {
    var s = neutralState(pack);
    final id = voterIds(s).first;
    s = editChar(s, id, (c) => c.copyWith(agenda: {'jobs': 50}));
    expect(computeLean(s, pack, id), 100);
    s = editChar(s, id, (c) => c.copyWith(agenda: {'jobs': -50}));
    expect(computeLean(s, pack, id), -100);
  });

  test('throws StateError without a bill', () {
    final s = neutralState(pack).copyWith(currentBill: null);
    expect(() => computeLean(s, pack, voterIds(s).first), throwsStateError);
  });

  test('step thresholds at ±10 and ±40', () {
    expect(stepOf(-40, t), LeanStep.strongNo);
    expect(stepOf(-39, t), LeanStep.leanNo);
    expect(stepOf(-10, t), LeanStep.leanNo);
    expect(stepOf(-9, t), LeanStep.undecided);
    expect(stepOf(0, t), LeanStep.undecided);
    expect(stepOf(9, t), LeanStep.undecided);
    expect(stepOf(10, t), LeanStep.leanYes);
    expect(stepOf(39, t), LeanStep.leanYes);
    expect(stepOf(40, t), LeanStep.strongYes);
  });

  test('visibleStep is null until learned this week', () {
    var s = neutralState(pack);
    final id = voterIds(s).first;
    s = editChar(s, id, (c) => c.copyWith(agenda: {'jobs': 2}));
    expect(visibleStep(s, pack, id), isNull);
    s = s.copyWith(knowledge: {id: Knowledge(leanKnownWeek: s.week - 1)});
    expect(visibleStep(s, pack, id), isNull);
    s = s.copyWith(knowledge: {id: Knowledge(leanKnownWeek: s.week)});
    expect(visibleStep(s, pack, id), LeanStep.leanYes);
  });

  test('estimatedStep uses only the agenda term', () {
    var s = neutralState(pack);
    final id = voterIds(s).first;
    s = editChar(s, id, (c) => c.copyWith(agenda: {'jobs': 1}, trust: 100));
    s = s.copyWith(
      currentBill: s.currentBill!.copyWith(
        priceMetFor: {id},
        leanShift: {id: -100},
      ),
    );
    expect(estimatedStep(s, pack, id), stepOf(t.leanPerTagPoint, t));
  });
}
