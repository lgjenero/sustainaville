import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/game/unlocks.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/rules/ending.dart';

import '../helpers/career_helpers.dart';
import '../helpers/scripted_career.dart';

ProviderContainer _container(MemorySaveStore store) => ProviderContainer(
  overrides: [
    contentPackProvider.overrideWith((ref) async => pack),
    saveRepositoryProvider.overrideWith((ref) async => SaveRepository(store)),
  ],
);

void main() {
  final activist = pack.background('activist');
  final lawyer = pack.background('lawyer');
  final journalist = pack.background('journalist');
  final heir = pack.background('businessHeir');

  test('the start background is always unlocked', () {
    expect(backgroundUnlocked(activist, const Profile()), isTrue);
  });

  test('a tier background unlocks once the best tier reaches it', () {
    expect(backgroundUnlocked(lawyer, const Profile()), isFalse);
    expect(backgroundUnlocked(lawyer, const Profile(bestTier: 2)), isTrue);
    expect(backgroundUnlocked(journalist, const Profile(bestTier: 2)), isFalse);
    expect(backgroundUnlocked(journalist, const Profile(bestTier: 3)), isTrue);
  });

  test('a tier unlock without a tier stays locked', () {
    final broken = lawyer.copyWith(
      unlock: const BackgroundUnlock(kind: 'tier'),
    );
    expect(backgroundUnlocked(broken, const Profile(bestTier: 3)), isFalse);
  });

  test('a title background unlocks once any of its titles is reached', () {
    expect(backgroundUnlocked(heir, const Profile()), isFalse);
    expect(
      backgroundUnlocked(heir, const Profile(titlesReached: {'saint': 4})),
      isFalse,
    );
    expect(
      backgroundUnlocked(heir, const Profile(titlesReached: {'fixer': 0})),
      isFalse,
    );
    expect(
      backgroundUnlocked(heir, const Profile(titlesReached: {'fixer': 1})),
      isTrue,
    );
    expect(
      backgroundUnlocked(heir, const Profile(titlesReached: {'kingmaker': 2})),
      isTrue,
    );
  });

  test('newlyUnlocked lists what the second profile opens', () {
    const before = Profile(bestTier: 2);
    const after = Profile(bestTier: 3, titlesReached: {'fixer': 1});
    expect(
      newlyUnlocked(before, after, pack).map((b) => b.id),
      unorderedEquals(['journalist', 'businessHeir']),
    );
    expect(newlyUnlocked(after, after, pack), isEmpty);
  });

  test('ending counted once across a restart', () async {
    final store = MemorySaveStore();
    final c1 = _container(store);
    await c1.read(careerProvider.future);
    final n = c1.read(careerProvider.notifier);
    await n.newCareer(seed: 3);
    while (c1.read(careerProvider).requireValue!.ending == null) {
      await n.dispatch(scriptedAction(c1.read(careerProvider).requireValue!));
    }
    final ended = c1.read(careerProvider).requireValue!;
    final title = careerEndingTitle(ended, pack)!;
    final saved = await c1.read(profileProvider.future);
    expect(saved.titlesReached[title.name], 1);
    expect(n.profileBeforeEnding, isNotNull);
    expect(n.profileBeforeEnding!.titlesReached[title.name], isNull);
    c1.dispose();

    final c2 = _container(store);
    addTearDown(c2.dispose);
    expect(await c2.read(careerProvider.future), isNull);
    expect(await c2.read(profileProvider.future), saved);
    expect(c2.read(careerProvider.notifier).profileBeforeEnding, isNull);
  });

  test(
    'profileBeforeEnding is cleared by a new career and by abandon',
    () async {
      final c = _container(MemorySaveStore());
      addTearDown(c.dispose);
      await c.read(careerProvider.future);
      final n = c.read(careerProvider.notifier);
      Future<void> playToEnd() async {
        await n.newCareer(seed: 3);
        while (c.read(careerProvider).requireValue!.ending == null) {
          await n.dispatch(
            scriptedAction(c.read(careerProvider).requireValue!),
          );
        }
        expect(n.profileBeforeEnding, isNotNull);
      }

      await playToEnd();
      await n.newCareer(seed: 4);
      expect(n.profileBeforeEnding, isNull);

      await playToEnd();
      await n.abandon();
      expect(n.profileBeforeEnding, isNull);
    },
  );
}
