import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/ui/settings/licenses.dart';
import 'package:sustainaville/ui/settings/settings_screen.dart';
import 'package:sustainaville/voice/voice_provider.dart';

void main() {
  testWidgets('the voice toggle saves to the profile and credits are shown', (
    tester,
  ) async {
    final store = MemorySaveStore();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          saveRepositoryProvider.overrideWith(
            (ref) async => SaveRepository(store),
          ),
        ],
        child: const MaterialApp(home: SettingsScreen()),
      ),
    );
    await tester.pumpAndSettle();

    final toggle = find.byKey(const ValueKey('voices-toggle'));
    expect(tester.widget<SwitchListTile>(toggle).value, isTrue);
    expect(find.text(voiceCredits), findsOneWidget);
    expect(voiceCredits, contains('creativecommons.org/licenses/by/4.0'));
    expect(find.text(speechEngineCredits), findsOneWidget);
    expect(speechEngineCredits, contains('Apache'));
    for (final credit in [gemmaNotice, listenModelCredits, liteRtLmCredits]) {
      expect(find.text(credit), findsOneWidget);
    }
    expect(find.text(cmudictCredits), findsOneWidget);
    expect(find.byKey(const ValueKey('licences')), findsOneWidget);

    await tester.tap(toggle);
    await tester.pumpAndSettle();

    expect(tester.widget<SwitchListTile>(toggle).value, isFalse);
    final saved = jsonDecode(store.files['profile.json']!) as Map;
    expect(saved['voicesOn'], isFalse);

    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(
      (jsonDecode(store.files['profile.json']!) as Map)['voicesOn'],
      isTrue,
    );
  });

  testWidgets('the mic toggle sits under the voice toggle and saves', (
    tester,
  ) async {
    final store = MemorySaveStore();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          saveRepositoryProvider.overrideWith(
            (ref) async => SaveRepository(store),
          ),
        ],
        child: const MaterialApp(home: SettingsScreen()),
      ),
    );
    await tester.pumpAndSettle();

    final mic = find.byKey(const ValueKey('mic-toggle'));
    expect(tester.widget<SwitchListTile>(mic).value, isTrue);
    expect(
      tester.getTopLeft(mic).dy,
      greaterThan(
        tester.getTopLeft(find.byKey(const ValueKey('voices-toggle'))).dy,
      ),
    );

    await tester.tap(mic);
    await tester.pumpAndSettle();
    expect(tester.widget<SwitchListTile>(mic).value, isFalse);
    expect((jsonDecode(store.files['profile.json']!) as Map)['micOn'], isFalse);
  });

  test('profiles saved before the mic toggle load with the mic on', () {
    expect(Profile.fromJson(const {'voicesOn': false}).micOn, isTrue);
  });

  testWidgets('a refused microphone shows the mic toggle off; turning it on '
      'forgets the refusal', (tester) async {
    final store = MemorySaveStore();
    await SaveRepository(store)
        .saveProfile(const Profile(micOn: true, micDenied: true));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          saveRepositoryProvider.overrideWith(
            (ref) async => SaveRepository(store),
          ),
        ],
        child: const MaterialApp(home: SettingsScreen()),
      ),
    );
    await tester.pumpAndSettle();
    final mic = find.byKey(const ValueKey('mic-toggle'));
    expect(tester.widget<SwitchListTile>(mic).value, isFalse);
    expect(
      find.textContaining('Microphone access was refused'),
      findsOneWidget,
    );

    await tester.tap(mic);
    await tester.pumpAndSettle();
    expect(tester.widget<SwitchListTile>(mic).value, isTrue);
    final saved = jsonDecode(store.files['profile.json']!) as Map;
    expect(saved['micOn'], isTrue);
    expect(saved['micDenied'], isFalse);
  });

  test('resetProgress clears progress and keeps the device settings', () {
    const played = Profile(
      codexUnlocked: {'heat-pumps'},
      endingsReached: {'completed'},
      careersPlayed: 4,
      titlesReached: {'fixer': 2},
      bestTier: 3,
      voicesOn: false,
      micOn: false,
      micDenied: true,
      modelLoadInProgress: true,
      seenIntros: {'dig'},
    );
    expect(
      resetProgress(played),
      const Profile(
        voicesOn: false,
        micOn: false,
        micDenied: true,
        modelLoadInProgress: true,
      ),
    );
  });

  testWidgets('reset profile asks first, then clears progress and keeps the '
      'voice and mic settings and the career', (tester) async {
    final store = MemorySaveStore();
    final repo = SaveRepository(store);
    await repo.saveProfile(
      const Profile(
        codexUnlocked: {'heat-pumps'},
        careersPlayed: 2,
        titlesReached: {'saint': 1},
        bestTier: 2,
        voicesOn: false,
        micOn: false,
        seenIntros: {'dig'},
      ),
    );
    store.files['career.json'] = '{"kept": true}';
    await tester.pumpWidget(
      ProviderScope(
        overrides: [saveRepositoryProvider.overrideWith((ref) async => repo)],
        child: const MaterialApp(home: SettingsScreen()),
      ),
    );
    await tester.pumpAndSettle();

    final reset = find.byKey(const ValueKey('reset-profile'));
    await tester.ensureVisible(reset);
    await tester.tap(reset);
    await tester.pumpAndSettle();
    expect(
      find.textContaining('titles, Codex entries, unlocked backgrounds'),
      findsOneWidget,
    );

    // Cancelling keeps everything.
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(
      (jsonDecode(store.files['profile.json']!) as Map)['careersPlayed'],
      2,
    );

    await tester.ensureVisible(reset);
    await tester.tap(reset);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();

    final saved = Profile.fromJson(
      jsonDecode(store.files['profile.json']!) as Map<String, dynamic>,
    );
    expect(saved, const Profile(voicesOn: false, micOn: false));
    expect(store.files['career.json'], '{"kept": true}');
  });
}
