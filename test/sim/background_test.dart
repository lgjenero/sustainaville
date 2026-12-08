import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/actions.dart';
import 'package:sustainaville/sim/rules/background.dart';
import 'package:sustainaville/sim/rules/dig.dart';
import 'package:sustainaville/sim/rules/journalist.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import 'fixture.dart';

void main() {
  final fixture = loadFixturePack();

  // `plain` changes nothing; `probe` changes everything by a known amount,
  // so the rules are checked apart from the shipped numbers.
  BackgroundDef def(String id, BackgroundEffects e) => BackgroundDef(
    id: id,
    title: id,
    blurb: '',
    perk: '',
    flaw: '',
    unlock: const BackgroundUnlock(kind: 'tier', tier: 2),
    effects: e,
  );
  const probeEffects = BackgroundEffects(
    startMoney: 7,
    startOpinion: -6,
    donorTrust: -20,
    journalistTrust: 25,
    rivalTrust: -30,
    councillorTrust: -10,
    digChance: 0.1,
    goPublicOpinion: 2,
    publishChance: -0.05,
  );
  // The fixture's activist is neutral, so the other suites test the bare
  // rules; here it carries test values (not the shipped ones, which
  // real_content_test checks), so the pre-M4 tests see a real perk.
  final pack = fixture.copyWith(
    backgrounds: [
      for (final b in fixture.backgrounds)
        b.id == 'activist'
            ? b.copyWith(
                effects: const BackgroundEffects(
                  startOpinion: 5,
                  goPublicOpinion: 1,
                  donorTrust: -20,
                ),
              )
            : b,
      def('plain', const BackgroundEffects()),
      def('probe', probeEffects),
    ],
  );
  final t = pack.tunables;

  CareerState gen(int seed, String bg) =>
      generateCareer(content: pack, seed: seed, backgroundId: bg);

  /// [s] with every trust zeroed and the start resources reset: what is
  /// left is what the draw made.
  CareerState drawOf(CareerState s) => s.copyWith(
    backgroundId: '',
    resources: Resources(money: t.startMoney, publicOpinion: t.startOpinion),
    characters: [for (final ch in s.characters) ch.copyWith(trust: 0)],
  );

  CareerState promote(CareerState s, [ContentPack? c]) => reduce(
    s.copyWith(phase: WeekPhase.promotion, tierScores: const [50.0]),
    c ?? pack,
    const PlayerAction.promote(),
  );

  SimCharacter byId(CareerState s, String id) =>
      s.characters.firstWhere((x) => x.id == id);

  test('background never changes the draw', () {
    final ids = [for (final b in pack.backgrounds) b.id];
    expect(
      ids,
      containsAll(['activist', 'lawyer', 'businessHeir', 'journalist']),
    );
    for (var seed = 0; seed < 20; seed++) {
      final base = gen(seed, 'plain');
      for (final id in ids) {
        var s = gen(seed, id);
        expect(s.backgroundId, id);
        expect(drawOf(s), drawOf(base), reason: '$id seed $seed');
        // The same first bill and event, and the same chamber a tier up.
        // (Later weeks may differ: trust moves votes, and votes the world.)
        s = reduce(s, pack, const PlayerAction.startWeek());
        final b = reduce(base, pack, const PlayerAction.startWeek());
        expect(s.currentBill, b.currentBill, reason: '$id seed $seed');
        expect(s.seenEventIds, b.seenEventIds, reason: '$id seed $seed');
        expect(s.rngState, b.rngState, reason: '$id seed $seed');
        // Tier 2, then tier 3: media, moderator and parties too.
        final up2 = promote(gen(seed, id));
        final plain2 = promote(gen(seed, 'plain'));
        expect(drawOf(up2), drawOf(plain2), reason: '$id seed $seed');
        final up3 = promote(up2);
        final plain3 = promote(plain2);
        expect(up3.tier, 3);
        expect(up3.characters.any((x) => x.role == 'media'), isTrue);
        expect(up3.characters.any((x) => x.role == 'moderator'), isTrue);
        expect(up3.playerPartyId, isNotNull);
        expect(drawOf(up3), drawOf(plain3), reason: '$id seed $seed tier 3');
      }
    }
  });

  group('pre-M4 career', () {
    final json = jsonDecode(
      File('test/fixtures/saves/tier1_week4.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final saved = CareerState.fromJson(json);

    int goPublicDelta(CareerState s) {
      s = reduce(s, pack, const PlayerAction.startWeek());
      s = reduce(s, pack, const PlayerAction.goPublic('town_hall'));
      return s.log.last.data['opinionDelta']! as int;
    }

    test('resumes with activist effects', () {
      expect(saved.backgroundId, 'activist');
      final activist = pack.background('activist').effects;
      expect(activist.goPublicOpinion, greaterThan(0));
      expect(
        goPublicDelta(saved),
        goPublicDelta(saved.copyWith(backgroundId: 'plain')) +
            activist.goPublicOpinion,
      );
      // Start effects are not applied again to a career in progress.
      final week = reduce(saved, pack, const PlayerAction.startWeek());
      final neutral = reduce(
        saved.copyWith(backgroundId: 'plain'),
        pack,
        const PlayerAction.startWeek(),
      );
      expect(week.resources, neutral.resources);
      expect(
        [for (final ch in week.characters) ch.trust],
        [for (final ch in saved.characters) ch.trust],
      );
    });

    test('an unknown background resolves to the activist', () {
      final odd = saved.copyWith(backgroundId: 'astronaut');
      expect(effectsOf(odd, pack), pack.background('activist').effects);
      expect(backgroundOr(pack, 'astronaut').id, 'activist');
      expect(goPublicDelta(odd), goPublicDelta(saved));
    });
  });

  test('start money and opinion', () {
    final plain = gen(3, 'plain');
    final probe = gen(3, 'probe');
    expect(probe.resources.money, plain.resources.money + 7);
    expect(probe.resources.publicOpinion, plain.resources.publicOpinion - 6);
  });

  test('trust at generation, by place in the career', () {
    final plain = gen(5, 'plain');
    final probe = gen(5, 'probe');
    int expected(SimCharacter ch) {
      if (ch.id == probe.rivalId) return -30;
      if (ch.id == probe.journalistId) return 25;
      if (ch.role == 'donor') return -20;
      if (ch.role == 'councillor') return -10;
      return 0;
    }

    expect(byId(probe, probe.rivalId).role, 'councillor');
    for (final ch in probe.characters) {
      expect(
        ch.trust - byId(plain, ch.id).trust,
        expected(ch),
        reason: '${ch.id} ${ch.role}',
      );
    }
  });

  test('trust effects clamp to -100..100', () {
    final c = pack.copyWith(
      backgrounds: [
        def('extreme', const BackgroundEffects(donorTrust: -150)),
        ...pack.backgrounds,
      ],
    );
    final s = generateCareer(content: c, seed: 1, backgroundId: 'extreme');
    final donors = s.characters.where((x) => x.role == 'donor');
    expect(donors, isNotEmpty);
    expect(donors.every((x) => x.trust == -100), isTrue);
  });

  test('promotion gives newcomers the trust, not returning characters', () {
    // With none returning, every tier-2 donor is new.
    final noReturns = pack.copyWith(
      tunables: t.copyWith(maxReturningDonors: 0),
    );
    var freshDonors = 0;
    for (var seed = 0; seed < 10; seed++) {
      for (final (destroyed, c) in [
        (false, pack),
        (true, pack),
        (false, noReturns),
      ]) {
        CareerState climbed(String bg) =>
            promote(gen(seed, bg).copyWith(rivalDestroyed: destroyed), c);
        final probe = climbed('probe');
        final plain = climbed('plain');
        final before = gen(seed, 'probe');
        final why = 'seed $seed destroyed $destroyed';
        for (final ch in probe.characters) {
          final delta = ch.trust - byId(plain, ch.id).trust;
          final old = before.characters.where((x) => x.id == ch.id).firstOrNull;
          if (old != null) {
            // Back from tier 1: what they thought of the player stands.
            expect(ch.trust, old.trust, reason: '${ch.id} $why');
          } else if (ch.id == probe.rivalId) {
            expect(delta, -30, reason: 'fresh rival $why');
          } else if (ch.role == 'donor') {
            expect(delta, -20, reason: '${ch.id} $why');
          } else if (ch.role == 'councillor') {
            expect(delta, -10, reason: '${ch.id} $why');
          } else {
            expect(delta, 0, reason: '${ch.id} ${ch.role} $why');
          }
        }
        freshDonors += probe.characters
            .where(
              (x) =>
                  x.role == 'donor' &&
                  !before.characters.any((y) => y.id == x.id),
            )
            .length;
      }
    }
    expect(freshDonors, greaterThan(0));
  });

  test('dig chance +0.10', () {
    CareerState tier2(String bg) {
      var s = promote(gen(1, bg));
      s = reduce(s, pack, const PlayerAction.startWeek());
      return s.copyWith(resources: s.resources.copyWith(money: 20));
    }

    final plain = tier2('plain');
    final probe = tier2('probe');
    final target = probe.rivalId;
    final spend = t.digSpends.first;
    expect(
      digChance(plain, pack, target, spend) + 0.1,
      lessThan(t.digMaxChance),
    );
    expect(
      digChance(probe, pack, target, spend),
      closeTo(digChance(plain, pack, target, spend) + 0.1, 1e-9),
    );
  });

  test('the dig perk cannot pass digMaxChance', () {
    CareerState tier2(String bg) =>
        reduce(promote(gen(1, bg)), pack, const PlayerAction.startWeek());
    final plain = tier2('plain');
    final probe = tier2('probe');
    final target = probe.rivalId;
    final spend = t.digSpends.first;
    final base = digChance(plain, pack, target, spend);
    // A cap just above the plain chance: the +0.10 would cross it.
    final capped = pack.copyWith(
      tunables: t.copyWith(digMaxChance: base + 0.05),
    );
    expect(digChance(plain, capped, target, spend), closeTo(base, 1e-9));
    expect(digChance(probe, capped, target, spend), base + 0.05);
  });

  test('goPublic opinion +N', () {
    CareerState started(String bg) => reduce(
      gen(
        2,
        bg,
      ).copyWith(resources: const Resources(money: 20, publicOpinion: 40)),
      pack,
      const PlayerAction.startWeek(),
    );
    final plain = started('plain');
    final probe = started('probe');
    expect(
      campaignGain(probe, pack, 'town_hall'),
      campaignGain(plain, pack, 'town_hall') + 2,
    );
    final a = reduce(plain, pack, const PlayerAction.goPublic('town_hall'));
    final b = reduce(probe, pack, const PlayerAction.goPublic('town_hall'));
    expect(
      b.resources.publicOpinion - probe.resources.publicOpinion,
      a.resources.publicOpinion - plain.resources.publicOpinion + 2,
    );
  });

  test('journalist publish chance -0.05, clamped at 0, at every tier', () {
    for (var tier = 1; tier <= 3; tier++) {
      final plain = gen(4, 'plain').copyWith(tier: tier);
      final probe = gen(4, 'probe').copyWith(tier: tier);
      // Same journalist trust, so only the background differs.
      final sameTrust = probe.copyWith(
        characters: [
          for (final ch in probe.characters)
            ch.copyWith(trust: byId(plain, ch.id).trust),
        ],
      );
      final p = publishChance(plain, pack, heat: 60, leaked: false);
      expect(p, greaterThan(0.05), reason: 'tier $tier');
      expect(
        publishChance(sameTrust, pack, heat: 60, leaked: false),
        closeTo(p - 0.05, 1e-9),
        reason: 'tier $tier',
      );
      final quiet = pack.copyWith(
        tunables: t.copyWith(
          journalistBase: 0,
          journalistPerHeat: 0,
          journalistTierBase: const [0.0, 0.0, 0.0],
        ),
      );
      expect(
        publishChance(sameTrust, quiet, heat: 0, leaked: false),
        0.0,
        reason: 'tier $tier',
      );
    }
  });
}
