import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';

import '../sim/fixture.dart';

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
}
