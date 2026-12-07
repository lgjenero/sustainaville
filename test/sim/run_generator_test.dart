import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/model/career.dart';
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
    expect(s.world, pack.tier1Start);
    expect(s.worldStart, pack.tier1Start);
    expect(s.worldTarget, pack.tier1Target);
    expect(s.billSchedule, ['player', 'rival', 'crisisOrPlayer', 'player']);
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
        pack.donors.length,
      );
    }
  });

  test("every character's price comes from its archetype", () {
    final s = generateCareer(content: pack, seed: 11);
    for (final c in s.characters.where((c) => c.id != s.playerId)) {
      final a = pack.archetype(c.archetypeId);
      expect(a.prices, contains(c.price));
      expect(a.fears, contains(c.fear));
      expect(a.namePool, contains(c.name));
      expect(a.bioPool, contains(c.bio));
      expect(c.agenda, a.agenda);
      expect(c.patienceMax, a.patience);
      expect(c.incorruptible, a.incorruptible);
    }
  });

  test('rngState reflects draws', () {
    expect(generateCareer(content: pack, seed: 5).rngState, isNot(5));
  });

  test('career JSON round-trips', () {
    final s = generateCareer(content: pack, seed: 42).copyWith(
      endorsements: {'c1'},
      meeting: const MeetingState(
        characterId: 'c1',
        exchanges: 0,
        patience: 3,
        movesUsed: {'probe'},
      ),
    );
    expect(CareerState.fromJson(s.toJson()), s);
    expect(CareerState.fromJson(jsonDecode(jsonEncode(s.toJson()))), s);
  });
}
