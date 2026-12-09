import 'dart:io';
import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/bots.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rng.dart';
import 'package:sustainaville/sim/rules/ending.dart';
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

/// A balance sweep test: minutes, not seconds.
void slowTest(String name, dynamic Function() body) =>
    test(name, body, tags: ['slow']);

/// The four backgrounds of spec §4.12; the sweep must cover each.
const backgroundIds = ['activist', 'lawyer', 'businessHeir', 'journalist'];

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

  // Spec §6 acceptance targets, for every background: 2,000 careers per
  // banded bot (clean, dirty, random; seeds 1000..2999), each background
  // in its own isolate. The tier-1 M1 bands are checked for the activist
  // (`maxTier: 1`). The quiet clean bot and the opportunist play 500
  // careers each: they carry no band, only Codex coverage.
  //
  // History of the activist margins, before backgrounds were swept:
  // M3: clean won 5.1%, dirty completed 33.3% and disgraced 34.1%, random
  // completed 0.9%. M4 tier-3 pools: clean won 3.8%, dirty completed 33.6%
  // and disgraced 33.1%, random completed 0.9%; tier 1 clean promoted
  // 50.6%, clean score 23.3 < dirty 27.8, dirty disgraced 14.7%, random
  // promoted 16.5%.
  //
  // M4 backgrounds (journalist goPublicOpinion 2 -> 1, kingmakerFavours
  // 3 -> 2): clean won / dirty completed / dirty disgraced / random
  // completed, dirty kingmaker:
  //   activist      3.8% / 33.6% / 33.1% / 0.9%, kingmaker 0.2%
  //   lawyer        3.6% / 35.6% / 31.7% / 0.4%, kingmaker 0.2%
  //   businessHeir  3.9% / 34.9% / 29.8% / 0.4%, kingmaker 0.05%
  //   journalist    4.5% / 42.8% / 30.3% / 1.3%, kingmaker 0.3%
  group('shipped balance', () {
    const n = 2000;
    const extra = 500;
    const seedBase = 1000;
    const banded = <String, Bot Function()>{
      'clean': CleanBot.new,
      'dirty': DirtyBot.new,
      'random': RandomBot.new,
    };
    final unbanded = <String, Bot Function()>{
      'clean-quiet': () => CleanBot(goPublic: false),
      'opportunist': OpportunistBot.new,
    };
    // background -> bot -> report, every tier.
    final full = <String, Map<String, SweepReport>>{};
    final tier1 = <String, SweepReport>{};

    setUpAll(() async {
      final ids = [for (final b in c.backgrounds) b.id];
      final runs = await Future.wait([
        for (final bg in ids)
          Isolate.run(
            () => {
              for (final MapEntry(key: name, value: bot) in banded.entries)
                name: runSweep(c, bot, n, seedBase, backgroundId: bg),
              for (final MapEntry(key: name, value: bot) in unbanded.entries)
                name: runSweep(c, bot, extra, seedBase, backgroundId: bg),
            },
          ),
        Isolate.run(
          () => {
            for (final MapEntry(key: name, value: bot) in banded.entries)
              name: runSweep(
                c,
                bot,
                n,
                seedBase,
                maxTier: 1,
                backgroundId: 'activist',
              ),
          },
        ),
      ]);
      for (var i = 0; i < ids.length; i++) {
        full[ids[i]] = runs[i];
      }
      tier1.addAll(runs.last);
    });

    String table(Map<String, SweepReport> reports) => [
      SweepReport.tableHeader,
      for (final MapEntry(key: name, value: r) in reports.entries)
        r.toRow(name),
    ].join('\n');

    slowTest('sweeps every shipped background', () {
      expect(full.keys, unorderedEquals(backgroundIds));
    });

    for (final bg in backgroundIds) {
      slowTest('$bg meets the spec §6 targets', () {
        final r = full[bg]!;
        final why = '$bg\n${table(r)}';
        expect(r['clean']!.careers, n);
        expect(
          r['clean']!.careerWonRate,
          inInclusiveRange(0.02, 0.08),
          reason: why,
        );
        expect(
          r['dirty']!.completedRate,
          inInclusiveRange(0.30, 0.50),
          reason: why,
        );
        expect(
          r['dirty']!.disgraceRate,
          greaterThanOrEqualTo(0.25),
          reason: why,
        );
        expect(r['random']!.completedRate, lessThan(0.02), reason: why);
      });

      slowTest('$bg reaches the kingmaker', () {
        final r = full[bg]!;
        final rate = [
          for (final bot in ['dirty', 'opportunist'])
            r[bot]!.titleRate(EndingTitle.kingmaker),
        ].reduce((a, b) => a + b);
        expect(
          rate,
          greaterThan(0),
          reason: '$bg\n${r['dirty']!.toTable('dirty')}',
        );
      });
    }

    slowTest('activist tier 1 meets the M1 bands', () {
      final why = table(tier1);
      expect(
        tier1['clean']!.promotionRate,
        inInclusiveRange(0.30, 0.60),
        reason: why,
      );
      expect(
        tier1['clean']!.meanScore,
        lessThan(tier1['dirty']!.meanScore),
        reason: why,
      );
      expect(
        tier1['dirty']!.disgraceRate,
        greaterThanOrEqualTo(0.10),
        reason: why,
      );
      expect(tier1['random']!.promotionRate, lessThan(0.25), reason: why);
    });

    // Ruling L: every Codex entry is reachable by some bot under some
    // background.
    slowTest('every Codex entry unlocks in some career', () {
      final unlocked = <String, int>{};
      for (final reports in full.values) {
        for (final r in reports.values) {
          r.codexUnlocks.forEach(
            (id, k) => unlocked[id] = (unlocked[id] ?? 0) + k,
          );
        }
      }
      final never = [
        for (final e in c.codex)
          if (!unlocked.containsKey(e.id)) e.id,
      ];
      expect(never, isEmpty, reason: 'unlocks: $unlocked');
    });
  });
}
