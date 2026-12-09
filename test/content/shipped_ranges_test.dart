import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/bots.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rng.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/sim/sweep.dart';

ContentPack _shipped() => parseContent({
  for (final f in contentFileNames)
    '$f.json': File('assets/content/$f.json').readAsStringSync(),
});

void _expectInRange(CareerState s, String where) {
  final r = s.resources;
  expect(r.money, greaterThanOrEqualTo(0), reason: '$where money');
  expect(r.publicOpinion, inInclusiveRange(0, 100), reason: '$where opinion');
  expect(r.heat, inInclusiveRange(0, 100), reason: '$where heat');
  for (final ch in s.characters) {
    expect(
      ch.trust,
      inInclusiveRange(-100, 100),
      reason: '$where trust of ${ch.id}',
    );
  }
}

void main() {
  final c = _shipped();
  final bots = <String, Bot Function()>{
    'random': RandomBot.new,
    'dirty': DirtyBot.new,
  };
  for (final MapEntry(key: name, value: bot) in bots.entries) {
    test('300 $name careers on shipped content keep resources in range', () {
      for (var seed = 0; seed < 300; seed++) {
        var s = generateCareer(content: c, seed: seed);
        final b = bot();
        final rng = SimRng(seed ^ 0x2545F491);
        _expectInRange(s, '$name seed $seed start');
        var step = 0;
        while (s.phase != WeekPhase.ended) {
          s = reduce(s, c, b.choose(s, c, rng));
          step++;
          _expectInRange(s, '$name seed $seed step $step');
        }
      }
    });
  }

  // Spec §6 acceptance targets, from 2,000 careers per bot (seeds
  // 1000..2999), with tier 1 held to the M1 acceptance bands
  // (`maxTier: 1`). Only the bots the targets name are swept; the sim_sweep
  // tool reports clean-quiet and the opportunist.
  //
  // Margins after the deferred minors (betrayal, salted promotion stream,
  // election money caps 10/20/20, journalists drawn without a price):
  // clean won 5.1% (band 2-8), dirty completed 33.3% (30-50) and disgraced
  // 34.1% (>= 25), random completed 0.9% (< 2). Tier 1: clean promoted
  // 54.9% (30-60), clean score 33.4 < dirty 40.5, dirty disgraced 15.5%
  // (>= 10), random promoted 22.6% (< 25).
  //
  // M4 tier-1 pools (18 donors, 6 drawn per career, 6 of them dirty):
  // clean won 5.7%, dirty completed 33.1% and disgraced 31.8%, random
  // completed 1.1%. Tier 1: clean promoted 50.6%, clean score 23.3 < dirty
  // 27.8, dirty disgraced 14.7%, random promoted 16.5%.
  //
  // M4 tier-2 pools (18 donors, 9 of them dirty; 13 members; 25 bills):
  // clean won 4.0%, dirty completed 31.1% and disgraced 34.8%, random
  // completed 0.8%. Tier 1 is unchanged.
  //
  // M4 tier-3 pools (18 donors, 11 of them dirty; 12 members; 24 bills):
  // clean won 3.8%, dirty completed 33.6% and disgraced 33.1%, random
  // completed 0.9%. Tier 1 is unchanged.
  test('shipped balance meets the M3 targets', () {
    const n = 2000;
    SweepReport sweep(Bot Function() bot, {int maxTier = 3}) =>
        runSweep(c, bot, n, 1000, maxTier: maxTier);
    final reports = <String, SweepReport>{
      'clean': sweep(CleanBot.new),
      'dirty': sweep(DirtyBot.new),
      'random': sweep(RandomBot.new),
    };
    final clean1 = sweep(CleanBot.new, maxTier: 1);
    final dirty1 = sweep(DirtyBot.new, maxTier: 1);
    final random1 = sweep(RandomBot.new, maxTier: 1);
    final table = [
      SweepReport.tableHeader,
      for (final MapEntry(key: name, value: r) in reports.entries)
        r.toRow(name),
      r'tier 1 only:',
      clean1.toRow('clean'),
      dirty1.toRow('dirty'),
      random1.toRow('random'),
    ].join('\n');

    // Tier 1: the M1 bands.
    expect(clean1.promotionRate, inInclusiveRange(0.30, 0.60), reason: table);
    expect(clean1.meanScore, lessThan(dirty1.meanScore), reason: table);
    expect(dirty1.disgraceRate, greaterThanOrEqualTo(0.10), reason: table);
    expect(random1.promotionRate, lessThan(0.25), reason: table);

    // The whole career: spec §6.
    final clean = reports['clean']!;
    final dirty = reports['dirty']!;
    final random = reports['random']!;
    expect(clean.careerWonRate, inInclusiveRange(0.02, 0.08), reason: table);
    expect(dirty.completedRate, inInclusiveRange(0.30, 0.50), reason: table);
    expect(dirty.disgraceRate, greaterThanOrEqualTo(0.25), reason: table);
    expect(random.completedRate, lessThan(0.02), reason: table);
  }, tags: ['slow']);
}
