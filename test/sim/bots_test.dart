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
import 'package:sustainaville/sim/sweep.dart';

ContentPack _shipped() => parseContent({
  for (final f in contentFileNames)
    '$f.json': File('assets/content/$f.json').readAsStringSync(),
});

/// A copy of [s] whose hidden fields are re-rolled: the archetype id, price,
/// fear, incorruptibility and secret of every character the player has not
/// learned about.
/// Characters whose exact lean is visible this week are left alone, since
/// their visible step already depends on those fields.
CareerState _scramble(CareerState s, ContentPack c, SimRng rng) {
  final prices = [for (final a in c.archetypes) ...a.prices];
  final archetypeIds = [for (final a in c.archetypes) a.id];
  const fears = ['voters', 'donor', 'secret', 'whip'];
  final secrets = [null, for (final x in c.secrets) x.id];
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
            secretId: (s.knowledge[ch.id]?.secretKnown ?? false)
                ? ch.secretId
                : rng.pick(secrets),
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
    // Decisions taken per tier, over all bots.
    final later = <int, int>{};
    for (final MapEntry(key: name, value: make) in bots.entries) {
      for (var seed = 1; seed <= 12; seed++) {
        var s = generateCareer(content: pack, seed: seed);
        final bot = make();
        final rng = SimRng(seed * 7919);
        final scrambler = SimRng(seed);
        var decisions = 0;
        while (legalActions(s, pack).isNotEmpty) {
          later[s.tier] = (later[s.tier] ?? 0) + 1;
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
    expect(later[2] ?? 0, greaterThan(0));
    expect(later[3] ?? 0, greaterThan(0));
  });

  // 400 careers per bot (seeds 1000..1399), tier 1 only. Margins at the
  // M3 tuning (task 13): clean promoted 55.3% (band 30-60), clean score
  // 32.5 < dirty 40.1, dirty disgraced 16.8% (>= 10), random promoted 20.5%
  // (< 25), clean goPublic 30.6% of actions (< 40), quiet clean promoted
  // 42.5% (>= 15).
  test('sweep of 400 careers per bot is within M1 bands', () {
    const n = 400;
    SweepReport sweep(Bot Function() bot) =>
        runSweep(pack, bot, n, 1000, maxTier: 1);
    final clean = sweep(CleanBot.new);
    final quiet = sweep(() => CleanBot(goPublic: false));
    final dirty = sweep(DirtyBot.new);
    final random = sweep(RandomBot.new);
    final opportunist = sweep(OpportunistBot.new);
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

  test('legalActions never empty until career ends (3 tiers)', () {
    var reachedTier3 = 0;
    for (var seed = 0; seed < 500; seed++) {
      var s = generateCareer(content: pack, seed: seed);
      final bot = RandomBot();
      final rng = SimRng(seed ^ 0x1F3D5B79);
      while (s.phase != WeekPhase.ended) {
        expect(
          legalActions(s, pack),
          isNotEmpty,
          reason: 'seed $seed tier ${s.tier} week ${s.week} ${s.phase}',
        );
        s = reduce(s, pack, bot.choose(s, pack, rng));
      }
      expect(legalActions(s, pack), isEmpty, reason: 'seed $seed');
      if (s.tier == 3) reachedTier3++;
    }
    // Random play must actually reach the later tiers for this to mean much.
    expect(reachedTier3, greaterThan(0));
  });

  test('three-tier replay is identical', () {
    final bots = <String, Bot Function()>{
      'clean': CleanBot.new,
      'dirty': DirtyBot.new,
      'opportunist': OpportunistBot.new,
      'random': RandomBot.new,
    };
    var completed = 0;
    for (final MapEntry(key: name, value: make) in bots.entries) {
      for (var seed = 1000; seed < 1030; seed++) {
        var s = generateCareer(content: pack, seed: seed);
        final bot = make();
        final rng = SimRng(seed * 131);
        final played = <PlayerAction>[];
        while (s.phase != WeekPhase.ended) {
          final a = bot.choose(s, pack, rng);
          played.add(a);
          s = reduce(s, pack, a);
        }
        // Round-trip the actions through JSON, as a save would.
        var replay = generateCareer(content: pack, seed: seed);
        for (final a in played) {
          replay = reduce(replay, pack, PlayerAction.fromJson(a.toJson()));
        }
        expect(replay, s, reason: '$name seed $seed');
        if (s.ending == Ending.completed) completed++;
      }
    }
    // Some of these careers cross both promotions.
    expect(completed, greaterThan(0));
  });
}
