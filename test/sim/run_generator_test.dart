import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import 'fixture.dart';

void main() {
  final pack = loadFixturePack();

  test('LogKind names match logKindNames', () {
    expect(LogKind.values.map((e) => e.name).toList(), logKindNames);
  });

  test('same seed same career', () {
    expect(
      generateCareer(content: pack, seed: 7),
      generateCareer(content: pack, seed: 7),
    );
  });

  test('different seeds differ in cast', () {
    final casts = {
      for (var s = 1; s <= 10; s++)
        generateCareer(content: pack, seed: s).characters
            .map((c) => '${c.archetypeId}:${c.name}:${c.fear}')
            .join('|'),
    };
    expect(casts.length, greaterThan(1));
  });

  test('initial state', () {
    final s = generateCareer(content: pack, seed: 3);
    final t = pack.tunables;
    expect(s.week, 1);
    expect(s.phase, WeekPhase.briefing);
    expect(s.actionsLeft, t.actionsPerWeek);
    expect(s.resources.money, t.startMoney);
    expect(s.resources.publicOpinion, t.startOpinion);
    expect(s.resources.heat, 0);
    expect(s.world, pack.worldStart(1));
    expect(s.worldStart, pack.worldStart(1));
    expect(s.worldTarget, pack.worldTarget(1));
    expect(s.billSchedule, [
      'player',
      'rival',
      'crisisOrPlayer',
      'sited',
      'rival',
    ]);
    expect(s.billSchedule.length, t.weeksTier1);
    expect(s.currentBill, isNull);
    expect(s.schemaVersion, 1);
    expect(s.backgroundId, 'activist');
    expect(s.knowledge.keys.toSet(), s.characters.map((c) => c.id).toSet());
    expect(
      s.knowledge.values.every(
        (k) => !k.priceKnown && !k.fearKnown && k.leanKnownWeek == -1,
      ),
      isTrue,
    );
    expect(s.characters.map((c) => c.id).toSet().length, s.characters.length);
  });

  test('council has 5 voters including player and rival', () {
    for (var seed = 0; seed < 20; seed++) {
      final s = generateCareer(content: pack, seed: seed);
      final voters = s.characters.where((c) => c.role == 'councillor').toList();
      expect(voters.length, 4);
      expect(voters.map((c) => c.archetypeId).toSet().length, 4);
      expect(s.characters.where((c) => c.id == s.playerId).length, 1);
      final rival = s.characters.firstWhere((c) => c.id == s.rivalId);
      expect(voters, contains(rival));
      expect(s.characters.firstWhere((c) => c.id == s.chiefId).role, 'chief');
      expect(
        s.characters.firstWhere((c) => c.id == s.journalistId).role,
        'journalist',
      );
      expect(
        s.characters.where((c) => c.role == 'donor').length,
        pack.donorsFor(1).length.clamp(0, pack.tunables.donorsPerTier),
      );
    }
  });

  test('a career draws donorsPerTier donors and can ask only them', () {
    final base = pack.donors.firstWhere((d) => d.tiers.contains(1));
    final big = pack.copyWith(
      donors: [
        ...pack.donors,
        for (var i = 0; i < 10; i++) base.copyWith(id: 'extra_$i'),
      ],
    );
    final pool = {for (final d in big.donorsFor(1)) d.id};
    expect(pool.length, greaterThan(big.tunables.donorsPerTier));
    final drawn = <String>{};
    for (var seed = 0; seed < 20; seed++) {
      final s = generateCareer(content: big, seed: seed);
      final ids = [
        for (final c in s.characters)
          if (c.role == 'donor') c.donorId!,
      ];
      expect(ids.length, big.tunables.donorsPerTier);
      expect(ids.toSet().length, ids.length);
      expect(pool, containsAll(ids));
      drawn.addAll(ids);
      final w = reduce(s, big, const PlayerAction.startWeek());
      expect(
        legalActions(w, big).whereType<Fundraise>().map((a) => a.donorId),
        unorderedEquals(ids),
      );
    }
    // Different careers meet different donors.
    expect(drawn.length, greaterThan(big.tunables.donorsPerTier));
  });

  test('a journalist with no prices is drawn with none', () {
    final bare = pack.copyWith(
      archetypes: [
        for (final a in pack.archetypes)
          a.role == 'journalist' ? a.copyWith(prices: const []) : a,
      ],
    );
    for (var seed = 0; seed < 10; seed++) {
      final s = generateCareer(content: bare, seed: seed);
      final j = s.characters.firstWhere((c) => c.id == s.journalistId);
      expect(j.price, const PriceDef(kind: 'none'));
    }
  });

  test("every character's price comes from its archetype", () {
    final s = generateCareer(content: pack, seed: 11);
    for (final c in s.characters.where((c) => c.id != s.playerId)) {
      final a = pack.archetype(c.archetypeId);
      expect(a.prices, contains(c.price));
      expect(a.fears, contains(c.fear));
      final entry = a.namePool.firstWhere((n) => n.name == c.name);
      expect(c.voice, entry.voice, reason: 'the voice comes with the name');
      expect(a.bioPool, contains(c.bio));
      expect(c.agenda, a.agenda);
      expect(c.patienceMax, a.patience);
      expect(c.incorruptible, a.incorruptible);
    }
  });

  test('rngState reflects draws', () {
    expect(generateCareer(content: pack, seed: 5).rngState, isNot(5));
  });

  test('every Move case round-trips through JSON', () {
    const moves = <Move>[
      Move.appeal(),
      Move.rapport(),
      Move.probe(),
      Move.cutClause('x'),
      Move.addClause('y'),
      Move.offerRider('r'),
      Move.promiseFavour(),
      Move.callInFavour('iou1'),
      Move.offerMoney('small'),
      Move.askSupport(),
      Move.leave(),
      Move.outOfLine(),
    ];
    expect(moves.length, 12);
    for (final m in moves) {
      expect(Move.fromJson(m.toJson()), m);
      expect(Move.fromJson(jsonDecode(jsonEncode(m.toJson()))), m);
    }
  });

  test('career JSON round-trips', () {
    const bill = Bill(
      id: 'b1',
      templateId: 'bill_a',
      title: 'A bill',
      sponsor: 'player',
      clauseIds: ['k1', 'k2'],
      riderClauseIds: ['rider_park'],
      publicSupport: 55,
      leanShift: {'c1': 10},
      priceMetFor: {'c2'},
    );
    final s = generateCareer(content: pack, seed: 42).copyWith(
      currentBill: bill,
      passedBills: [bill],
      failedBills: [bill],
      ious: [
        const Iou(
          id: 'i1',
          creditorId: 'c1',
          debtorId: 'player',
          demandTag: 'green',
        ),
      ],
      evidence: [
        const Evidence(
          id: 'e1',
          kind: 'moneyOffered',
          characterId: 'c1',
          severity: 2,
          week: 1,
        ),
      ],
      scandals: [const Scandal(evidenceId: 'e1', severity: 2, week: 2)],
      endorsements: {'c1'},
      playerVote: {'b1': true},
      log: [
        const LogEntry(
          kind: LogKind.billPassed,
          week: 1,
          billId: 'b1',
          data: {'yes': 3, 'note': 'x', 'flag': true, 'none': null},
        ),
      ],
      meeting: const MeetingState(
        characterId: 'c1',
        exchanges: 1,
        patience: 3,
        movesUsed: {'cutClause'},
        transcript: [
          Exchange(
            move: Move.cutClause('x'),
            outcomeKey: 'cut_pleased',
            line: 'Fine.',
            deltas: {'lean': 10},
          ),
        ],
      ),
      lastMeeting: const MeetingState(
        characterId: 'c2',
        exchanges: 2,
        patience: 0,
        probedOnce: true,
        transcript: [
          Exchange(
            move: Move.leave(),
            outcomeKey: 'patience_out',
            line: 'Enough.',
          ),
        ],
      ),
      ending: Ending.promoted,
      finalScore: 1.5,
      codexUnlocked: ['a'],
    );
    expect(CareerState.fromJson(s.toJson()), s);
    expect(CareerState.fromJson(jsonDecode(jsonEncode(s.toJson()))), s);
  });
}
