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
  'voices',
];

ContentPack _shipped() => parseContent({
  for (final f in _files)
    '$f.json': File('assets/content/$f.json').readAsStringSync(),
});

/// A copy of [s] whose hidden fields are re-rolled: the archetype id, price,
/// fear and incorruptibility of every character the player has not learned
/// about.
/// Characters whose exact lean is visible this week are left alone, since
/// their visible step already depends on those fields.
CareerState _scramble(CareerState s, ContentPack c, SimRng rng) {
  final prices = [for (final a in c.archetypes) ...a.prices];
  final archetypeIds = [for (final a in c.archetypes) a.id];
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
            archetypeId: rng.pick(archetypeIds),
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

  test('only RandomBot ever chooses outOfLine', () {
    var randomPicks = 0;
    final bots = <String, Bot Function()>{
      'clean': CleanBot.new,
      'dirty': DirtyBot.new,
      'opportunist': OpportunistBot.new,
      'random': RandomBot.new,
    };
    for (final MapEntry(key: name, value: make) in bots.entries) {
      for (var seed = 1; seed <= 20; seed++) {
        var s = generateCareer(content: pack, seed: seed);
        final bot = make();
        final rng = SimRng(seed * 31);
        while (s.phase != WeekPhase.ended) {
          final a = bot.choose(s, pack, rng);
          final out = a is MakeMove && a.move is MoveOutOfLine;
          if (out && name == 'random') randomPicks++;
          expect(out && name != 'random', isFalse, reason: name);
          s = reduce(s, pack, a);
        }
      }
    }
    expect(randomPicks, greaterThan(0));
  });

  test('bots only use visible information', () {
    final bots = <String, Bot Function()>{
      'clean': CleanBot.new,
      'quiet': () => CleanBot(goPublic: false),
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

  // 400 careers per bot (seeds 1000..1399). Margins at the time of tuning:
  // clean promoted 46.3% (band 30-60), clean score 32.5 < dirty 41.3, dirty
  // disgraced 15.0% (>= 10), random promoted 12.3% (< 25), clean goPublic
  // 30.6% of actions (< 40), quiet clean promoted 30.5% (>= 15).
  test('sweep of 400 careers per bot is within M1 bands', () {
    const n = 400;
    final clean = runSweep(pack, CleanBot.new, n, 1000);
    final quiet = runSweep(pack, () => CleanBot(goPublic: false), n, 1000);
    final dirty = runSweep(pack, DirtyBot.new, n, 1000);
    final random = runSweep(pack, RandomBot.new, n, 1000);
    final opportunist = runSweep(pack, OpportunistBot.new, n, 1000);
    final table = [
      clean.toTable('CleanBot'),
      quiet.toTable('CleanBot(goPublic: false)'),
      dirty.toTable('DirtyBot'),
      random.toTable('RandomBot'),
      opportunist.toTable('OpportunistBot'),
    ].join('\n');

    expect(clean.careers, n);
    expect(clean.promotionRate, inInclusiveRange(0.30, 0.60), reason: table);
    expect(clean.meanScore, lessThan(dirty.meanScore), reason: table);
    expect(dirty.disgraceRate, greaterThanOrEqualTo(0.10), reason: table);
    expect(random.promotionRate, lessThan(0.25), reason: table);
    // Conversation, not campaign spam, carries clean play.
    expect(clean.goPublicShare, lessThan(0.40), reason: table);
    expect(quiet.promotionRate, greaterThanOrEqualTo(0.15), reason: table);
  });
}
