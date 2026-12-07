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
}
