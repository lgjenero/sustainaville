import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import '../sim/fixture.dart';
import 'career_notifier_test.dart' show makeContainer;
import 'tiers.dart';

/// A profile as M3 saved it: schemaVersion 1, none of the M4 fields.
const m3Profile =
    '{"schemaVersion":1,"codexUnlocked":["carbon-tax","heat-pumps"],'
    '"endingsReached":["completed","votedOut"],"careersPlayed":4,'
    '"voicesOn":false,"micOn":true,"micDenied":false,'
    '"modelLoadInProgress":false,"seenIntros":["dig","debate"]}';

void main() {
  final pack = loadFixturePack();
  final base = generateCareer(content: pack, seed: 1);

  test('a new profile is already at schema 2', () {
    expect(const Profile().schemaVersion, 2);
    expect(migrateProfile(const Profile()), const Profile());
  });

  test('m3 profile migrates without losing unlocks', () async {
    final store = MemorySaveStore()..files['profile.json'] = m3Profile;
    final loaded = await SaveRepository(store).loadProfile();
    expect(loaded.schemaVersion, 1, reason: 'old JSON must not look migrated');

    final p = migrateProfile(loaded);
    expect(p.schemaVersion, 2);
    expect(p.bestTier, 3);
    expect(p.titlesReached, {'votedOut': 1});
    expect(p.endingsReached, {'completed', 'votedOut'});
    expect(p.codexUnlocked, {'carbon-tax', 'heat-pumps'});
    expect(p.careersPlayed, 4);
    expect(p.voicesOn, isFalse);
    expect(p.seenIntros, {'dig', 'debate'});
    // Migrating twice changes nothing.
    expect(migrateProfile(p), p);

    // The provider hands out the migrated profile.
    final c = makeContainer(store);
    addTearDown(c.dispose);
    expect(await c.read(profileProvider.future), p);
  });

  test('a profile saved without schemaVersion is migrated too', () async {
    final store = MemorySaveStore()
      ..files['profile.json'] =
          '{"codexUnlocked":[],"endingsReached":["promoted","disgraced"],'
          '"careersPlayed":2}';
    final loaded = await SaveRepository(store).loadProfile();
    expect(loaded.schemaVersion, 1);
    final p = migrateProfile(loaded);
    expect(p.schemaVersion, 2);
    expect(p.bestTier, 2);
    expect(p.titlesReached, {'disgraced': 1});
  });

  test('an m3 career in progress counts toward bestTier on migration', () {
    const m3 = Profile(schemaVersion: 1);
    final tier2 = base.copyWith(tier: 2);
    expect(migrateProfile(m3, inProgress: tier2).bestTier, 2);
    expect(migrateProfile(m3, inProgress: base).bestTier, 1);
    expect(
      migrateProfile(
        const Profile(schemaVersion: 1, endingsReached: {'completed'}),
        inProgress: tier2,
      ).bestTier,
      3,
    );
    // A schema-2 profile counted its promotions already: a lower bestTier
    // with a career in progress is a reset, and stays.
    expect(migrateProfile(const Profile(), inProgress: tier2).bestTier, 1);
  });

  test('the provider saves the migration, career in progress included, '
      'once', () async {
    final store = MemorySaveStore()
      ..files['profile.json'] = '{"schemaVersion":1,"endingsReached":[]}';
    await SaveRepository(store).saveCareer(base.copyWith(tier: 2));
    final c = makeContainer(store);
    addTearDown(c.dispose);
    expect((await c.read(profileProvider.future)).bestTier, 2);
    final saved = await SaveRepository(store).loadProfile();
    expect(saved.schemaVersion, 2);
    expect(saved.bestTier, 2);

    // A reset after that keeps bestTier at 1 across a restart.
    await c.read(profileProvider.notifier).reset();
    final again = makeContainer(store);
    addTearDown(again.dispose);
    expect((await again.read(profileProvider.future)).bestTier, 1);
  });

  test('a migrated profile round-trips as schema 2', () async {
    final repo = SaveRepository(MemorySaveStore());
    const p = Profile(titlesReached: {'fixer': 2}, bestTier: 3);
    await repo.saveProfile(p);
    final again = await repo.loadProfile();
    expect(again, p);
    expect(migrateProfile(again), p);
  });

  test('bestTier recorded at promotion', () async {
    expect(
      recordPromotion(const Profile(), base.copyWith(tier: 2)).bestTier,
      2,
    );
    expect(
      recordPromotion(
        const Profile(bestTier: 3),
        base.copyWith(tier: 2),
      ).bestTier,
      3,
    );

    // Through the notifier: promoted to tier 2, then abandoned.
    final store = MemorySaveStore();
    await SaveRepository(store).saveCareer(atElection(base, pack));
    final c = makeContainer(store);
    addTearDown(c.dispose);
    await c.read(careerProvider.future);
    final n = c.read(careerProvider.notifier);
    await n.dispatch(const PlayerAction.holdElection());
    expect((await c.read(profileProvider.future)).bestTier, 1);
    await n.dispatch(const PlayerAction.promote());
    expect(c.read(careerProvider).requireValue!.tier, 2);
    await n.abandon();
    expect((await c.read(profileProvider.future)).bestTier, 2);
    expect(
      (await SaveRepository(store).loadProfile()).bestTier,
      2,
      reason: 'saved, not just in memory',
    );
  });

  test('recordEnding counts titles', () {
    final t = pack.tunables;
    final fixer = base.copyWith(
      tier: 3,
      phase: WeekPhase.ended,
      ending: Ending.completed,
      finalScore: t.careerWinScore.toDouble(),
      evidence: [
        for (var i = 0; i <= t.cleanEvidenceMax; i++)
          Evidence(id: 'ev$i', kind: 'moneyOffered', severity: 1, week: 1),
      ],
      codexUnlocked: ['carbon-tax'],
    );
    var p = recordEnding(const Profile(), fixer, pack);
    p = recordEnding(p, fixer.copyWith(codexUnlocked: ['heat-pumps']), pack);
    expect(p.titlesReached, {'fixer': 2});
    expect(p.careersPlayed, 2);
    expect(p.bestTier, 3);
    expect(p.codexUnlocked, {'carbon-tax', 'heat-pumps'});
    expect(p.endingsReached, {'completed'});
  });
}
