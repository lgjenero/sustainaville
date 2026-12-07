import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/bots.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rng.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

const _files = [
  'archetypes',
  'clauses',
  'bills',
  'events',
  'donors',
  'campaigns',
  'codex',
  'lines',
  'tunables',
  'world',
];

ContentPack _shipped() => parseContent({
  for (final f in _files)
    '$f.json': File('assets/content/$f.json').readAsStringSync(),
});

/// A copy of [s] whose hidden fields are re-rolled: the price, fear and
/// incorruptibility of every character the player has not learned about.
/// Characters whose exact lean is visible this week are left alone, since
/// their visible step already depends on those fields.
CareerState _scramble(CareerState s, ContentPack c, SimRng rng) {
  final prices = [for (final a in c.archetypes) ...a.prices];
  const fears = ['voters', 'donor', 'secret'];
  final refused = {
    for (final e in s.log)
      if (e.kind == LogKind.moneyRefused) e.characterId,
  };
  return s.copyWith(
    characters: [
      for (final ch in s.characters)
        if (ch.id == s.playerId || s.knowledge[ch.id]?.leanKnownWeek == s.week)
          ch
        else
          ch.copyWith(
            price: (s.knowledge[ch.id]?.priceKnown ?? false)
                ? ch.price
                : rng.pick(prices),
            fear: (s.knowledge[ch.id]?.fearKnown ?? false)
                ? ch.fear
                : rng.pick(fears),
            incorruptible: refused.contains(ch.id)
                ? ch.incorruptible
                : rng.chance(0.5),
          ),
    ],
  );
}

void main() {
  final pack = _shipped();

  test('bots only use visible information', () {
    final bots = <String, Bot Function()>{
      'clean': CleanBot.new,
      'dirty': DirtyBot.new,
      'opportunist': OpportunistBot.new,
    };
    for (final MapEntry(key: name, value: make) in bots.entries) {
      for (var seed = 1; seed <= 6; seed++) {
        var s = generateCareer(content: pack, seed: seed);
        final bot = make();
        final rng = SimRng(seed * 7919);
        final scrambler = SimRng(seed);
        var decisions = 0;
        while (legalActions(s, pack).isNotEmpty) {
          final hidden = _scramble(s, pack, scrambler);
          final expected = bot.choose(s, pack, SimRng(rng.state));
          final other = make().choose(hidden, pack, SimRng(rng.state));
          expect(other, expected, reason: '$name seed $seed step $decisions');
          final a = bot.choose(s, pack, rng);
          s = reduce(s, pack, a);
          decisions++;
        }
        expect(decisions, greaterThan(10));
      }
    }
  });

  test('sweep of 200 careers per bot is within M1 bands', () {
    final clean = runSweep(pack, CleanBot.new, 200, 1000);
    final dirty = runSweep(pack, DirtyBot.new, 200, 1000);
    final random = runSweep(pack, RandomBot.new, 200, 1000);
    final opportunist = runSweep(pack, OpportunistBot.new, 200, 1000);
    final table = [
      clean.toTable('CleanBot'),
      dirty.toTable('DirtyBot'),
      random.toTable('RandomBot'),
      opportunist.toTable('OpportunistBot'),
    ].join('\n');

    expect(clean.careers, 200);
    expect(clean.promotionRate, inInclusiveRange(0.30, 0.60), reason: table);
    expect(clean.meanScore, lessThan(dirty.meanScore), reason: table);
    expect(dirty.disgraceRate, greaterThanOrEqualTo(0.10), reason: table);
    expect(random.promotionRate, lessThan(0.25), reason: table);
  });
}
