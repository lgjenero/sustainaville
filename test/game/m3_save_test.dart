// An M3 player mid-career at the Regional Assembly updates to M4.
//
// The fixture in test/fixtures/saves/m3_tier2 is an M3 save: a schema-1
// profile that has ended no career, and a tier-2 career at week 2. The
// career was built by the M3 code (b52847d) from the M3 assets: seed 23,
// won at tier 1, promoted, one week played. M3 put every donor of a tier's
// pool in the career; M4 draws a sample, and the pool has grown.
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/ui/new_career/new_career_screen.dart';

import '../helpers/career_helpers.dart' show settle;

const _dir = 'test/fixtures/saves/m3_tier2';

final ContentPack _assets = parseContent({
  for (final f in contentFileNames)
    '$f.json': File('assets/content/$f.json').readAsStringSync(),
});

MemorySaveStore _m3Store() => MemorySaveStore()
  ..files[SaveRepository.profileFile] = File('$_dir/profile.json')
      .readAsStringSync()
  ..files[SaveRepository.careerFile] = File('$_dir/career.json')
      .readAsStringSync();

void main() {
  test('the fixture is an M3 tier-2 save', () {
    final store = _m3Store();
    final profile = jsonDecode(store.files[SaveRepository.profileFile]!) as Map;
    expect(profile['schemaVersion'], 1);
    expect(profile['endingsReached'], isEmpty);
    expect(profile.containsKey('bestTier'), isFalse);
    final career = jsonDecode(store.files[SaveRepository.careerFile]!) as Map;
    expect(career['tier'], 2);
  });

  testWidgets('an M3 career in progress at tier 2 opens the lawyer once the '
      'app loads', (tester) async {
    final store = _m3Store();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          contentPackProvider.overrideWith((ref) async => _assets),
          saveRepositoryProvider.overrideWith(
            (ref) async => SaveRepository(store),
          ),
        ],
        child: const MaterialApp(home: NewCareerScreen()),
      ),
    );
    await settle(tester);

    expect(find.text('Start as Lawyer'), findsOneWidget);
    expect(find.text('Locked: Reach the Regional Assembly'), findsNothing);
    // Saved, so starting a new career (which replaces this one) keeps it.
    final saved = await SaveRepository(store).loadProfile();
    expect(saved.bestTier, 2);
    expect(saved.schemaVersion, 2);
  });

  test('a new career started before the profile is read still counts the '
      'M3 career it replaces', () async {
    final store = _m3Store();
    final c = ProviderContainer(
      overrides: [
        contentPackProvider.overrideWith((ref) async => _assets),
        saveRepositoryProvider.overrideWith(
          (ref) async => SaveRepository(store),
        ),
      ],
    );
    addTearDown(c.dispose);
    await c.read(careerProvider.notifier).newCareer(seed: 1);
    expect(c.read(careerProvider).requireValue!.tier, 1);
    expect((await c.read(profileProvider.future)).bestTier, 2);
    expect((await SaveRepository(store).loadProfile()).bestTier, 2);
  });

  test('an M3 tier-2 career offers fundraise for exactly its own donors', () {
    final store = _m3Store();
    final saved = CareerState.fromJson(
      jsonDecode(store.files[SaveRepository.careerFile]!)
          as Map<String, dynamic>,
    );
    final own = {
      for (final ch in saved.characters)
        if (ch.role == 'donor') ch.donorId!,
    };
    expect(own, hasLength(6));
    // The M4 pool is bigger than what the M3 career drew.
    expect(_assets.donorsFor(2).length, greaterThan(own.length));

    expect(careerDonorIds(saved, _assets).toSet(), own);
    final s = reduce(saved, _assets, const PlayerAction.startWeek());
    final fundraised = {
      for (final a in legalActions(s, _assets))
        if (a is Fundraise) a.donorId,
    };
    expect(fundraised, own.difference(s.donorsTapped.toSet()));
    expect(fundraised, own);
  });
}
