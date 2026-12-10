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
import 'package:sustainaville/sim/rules/places.dart';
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
      'dirty-fair': () => DirtyBot(site: SitePolicy.leastHarm),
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

  // A first week on the floor with the player's own waste bill, [clauseIds]
  // on it, and nothing else going on.
  CareerState wasteWeek(int seed, List<String> clauseIds) {
    final s = reduce(
      generateCareer(content: pack, seed: seed),
      pack,
      const PlayerAction.startWeek(),
    );
    return s.copyWith(
      crisisTag: null,
      currentBill: s.currentBill!.copyWith(
        templateId: 'zero_waste',
        sponsor: 'player',
        clauseIds: clauseIds,
        sitePlaceId: null,
      ),
    );
  }

  // Plays [bot] until the vote. Returns the state there and the sites it
  // chose on the way.
  (CareerState, List<String>) toVote(CareerState s, Bot bot, int seed) {
    final chosen = <String>[];
    final rng = SimRng(seed);
    for (var step = 0; s.phase != WeekPhase.vote; step++) {
      expect(step, lessThan(60), reason: 'seed $seed never votes');
      final a = bot.choose(s, pack, rng);
      if (a is ChooseSite) chosen.add(a.placeId);
      s = reduce(s, pack, a);
    }
    return (s, chosen);
  }

  test('the clean bot spares the burdened', () {
    var sited = 0;
    for (var seed = 1; seed <= 20; seed++) {
      final start = wasteWeek(seed, ['incinerator', 'kerbside_recycling']);
      expect(siteOf(start, pack, start.currentBill!), 'riverside');
      final (s, chosen) = toVote(start, CleanBot(), seed);
      expect(chosen, ['sutton'], reason: 'seed $seed');
      // A meeting may cut the incinerator.
      if (sitedClause(s, pack, s.currentBill!) == null) continue;
      sited++;
      expect(siteOf(s, pack, s.currentBill!), 'sutton', reason: 'seed $seed');
    }
    expect(sited, greaterThan(0));
  });

  test('the clean bot sites a clause that arrives with no action left', () {
    final s = wasteWeek(3, [
      'incinerator',
      'kerbside_recycling',
    ]).copyWith(actionsLeft: 0);
    expect(
      CleanBot().choose(s, pack, SimRng(1)),
      const PlayerAction.chooseSite('sutton'),
    );
  });

  test('a least-harm bot breaks a tie of burdens by votes', () {
    var s = wasteWeek(3, ['incinerator', 'kerbside_recycling']);
    // Hillcrest (clout 1) costs fewer votes than Sutton (clout 3).
    s = s.copyWith(
      places: {
        ...s.places,
        'hillcrest': s.places['hillcrest']!.copyWith(burden: 0),
      },
    );
    expect(
      CleanBot().choose(s, pack, SimRng(1)),
      const PlayerAction.chooseSite('hillcrest'),
    );
  });

  test('a least-harm bot leaves eyesores and benefits where they are', () {
    for (final id in ['council_homes', 'flood_wall']) {
      final start = wasteWeek(3, [id, 'kerbside_recycling']);
      expect(
        CleanBot().choose(start, pack, SimRng(1)),
        isNot(isA<ChooseSite>()),
      );
    }
  });

  test('a bot that dumps on the weakest never chooses a site', () {
    for (var seed = 1; seed <= 10; seed++) {
      final start = wasteWeek(seed, ['incinerator', 'kerbside_recycling']);
      for (final bot in [DirtyBot(), OpportunistBot()]) {
        expect(toVote(start, bot, seed).$2, isEmpty);
      }
      expect(toVote(start, DirtyBot(site: SitePolicy.leastHarm), seed).$2, [
        'sutton',
      ]);
    }
  });

  test('bots count what a site does to a councillor', () {
    var s = wasteWeek(3, ['incinerator', 'kerbside_recycling']);
    final council = [
      for (final ch in s.characters)
        if (ch.role == 'councillor') ch,
    ];
    final ward = council.firstWhere((ch) => ch.placeId == 'riverside');
    final friend = council.firstWhere((ch) => ch.placeId != 'riverside');
    // Two sure votes but for the incinerator in one's ward; two lost ones.
    s = s.copyWith(
      pot: null, // Nothing to pay for first.
      resources: s.resources.copyWith(money: 50),
      endorsements: {for (final ch in council) ch.id},
      characters: [
        for (final ch in s.characters)
          ch.role != 'councillor'
              ? ch
              : ch.copyWith(
                  agenda: const {},
                  trust: ch.id == ward.id || ch.id == friend.id ? 100 : -100,
                ),
      ],
    );
    expect(DirtyBot().choose(s, pack, SimRng(1)), PlayerAction.meet(ward.id));
    // Sited at a lost vote's ward, both are safe and nobody needs courting.
    final lost = council.firstWhere(
      (ch) => ch.id != ward.id && ch.id != friend.id,
    );
    final elsewhere = s.copyWith(
      currentBill: s.currentBill!.copyWith(sitePlaceId: lost.placeId),
    );
    expect(DirtyBot().choose(elsewhere, pack, SimRng(1)), isNot(isA<Meet>()));
  });

  test('a sweep counts the careers where a place organised', () {
    final report = runSweep(pack, DirtyBot.new, 150, 1000);
    var expected = 0;
    for (var seed = 1000; seed < 1150; seed++) {
      var s = generateCareer(content: pack, seed: seed);
      final bot = DirtyBot();
      final rng = SimRng(seed ^ 0x5DEECE66D);
      while (s.phase != WeekPhase.ended) {
        s = reduce(s, pack, bot.choose(s, pack, rng));
      }
      if (s.log.any((e) => e.kind == LogKind.placeOrganised)) expected++;
    }
    expect(report.organised, expected);
    expect(report.organisedRate, expected / 150);
    expect(expected, greaterThan(0));
    expect(SweepReport.tableHeader, contains('organised'));
  });

  // 400 careers per bot (seeds 1000..1399), tier 1 only. Margins at the
  // places tuning: clean promoted 47.5% (band 30-60), clean score 22.3 <
  // dirty 26.9, dirty disgraced 15.8% (>= 10), random promoted 12.5%
  // (< 25), clean goPublic 16.1% of actions (< 40), quiet clean promoted
  // 51.2% (>= 15).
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
