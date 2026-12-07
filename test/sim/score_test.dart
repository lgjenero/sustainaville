import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/model/world.dart';
import 'package:sustainaville/sim/rules/score.dart';

void main() {
  const start = WorldStats(
    emissions: 70,
    airWater: 40,
    nature: 30,
    jobs: 50,
    costOfLiving: 50,
  );
  const target = WorldStats(
    emissions: 30,
    airWater: 80,
    nature: 70,
    jobs: 50,
    costOfLiving: 50,
  );

  test('worldFixed is 0 at start and 100 at target', () {
    expect(worldFixed(start: start, now: start, target: target), 0);
    expect(worldFixed(start: start, now: target, target: target), 100);
  });

  test('worldFixed clamps overshoot to 100 and regression to 0', () {
    const over = WorldStats(
      emissions: 0,
      airWater: 100,
      nature: 100,
      jobs: 50,
      costOfLiving: 50,
    );
    const under = WorldStats(
      emissions: 100,
      airWater: 0,
      nature: 0,
      jobs: 50,
      costOfLiving: 50,
    );
    expect(worldFixed(start: start, now: over, target: target), 100);
    expect(worldFixed(start: start, now: under, target: target), 0);
  });

  test('emissions progress counts downward', () {
    final now = start.apply({Stat.emissions: -20});
    expect(now.emissions, 50);
    expect(
      worldFixed(start: start, now: now, target: target),
      closeTo(100 * 0.5 / 3, 1e-9),
    );
  });

  test('apply clamps to 0..100 and JSON round-trips', () {
    final s = start.apply({Stat.jobs: 80, Stat.nature: -99});
    expect(s.jobs, 100);
    expect(s.nature, 0);
    expect(WorldStats.fromJson(s.toJson()), s);
    expect(s[Stat.jobs], 100);
  });
}
