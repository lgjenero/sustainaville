import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/bots.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/tunables.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/world.dart';
import 'package:sustainaville/sim/rules/actions.dart';
import 'package:sustainaville/sim/rules/debate.dart';
import 'package:sustainaville/sim/rules/election.dart';
import 'package:sustainaville/sim/rules/journalist.dart';
import 'package:sustainaville/sim/rules/promotion.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/sim/rng.dart';
import 'package:sustainaville/sim/rules/score.dart';

import 'fixture.dart';

void main() {
  final pack = loadFixturePack();
  final t = pack.tunables;

  /// [s] at its tier's election, sure to win (or lose with [win] false).
  CareerState atElection(CareerState s, {bool win = true}) => s.copyWith(
    phase: WeekPhase.election,
    week: t.weeksFor(s.tier),
    resources: s.resources.copyWith(publicOpinion: win ? 100 : 0),
  );

  /// Wins [s]'s election and promotes.
  CareerState climb(CareerState s, [ContentPack? c]) {
    final p = c ?? pack;
    s = reduce(atElection(s), p, const PlayerAction.holdElection());
    expect(s.phase, WeekPhase.promotion);
    return reduce(s, p, const PlayerAction.promote());
  }

  CareerState tier1(int seed) => generateCareer(content: pack, seed: seed);

  List<SimCharacter> withRole(CareerState s, String role) => [
    for (final ch in s.characters)
      if (ch.role == role) ch,
  ];

  SimCharacter byId(CareerState s, String id) =>
      s.characters.firstWhere((x) => x.id == id);

  test('a journalist with no prices is drawn with none at every tier', () {
    final bare = pack.copyWith(
      archetypes: [
        for (final a in pack.archetypes)
          a.role == 'journalist' ? a.copyWith(prices: const []) : a,
      ],
    );
    for (var seed = 0; seed < 10; seed++) {
      var s = generateCareer(content: bare, seed: seed);
      for (var tier = 2; tier <= 3; tier++) {
        s = climb(s, bare);
        final j = byId(s, s.journalistId);
        expect(j.price, const PriceDef(kind: 'none'), reason: 'tier $tier');
      }
    }
  });

  test('winning tier 1 goes to promotion, not ended', () {
    final before = atElection(tier1(1));
    final s = reduce(before, pack, const PlayerAction.holdElection());
    expect(s.phase, WeekPhase.promotion);
    expect(s.ending, isNull);
    expect(s.finalScore, isNull);
    expect(s.codexUnlocked, isEmpty);
    expect(s.tierScores, [tierScore(before)]);
    expect(s.resources.money, 0);
    expect(s.log.last.kind, LogKind.electionWon);
    expect(legalActions(s, pack), [const PlayerAction.promote()]);

    final lost = reduce(
      atElection(tier1(1), win: false),
      pack,
      const PlayerAction.holdElection(),
    );
    expect(lost.ending, Ending.votedOut);
    expect(lost.tierScores, isEmpty);
  });

  test('promote builds a five-seat tier-2 chamber', () {
    var withSecrets = 0;
    for (var seed = 0; seed < 20; seed++) {
      final old = tier1(seed);
      final s = climb(old);
      expect(s.tier, 2);
      expect(s.week, 1);
      expect(s.phase, WeekPhase.briefing);
      expect(s.actionsLeft, t.actionsPerWeek);
      expect(s.billSchedule, [
        'player',
        'rival',
        'crisisOrPlayer',
        'sited',
        'rival',
        'player',
      ]);

      final councillors = withRole(s, 'councillor');
      expect(councillors.length, 4);
      expect(councillors.map((x) => x.id), contains(s.rivalId));
      final tier2 = pack.archetypesFor(2).map((a) => a.id).toSet();
      for (final ch in councillors.where((x) => x.id != s.rivalId)) {
        expect(tier2, contains(ch.archetypeId));
        expect(old.characters.any((x) => x.id == ch.id), isFalse);
      }

      final donors = withRole(s, 'donor');
      expect(
        donors.map((x) => x.donorId).toSet(),
        pack.donorsFor(2).map((d) => d.id).toSet(),
      );
      for (final d in donors) {
        expect(d.factionId, pack.donor(d.donorId!).factionId);
      }

      // The chief and the journalist follow you (tier-1 people now carry
      // their secrets).
      for (final id in [old.chiefId, old.journalistId]) {
        expect(byId(s, id).copyWith(secretId: null), byId(old, id));
      }
      expect(s.characters.map((x) => x.id).toSet().length, s.characters.length);
      expect(s.knowledge.keys.toSet(), s.characters.map((x) => x.id).toSet());
      expect(s.resources.money, t.promotionMoney);
      expect(s.endorsements, isEmpty);
      expect(s.donorsTapped, isEmpty);
      expect(s.playerPartyId, isNull);

      // Every old chamber member is still here: in the chamber or retired.
      final retired = withRole(s, 'retired').map((x) => x.id).toList();
      expect(s.retiredIds, retired);
      for (final ch in old.characters) {
        expect(s.characters.any((x) => x.id == ch.id), isTrue);
      }
      expect(retired, contains(isIn(withRole(old, 'donor').map((x) => x.id))));

      // The week runs with five votes.
      var w = reduce(s, pack, const PlayerAction.startWeek());
      w = reduce(w, pack, const PlayerAction.toVote());
      w = reduce(w, pack, const PlayerAction.castVote(true));
      expect(w.playerVote!.length, 5);
      expect(w.currentBill!.id, 'bill_t2_w1');

      final secrets = pack.secretsFor(2).map((x) => x.id).toSet();
      for (final ch in s.characters) {
        if (ch.secretId == null) continue;
        withSecrets++;
        expect(secrets, contains(ch.secretId));
      }
    }
    expect(withSecrets, greaterThan(0));
  });

  test('promotion draws donorsPerTier donors, returning ones included', () {
    final base = pack.donors.firstWhere((d) => d.tiers.contains(2));
    final big = pack.copyWith(
      donors: [
        ...pack.donors,
        for (var i = 0; i < 10; i++) base.copyWith(id: 'extra_t2_$i'),
      ],
    );
    final pool = {for (final d in big.donorsFor(2)) d.id};
    var returned = 0;
    for (var seed = 0; seed < 20; seed++) {
      final old = generateCareer(content: big, seed: seed);
      final s = climb(old, big);
      final donors = withRole(s, 'donor');
      expect(donors.length, big.tunables.donorsPerTier);
      expect(pool, containsAll(donors.map((x) => x.donorId)));
      final back = donors.where((x) => old.characters.any((y) => y.id == x.id));
      expect(back.length, lessThanOrEqualTo(t.maxReturningDonors));
      returned += back.length;
      final w = reduce(s, big, const PlayerAction.startWeek());
      expect(
        legalActions(w, big).whereType<Fundraise>().map((a) => a.donorId),
        unorderedEquals(donors.map((x) => x.donorId)),
      );
    }
    expect(returned, greaterThan(0));
  });

  test('tier 3 seats a party for every councillor and the player', () {
    for (var seed = 0; seed < 10; seed++) {
      final s = climb(climb(tier1(seed)));
      expect(s.tier, 3);
      expect(s.billSchedule.length, t.weeksTier3);
      expect(withRole(s, 'councillor').length, 4);
      expect(withRole(s, 'media').length, 1);
      expect(withRole(s, 'moderator').length, 1);
      final parties = pack.parties.map((p) => p.id).toSet();
      expect(parties, contains(s.playerPartyId));
      for (final ch in withRole(s, 'councillor')) {
        final fixed = pack.archetypes
            .where((a) => a.id == ch.archetypeId)
            .firstOrNull
            ?.partyId;
        expect(ch.partyId, fixed ?? isIn(parties));
      }
      expect(s.partyLoyalty, t.partyLoyaltyStart);
      // Tier-2 donors and councillors have left the chamber.
      expect(withRole(s, 'donor').map((x) => x.donorId).toSet(), {
        for (final d in pack.donorsFor(3)) d.id,
      });
    }
  });

  test('rival climbs with you unless destroyed', () {
    final old = tier1(4).copyWith(
      characters: [
        for (final ch in tier1(4).characters)
          ch.id == tier1(4).rivalId ? ch.copyWith(trust: -35) : ch,
      ],
    );
    final kept = climb(old);
    expect(kept.rivalId, old.rivalId);
    expect(byId(kept, kept.rivalId).role, 'councillor');
    expect(byId(kept, kept.rivalId).trust, -35);

    final gone = climb(old.copyWith(rivalDestroyed: true));
    expect(gone.rivalId, isNot(old.rivalId));
    expect(old.characters.any((x) => x.id == gone.rivalId), isFalse);
    expect(byId(gone, gone.rivalId).role, 'councillor');
    expect(byId(gone, old.rivalId).role, 'retired');
    expect(gone.retiredIds, contains(old.rivalId));
    expect(withRole(gone, 'councillor').length, 4);
    expect(
      legalActions(reduce(gone, pack, const PlayerAction.startWeek()), pack),
      isNot(contains(PlayerAction.meet(old.rivalId))),
    );
  });

  test('a rival destroyed at tier 2 leaves a fresh, standing rival', () {
    final two = climb(tier1(4)).copyWith(rivalDestroyed: true);
    final three = climb(two);
    expect(three.tier, 3);
    expect(three.rivalId, isNot(two.rivalId));
    expect(three.rivalDestroyed, isFalse);

    // The new rival digs on you.
    final dig = pack.copyWith(tunables: t.copyWith(rivalDigChance: 1));
    final withStory = three.copyWith(
      evidence: const [
        Evidence(id: 'ev0', kind: 'moneyOffered', severity: 2, week: 1),
      ],
    );
    final dug = rivalDigRoll(withStory, dig);
    expect(dug.evidence.single.leaked, isTrue);
    expect(dug.log.last.kind, LogKind.rivalDug);
    expect(dug.log.last.characterId, three.rivalId);

    // With no dirt on the new rival, an attack in the debate is weak.
    final clean = three.copyWith(scandals: const []);
    expect(
      debateDelta(clean, pack, pack.debateFor(3).first, DebateMove.attack),
      t.debateAttackWeak,
    );
  });

  test('up to two old councillors return as donors with their memory', () {
    // Three tier-2 donors: exactly two seats go to old councillors.
    final more = pack.copyWith(
      donors: [
        ...pack.donors,
        for (final id in ['extra_a', 'extra_b'])
          DonorDef(
            id: id,
            archetypeId: 'developer_donor',
            tiers: const [2],
            amount: 5,
          ),
      ],
    );
    for (var seed = 0; seed < 10; seed++) {
      final base = tier1(seed);
      final oldIds = [
        for (final ch in base.characters)
          if (ch.role == 'councillor' && ch.id != base.rivalId) ch.id,
      ];
      final old = base.copyWith(
        characters: [
          for (final ch in base.characters)
            oldIds.contains(ch.id)
                ? ch.copyWith(trust: 10 + oldIds.indexOf(ch.id))
                : ch,
        ],
        ious: [
          for (final id in oldIds)
            Iou(id: 'iou_$id', creditorId: id, debtorId: 'player'),
        ],
        knowledge: {
          ...base.knowledge,
          for (final id in oldIds)
            id: const Knowledge(priceKnown: true, fearKnown: true),
        },
      );
      final s = climb(old, more);
      final back = [
        for (final ch in withRole(s, 'donor'))
          if (oldIds.contains(ch.id)) ch,
      ];
      expect(back.length, 2, reason: 'seed $seed');
      for (final ch in back) {
        final was = byId(old, ch.id);
        expect(ch.name, was.name);
        expect(ch.voice, was.voice);
        expect(ch.trust, was.trust);
        final a = more.archetype(more.donor(ch.donorId!).archetypeId);
        expect(ch.archetypeId, a.id);
        expect(ch.agenda, a.agenda);
        expect(a.prices, contains(ch.price));
        expect(a.fears, contains(ch.fear));
        expect(s.knowledge[ch.id]!.priceKnown, isFalse);
        expect(s.retiredIds, isNot(contains(ch.id)));
      }
      expect(s.ious, old.ious);
      // With one tier-2 donor, only one comes back.
      final one = climb(old);
      expect(
        withRole(one, 'donor').where((x) => oldIds.contains(x.id)).length,
        1,
      );
    }
  });

  test('a returning donor remembers their secret was buried (bury once)', () {
    for (var seed = 0; seed < 10; seed++) {
      final base = tier1(seed);
      final oldIds = [
        for (final ch in base.characters)
          if (ch.role == 'councillor' && ch.id != base.rivalId) ch.id,
      ];
      final old = base.copyWith(
        characters: [
          for (final ch in base.characters)
            oldIds.contains(ch.id) ? ch.copyWith(secretId: 'secret_t2') : ch,
        ],
        knowledge: {
          ...base.knowledge,
          for (final id in oldIds)
            id: const Knowledge(secretKnown: true, secretBuried: true),
        },
      );
      final s = climb(old);
      final back = [
        for (final ch in withRole(s, 'donor'))
          if (oldIds.contains(ch.id)) ch,
      ];
      expect(back, isNotEmpty, reason: 'seed $seed');
      for (final ch in back) {
        expect(s.knowledge[ch.id]!.secretKnown, isTrue);
        expect(s.knowledge[ch.id]!.secretBuried, isTrue, reason: 'seed $seed');
        expect(s.knowledge[ch.id]!.priceKnown, isFalse);
      }
    }
  });

  test('retired characters stay referenceable and are never offered', () {
    var s = climb(tier1(2));
    final retiredId = s.retiredIds.firstWhere(
      (id) => byId(s, id).donorId == null,
    );
    s = reduce(s, pack, const PlayerAction.startWeek());
    expect(
      legalActions(s, pack).whereType<Meet>().map((m) => m.characterId),
      isNot(contains(isIn(s.retiredIds))),
    );

    // An IOU owed to them is still called in, and breaking it costs trust.
    final bill = s.currentBill!;
    final weights = <String, int>{};
    for (final id in bill.clauseIds) {
      pack
          .clause(id)
          .tags
          .forEach((k, v) => weights[k] = (weights[k] ?? 0) + v);
    }
    final tag = weights.entries.firstWhere((e) => e.value != 0);
    s = s.copyWith(
      ious: [
        ...s.ious,
        Iou(
          id: 'iou_r',
          creditorId: retiredId,
          debtorId: 'player',
          demandTag: tag.key,
        ),
      ],
    );
    expect(demandForBill(s, pack)?.creditorId, retiredId);
    final broken = resolvePlayerVote(s, pack, tag.value < 0);
    expect(
      byId(broken, retiredId).trust,
      byId(s, retiredId).trust + t.brokenPromiseTrust,
    );
    expect(broken.log.last.kind, LogKind.favourBroken);

    // A story about a deal with them still makes a headline. Headlines name
    // the player; the retired character is behind the deal it reports.
    s = s.copyWith(
      evidence: [
        Evidence(
          id: 'ev_r',
          kind: LogKind.moneyOffered.name,
          characterId: retiredId,
          severity: 2,
          week: 1,
          tier: 2,
        ),
      ],
      log: [
        ...s.log,
        LogEntry(
          kind: LogKind.moneyOffered,
          week: 1,
          tier: 2,
          characterId: retiredId,
          data: const {'amount': 7},
        ),
        LogEntry(
          kind: LogKind.scandalPublished,
          week: 1,
          tier: 2,
          characterId: retiredId,
          data: const {'evidenceId': 'ev_r', 'severity': 2},
        ),
      ],
    );
    final story = s.log.last;
    final player = byId(s, s.playerId).name.toUpperCase();
    expect(scandalHeadline(s, pack, story), contains(player));
    final ev = scandalEvidence(s, story)!;
    expect(scandalDealEntry(s, ev)!.characterId, retiredId);
    expect(scandalDealAmount(s, pack, ev), 7);
  });

  test('world carries a share of the previous tier\'s progress', () {
    final old = tier1(6).copyWith(
      resources: const Resources(money: 30, publicOpinion: 90, heat: 40),
    );
    var won = reduce(atElection(old), pack, const PlayerAction.holdElection());
    won = won.copyWith(tierScores: [80]);
    final s = reduce(won, pack, const PlayerAction.promote());
    final start = pack.worldStart(2);
    final target = pack.worldTarget(2);
    expect(s.worldStart, start);
    expect(s.worldTarget, target);
    for (final stat in sustainabilityStats) {
      expect(
        s.world[stat],
        closeTo(
          start[stat] + (target[stat] - start[stat]) * t.carryFactor * 0.8,
          1e-9,
        ),
      );
    }
    expect(s.world.jobs, start.jobs);
    expect(s.world.costOfLiving, start.costOfLiving);
    final blend = t.promotionOpinionBlend;
    // atElection set opinion to 100.
    expect(
      s.resources.publicOpinion,
      (blend * 100 + (1 - blend) * t.startOpinion).round(),
    );
    expect(s.resources.heat, 40);
    expect(s.resources.money, t.promotionMoney);
  });

  test('tier-1 save promotes with its past intact', () {
    final json = jsonDecode(
      File('test/fixtures/saves/tier1_week4.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final saved = CareerState.fromJson(json);
    expect(saved.tier, 1);
    expect(saved.week, 4);
    expect(saved.tierScores, isEmpty);
    expect(saved.retiredIds, isEmpty);
    expect(saved.characters.every((x) => x.secretId == null), isTrue);
    expect(saved.ious, isNotEmpty);
    expect(saved.evidence, isNotEmpty);

    var s = saved;
    for (final a in const [
      PlayerAction.startWeek(),
      PlayerAction.toVote(),
      PlayerAction.castVote(true),
      PlayerAction.nextWeek(),
      PlayerAction.holdElection(),
    ]) {
      s = reduce(s, pack, a);
    }
    expect(s.phase, WeekPhase.promotion);
    final before = s;
    s = reduce(s, pack, const PlayerAction.promote());
    expect(s.tier, 2);
    expect(s.ious, before.ious);
    expect(s.evidence, before.evidence);
    expect(s.scandals, before.scandals);
    expect(s.log, before.log);
    expect(s.passedBills, before.passedBills);
    expect(s.failedBills, before.failedBills);
    expect(s.seenEventIds, before.seenEventIds);
    expect(s.meetingsStarted, before.meetingsStarted);
    for (final ch in before.characters) {
      final now = byId(s, ch.id);
      expect(now.name, ch.name);
      expect(now.trust, ch.trust, reason: ch.id);
    }
    expect(s.rivalId, saved.rivalId);
    expect(CareerState.fromJson(jsonDecode(jsonEncode(s.toJson()))), s);
  });

  test('promotion is deterministic', () {
    final a = climb(climb(tier1(9)));
    final b = climb(climb(tier1(9)));
    expect(a, b);
    // The Promote action is promoteCareer.
    final won = reduce(
      atElection(tier1(9)),
      pack,
      const PlayerAction.holdElection(),
    );
    expect(promoteCareer(won, pack), climb(tier1(9)));
  });

  test('promotion draws from its own stream, not the election noise', () {
    // The election reads its noise from rngState without advancing it. Were
    // promotion to draw from rngState too, its first pick (the first fresh
    // councillor) would be fixed by the very draw that gave the noise.
    final pool = [
      for (final a in pack.archetypesFor(2))
        if (a.role == 'councillor') a.id,
    ];
    expect(pool.length, greaterThanOrEqualTo(3));
    var same = 0;
    const n = 200;
    for (var i = 0; i < n; i++) {
      final won = reduce(
        atElection(tier1(1)).copyWith(rngState: i * 0x9E3779B1 + 7),
        pack,
        const PlayerAction.holdElection(),
      );
      expect(won.phase, WeekPhase.promotion);
      final up = promoteCareer(won, pack);
      final first = up.characters.firstWhere(
        (x) =>
            x.role == 'councillor' && !won.characters.any((y) => y.id == x.id),
      );
      final shared = pool[SimRng(won.rngState).nextInt(pool.length)];
      if (first.archetypeId == shared) same++;
    }
    // Independent streams agree about 1 time in pool.length.
    expect(same, lessThan(n ~/ 2));

    // A save made at the promotion screen promotes the same once resumed.
    final won = reduce(
      atElection(tier1(4)),
      pack,
      const PlayerAction.holdElection(),
    );
    final resumed = CareerState.fromJson(jsonDecode(jsonEncode(won.toJson())));
    expect(
      reduce(resumed, pack, const PlayerAction.promote()),
      reduce(won, pack, const PlayerAction.promote()),
    );
  });

  test('winning tier 3 completes the career', () {
    final top = climb(climb(tier1(3)));
    final before = atElection(top);
    final s = reduce(before, pack, const PlayerAction.holdElection());
    expect(s.ending, Ending.completed);
    expect(s.phase, WeekPhase.ended);
    expect(s.finalScore, tierScore(before));
    expect(s.tierScores.length, 2);
    expect(legalActions(s, pack), isEmpty);

    final lost = reduce(
      atElection(top, win: false),
      pack,
      const PlayerAction.holdElection(),
    );
    expect(lost.ending, Ending.votedOut);
  });

  test('a tier-2 term runs weeksFor(2) weeks', () {
    var s = climb(tier1(5));
    for (var w = 1; w <= t.weeksTier2; w++) {
      expect(s.week, w);
      s = reduce(s, pack, const PlayerAction.startWeek());
      s = reduce(s, pack, const PlayerAction.toVote());
      s = reduce(s, pack, const PlayerAction.castVote(true));
      if (s.phase == WeekPhase.ended) return;
      s = reduce(s, pack, const PlayerAction.nextWeek());
    }
    expect(s.phase, WeekPhase.election);
  });

  test('the journalist can be met from tier 2, and only talks', () {
    final one = reduce(tier1(8), pack, const PlayerAction.startWeek());
    expect(
      legalActions(one, pack),
      isNot(contains(PlayerAction.meet(one.journalistId))),
    );
    var s = reduce(climb(tier1(8)), pack, const PlayerAction.startWeek());
    expect(legalActions(s, pack), contains(PlayerAction.meet(s.journalistId)));
    s = reduce(s, pack, PlayerAction.meet(s.journalistId));
    expect(
      legalActions(s, pack).map((a) => (a as MakeMove).move.toJson()['type']),
      unorderedEquals(['appeal', 'rapport', 'probe', 'leave', 'outOfLine']),
    );
  });

  test('election counts only this tier\'s scandals', () {
    final s = climb(tier1(1)).copyWith(
      scandals: const [
        Scandal(evidenceId: 'a', severity: 1, week: 1),
        Scandal(evidenceId: 'b', severity: 1, week: 2),
        Scandal(evidenceId: 'c', severity: 1, week: 1, tier: 2),
      ],
    );
    expect(
      electionResult(s, pack).breakdown['scandals'],
      -t.scandalElectionPenalty,
    );
    expect(electionResult(s, pack).breakdown['party'], 0);
    expect(electionResult(s, pack).breakdown['debate'], 0);

    // Disgrace still adds up the whole career.
    final sure = pack.copyWith(
      tunables: t.copyWith(
        journalistBase: 1,
        journalistMax: 1,
        journalistHeatFloor: 0,
      ),
    );
    final old = s.copyWith(
      scandals: [
        Scandal(evidenceId: 'a', severity: t.disgraceSeverity - 1, week: 1),
      ],
      evidence: const [
        Evidence(id: 'ev9', kind: 'moneyOffered', severity: 1, week: 1),
      ],
      resources: s.resources.copyWith(heat: 80),
    );
    final n = journalistRoll(old, sure);
    expect(n.scandals.last.tier, 2);
    expect(n.ending, Ending.disgraced);
  });

  test('the party term counts at tier 3 only', () {
    final three = climb(climb(tier1(1))).copyWith(partyLoyalty: 80);
    expect(
      electionResult(three, pack).breakdown['party'],
      closeTo(30 * t.partyLoyaltyElectionFactor, 1e-9),
    );
    final two = climb(tier1(1)).copyWith(partyLoyalty: 80);
    expect(electionResult(two, pack).breakdown['party'], 0);
  });

  test(
    'a deal is found in its own tier, not an earlier week of that number',
    () {
      var s = climb(tier1(2));
      final id = s.rivalId;
      s = s.copyWith(
        evidence: const [
          Evidence(
            id: 'ev_t2',
            kind: 'moneyOffered',
            severity: 2,
            week: 2,
            tier: 2,
          ),
        ].map((e) => e.copyWith(characterId: id)).toList(),
        log: [
          ...s.log,
          LogEntry(
            kind: LogKind.moneyOffered,
            week: 2,
            characterId: id,
            data: const {'amount': 5},
          ),
          LogEntry(
            kind: LogKind.moneyOffered,
            week: 2,
            tier: 2,
            characterId: id,
            data: const {'amount': 15},
          ),
        ],
      );
      final deal = scandalDealEntry(s, s.evidence.single)!;
      expect(deal.tier, 2);
      expect(deal.data['amount'], 15);
    },
  );

  test('leans learnt last tier are forgotten; prices and secrets are not', () {
    final old = tier1(3);
    final s = climb(
      old.copyWith(
        knowledge: {
          ...old.knowledge,
          old.rivalId: const Knowledge(
            priceKnown: true,
            fearKnown: true,
            secretKnown: true,
            leanKnownWeek: 1,
          ),
        },
      ),
    );
    expect(
      s.knowledge[old.rivalId],
      const Knowledge(priceKnown: true, fearKnown: true, secretKnown: true),
    );
    expect(s.knowledge.values.every((k) => k.leanKnownWeek == -1), isTrue);
  });

  test('a donor spanning tiers pays through the serving character', () {
    // No returning councillors: the tier-2 donor is a fresh character, who
    // sits after the retired tier-1 one in the cast.
    final spanning = pack.copyWith(
      tunables: t.copyWith(maxReturningDonors: 0),
      donors: [
        for (final d in pack.donors)
          d.id == 'developer_dirty' ? d.copyWith(tiers: const [1, 2]) : d,
      ],
    );
    for (var seed = 0; seed < 10; seed++) {
      final old = tier1(seed);
      final oldDonor = old.characters.firstWhere(
        (x) => x.donorId == 'developer_dirty',
      );
      var s = climb(old, spanning);
      expect(byId(s, oldDonor.id).role, 'retired');
      final serving = s.characters.firstWhere(
        (x) => x.donorId == 'developer_dirty' && x.role == 'donor',
      );
      expect(old.characters.any((x) => x.id == serving.id), isFalse);
      s = reduce(s, spanning, const PlayerAction.startWeek());
      s = reduce(s, spanning, const PlayerAction.fundraise('developer_dirty'));
      expect(s.evidence.last.characterId, serving.id, reason: 'seed $seed');
      expect(s.evidence.last.tier, 2);
      expect(s.ious.last.creditorId, serving.id);
      expect(s.log.last.tier, 2);
    }
  });

  test('a career replays identically through a promotion', () {
    for (var seed = 1; ; seed++) {
      expect(seed, lessThan(200), reason: 'no seed reached tier 2');
      final bot = OpportunistBot();
      final rng = SimRng(seed * 13);
      var s = tier1(seed);
      final actions = <PlayerAction>[];
      // Play into tier 2's second week, or to the end.
      while (s.phase != WeekPhase.ended && !(s.tier == 2 && s.week == 3)) {
        final a = bot.choose(s, pack, rng);
        actions.add(a);
        s = reduce(s, pack, a);
      }
      if (s.tier < 2) continue;
      expect(actions, contains(const PlayerAction.promote()));

      var original = tier1(seed);
      var replay = CareerState.fromJson(
        jsonDecode(jsonEncode(tier1(seed).toJson())) as Map<String, dynamic>,
      );
      for (final (i, a) in actions.indexed) {
        original = reduce(original, pack, a);
        final again = PlayerAction.fromJson(
          jsonDecode(jsonEncode(a.toJson())) as Map<String, dynamic>,
        );
        replay = reduce(replay, pack, again);
        expect(
          jsonEncode(replay.toJson()),
          jsonEncode(original.toJson()),
          reason: 'seed $seed step $i $a',
        );
      }
      expect(replay, s);
      return;
    }
  });
}
