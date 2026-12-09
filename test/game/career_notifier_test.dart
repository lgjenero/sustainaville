import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/dialogue_store.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/draft.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import '../sim/fixture.dart';
import 'tiers.dart';

ProviderContainer makeContainer(MemorySaveStore store) {
  final pack = loadFixturePack();
  return ProviderContainer(
    overrides: [
      contentPackProvider.overrideWith((ref) async => pack),
      saveRepositoryProvider.overrideWith((ref) async => SaveRepository(store)),
    ],
  );
}

void main() {
  test('resume mid-meeting restores identical state', () async {
    final store = MemorySaveStore();
    final pack = loadFixturePack();
    final c1 = makeContainer(store);
    await c1.read(careerProvider.future);
    final n = c1.read(careerProvider.notifier);
    await n.newCareer(seed: 3);
    await n.dispatch(const PlayerAction.startWeek());
    final target = legalActions(
      c1.read(careerProvider).requireValue!,
      pack,
    ).whereType<Meet>().first;
    await n.dispatch(target);
    var moves = 0;
    while (moves < 2) {
      final s = c1.read(careerProvider).requireValue!;
      final a = legalActions(
        s,
        pack,
      ).firstWhere((a) => reduce(s, pack, a).phase == WeekPhase.meeting);
      await n.dispatch(a);
      moves++;
    }
    final before = c1.read(careerProvider).requireValue!;
    expect(before.phase, WeekPhase.meeting);
    c1.dispose();

    final c2 = makeContainer(store);
    addTearDown(c2.dispose);
    expect(await c2.read(careerProvider.future), before);
  });

  test('ending merges codex into profile and clears career', () async {
    final store = MemorySaveStore();
    final pack = loadFixturePack();
    final c = makeContainer(store);
    addTearDown(c.dispose);
    await c.read(careerProvider.future);
    final n = c.read(careerProvider.notifier);
    await n.newCareer(seed: 11);
    var steps = 0;
    while (c.read(careerProvider).requireValue!.ending == null) {
      if (++steps > 500) fail('career did not end within 500 steps');
      final s = c.read(careerProvider).requireValue!;
      final acts = legalActions(s, pack);
      // Prefer progressing actions to finish quickly.
      final a = acts.firstWhere(
        (a) =>
            a is ToVote ||
            a is CastVote ||
            a is NextWeek ||
            a is HoldElection ||
            a is StartWeek,
        orElse: () => acts.first,
      );
      await n.dispatch(a);
    }
    final end = c.read(careerProvider).requireValue!;
    final profile = await c.read(profileProvider.future);
    expect(profile.careersPlayed, 1);
    expect(profile.endingsReached, {end.ending!.name});
    expect(profile.codexUnlocked, end.codexUnlocked.toSet());
    expect(store.files.containsKey('career.json'), isFalse);
    expect(store.files.containsKey('profile.json'), isTrue);
  });

  test('concurrent dispatches apply in order', () async {
    final store = MemorySaveStore();
    final pack = loadFixturePack();
    final c = makeContainer(store);
    addTearDown(c.dispose);
    await c.read(careerProvider.future);
    final n = c.read(careerProvider.notifier);
    await n.newCareer(seed: 5);
    final start = c.read(careerProvider).requireValue!;
    final afterStart = reduce(start, pack, const PlayerAction.startWeek());
    final meet = legalActions(afterStart, pack).whereType<Meet>().first;
    final expected = reduce(afterStart, pack, meet);

    final f1 = n.dispatch(const PlayerAction.startWeek());
    final f2 = n.dispatch(meet);
    await Future.wait([f1, f2]);

    expect(c.read(careerProvider).requireValue, expected);
    final saved = await SaveRepository(store).loadCareer();
    expect(saved, expected);
  });

  test('dispatch after ending throws and does not touch profile', () async {
    final store = MemorySaveStore();
    final pack = loadFixturePack();
    final c = makeContainer(store);
    addTearDown(c.dispose);
    await c.read(careerProvider.future);
    final n = c.read(careerProvider.notifier);
    await n.newCareer(seed: 11);
    var steps = 0;
    while (c.read(careerProvider).requireValue!.ending == null) {
      if (++steps > 500) fail('career did not end within 500 steps');
      final s = c.read(careerProvider).requireValue!;
      final acts = legalActions(s, pack);
      await n.dispatch(
        acts.firstWhere(
          (a) =>
              a is ToVote ||
              a is CastVote ||
              a is NextWeek ||
              a is HoldElection ||
              a is StartWeek,
          orElse: () => acts.first,
        ),
      );
    }
    final profileBefore = await c.read(profileProvider.future);
    expect(profileBefore.careersPlayed, 1);
    await expectLater(
      n.dispatch(const PlayerAction.startWeek()),
      throwsA(isA<StateError>()),
    );
    expect((await c.read(profileProvider.future)).careersPlayed, 1);
    expect(store.files.containsKey('career.json'), isFalse);
  });

  test('abandon clears the career', () async {
    final store = MemorySaveStore();
    final c = makeContainer(store);
    addTearDown(c.dispose);
    await c.read(careerProvider.future);
    final n = c.read(careerProvider.notifier);
    await n.newCareer(seed: 1);
    expect(store.files.containsKey('career.json'), isTrue);
    await n.abandon();
    expect(c.read(careerProvider).requireValue, isNull);
    expect(store.files.containsKey('career.json'), isFalse);
  });

  test('promotion autosaves and resumes in tier 2', () async {
    final store = MemorySaveStore();
    final pack = loadFixturePack();
    final repo = SaveRepository(store);
    await repo.saveCareer(
      atElection(generateCareer(content: pack, seed: 3), pack),
    );
    final c1 = makeContainer(store);
    await c1.read(careerProvider.future);
    final n = c1.read(careerProvider.notifier);

    await n.dispatch(const PlayerAction.holdElection());
    final won = c1.read(careerProvider).requireValue!;
    expect(won.phase, WeekPhase.promotion);
    expect(await repo.loadCareer(), won);

    await n.dispatch(const PlayerAction.promote());
    final promoted = c1.read(careerProvider).requireValue!;
    expect(promoted.tier, 2);
    expect(promoted.phase, WeekPhase.briefing);
    expect(await repo.loadCareer(), promoted);
    c1.dispose();

    final c2 = makeContainer(store);
    addTearDown(c2.dispose);
    expect(await c2.read(careerProvider.future), promoted);
    await c2
        .read(careerProvider.notifier)
        .dispatch(const PlayerAction.startWeek());
    expect(c2.read(careerProvider).requireValue!.phase, WeekPhase.actions);
  });

  test('dig, draft and debate go through the queue and are saved', () async {
    final store = MemorySaveStore();
    final pack = loadFixturePack();
    final repo = SaveRepository(store);
    var s = reduce(
      climb(generateCareer(content: pack, seed: 3), pack),
      pack,
      const PlayerAction.startWeek(),
    );
    s = s.copyWith(
      resources: s.resources.copyWith(money: 100),
      currentBill: s.currentBill!.copyWith(sponsor: 'player'),
    );
    await repo.saveCareer(s);
    final c = makeContainer(store);
    addTearDown(c.dispose);
    await c.read(careerProvider.future);
    final n = c.read(careerProvider.notifier);

    final dig = legalActions(s, pack).whereType<Dig>().first;
    var drafted = [
      for (final id in draftable(s, pack))
        if (!s.currentBill!.clauseIds.contains(id)) id,
      ...s.currentBill!.clauseIds,
    ].take(s.currentBill!.clauseIds.length).toList();
    // A bill already holding its whole pool can only be redrafted shorter.
    if (!validDraft(s, pack, drafted)) {
      drafted = s.currentBill!.clauseIds.sublist(1);
    }
    expect(validDraft(s, pack, drafted), isTrue);
    final expected = reduce(
      reduce(s, pack, dig),
      pack,
      PlayerAction.draft(drafted),
    );
    await Future.wait([
      n.dispatch(dig),
      n.dispatch(PlayerAction.draft(drafted)),
    ]);
    expect(c.read(careerProvider).requireValue, expected);
    expect(await repo.loadCareer(), expected);

    final debate = inDebate(pack);
    await repo.saveCareer(debate);
    c.invalidate(careerProvider);
    await c.read(careerProvider.future);
    await n.dispatch(const PlayerAction.debate(DebateMove.promise));
    final answered = reduce(
      debate,
      pack,
      const PlayerAction.debate(DebateMove.promise),
    );
    expect(await repo.loadCareer(), answered);
  });

  test('promotion drops the bios of characters whose role changed', () async {
    final store = MemorySaveStore();
    final pack = loadFixturePack();
    final repo = SaveRepository(store);
    final before = atElection(generateCareer(content: pack, seed: 3), pack);
    await repo.saveCareer(before);
    await repo.saveDialogue(
      DialogueStore({
        for (final ch in before.characters) bioKey(ch.id): 'Old ${ch.id}',
        'm0:0': 'kept',
      }),
    );
    final c = makeContainer(store);
    addTearDown(c.dispose);
    await c.read(careerProvider.future);
    final n = c.read(careerProvider.notifier);
    await n.dispatch(const PlayerAction.holdElection());
    await n.dispatch(const PlayerAction.promote());
    final after = c.read(careerProvider).requireValue!;

    final changed = rerolledBioKeys(before, after).toSet();
    expect(changed, isNotEmpty);
    final store1 = c.read(dialogueProvider).requireValue;
    final saved = (await repo.loadDialogue()).lines;
    for (final ch in before.characters) {
      final was = before.characters.firstWhere((x) => x.id == ch.id);
      final now = after.characters.firstWhere((x) => x.id == ch.id);
      final rerolled =
          was.role != now.role || was.archetypeId != now.archetypeId;
      expect(changed.contains(bioKey(ch.id)), rerolled, reason: ch.id);
      expect(store1[bioKey(ch.id)], rerolled ? isNull : 'Old ${ch.id}');
      expect(saved[bioKey(ch.id)], rerolled ? isNull : 'Old ${ch.id}');
    }
    // A returning donor and a retired councillor both lose theirs.
    expect(
      after.characters.where(
        (x) => changed.contains(bioKey(x.id)) && x.role == 'donor',
      ),
      isNotEmpty,
    );
    expect(
      after.characters.where(
        (x) => changed.contains(bioKey(x.id)) && x.role == 'retired',
      ),
      isNotEmpty,
    );
    expect(saved['m0:0'], 'kept');
  });

  test('intro shows once per system', () async {
    final pack = loadFixturePack();
    final tier1 = generateCareer(content: pack, seed: 3);
    final tier2 = climb(tier1, pack);
    final tier3 = climb(tier2, pack);
    expect(introUnlockTier.keys, introSystems);
    expect(introsDue(tier1, const Profile()), isEmpty);
    expect(introsDue(tier2, const Profile()), [
      'dig',
      'journalist',
      'draft',
      'factions',
    ]);

    final store = MemorySaveStore();
    final c = makeContainer(store);
    addTearDown(c.dispose);
    final profile = c.read(profileProvider.notifier);
    await profile.markIntrosSeen(
      introsDue(tier2, await c.read(profileProvider.future)),
    );
    var p = await c.read(profileProvider.future);
    expect(introsDue(tier2, p), isEmpty);
    expect(introsUnlocked(2), ['dig', 'journalist', 'draft', 'factions']);
    expect(introsDue(tier3, p), ['whip', 'media', 'debate']);

    await profile.markIntrosSeen(introsDue(tier3, p));
    p = await c.read(profileProvider.future);
    expect(introsDue(tier3, p), isEmpty);
    expect(p.seenIntros, introSystems.toSet());
    // Saved across careers: the next climb gets reminders, not cards.
    final again = makeContainer(store);
    addTearDown(again.dispose);
    final reloaded = await again.read(profileProvider.future);
    expect(introsDue(tier2, reloaded), isEmpty);
    expect(introsDue(tier3, reloaded), isEmpty);
  });
}
