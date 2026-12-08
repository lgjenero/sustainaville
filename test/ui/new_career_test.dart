import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/ui/new_career/new_career_screen.dart';

import '../helpers/career_helpers.dart';

Future<MemorySaveStore> _withProfile(Profile p) async {
  final store = MemorySaveStore();
  await SaveRepository(store).saveProfile(p);
  return store;
}

void main() {
  testWidgets('a new profile sees every background, with only the activist '
      'open', (tester) async {
    await tester.pumpWidget(
      harness(await _withProfile(const Profile()), const NewCareerScreen()),
    );
    await settle(tester);

    for (final b in pack.backgrounds) {
      expect(find.text(b.title), findsOneWidget, reason: b.id);
      expect(find.text(b.blurb), findsOneWidget, reason: b.id);
      expect(find.text('Perk: ${b.perk}'), findsOneWidget, reason: b.id);
      expect(find.text('Flaw: ${b.flaw}'), findsOneWidget, reason: b.id);
    }
    expect(find.text('Start as Activist'), findsOneWidget);
    for (final locked in ['Lawyer', 'Business heir', 'Journalist']) {
      expect(find.text('Start as $locked'), findsNothing, reason: locked);
    }
    expect(find.text('Locked: Reach the Regional Assembly'), findsOneWidget);
    expect(find.text('Locked: Reach the Climate Committee'), findsOneWidget);
    expect(
      find.text('Locked: End a career as the Fixer or the Kingmaker'),
      findsOneWidget,
    );
    // Heat and tiers never show as numbers; the perk and flaw say it.
    expect(find.textContaining('tier'), findsNothing);
  });

  testWidgets('an unlocked background has its own start button', (
    tester,
  ) async {
    await tester.pumpWidget(
      harness(
        await _withProfile(
          const Profile(bestTier: 3, titlesReached: {'kingmaker': 1}),
        ),
        const NewCareerScreen(),
      ),
    );
    await settle(tester);
    for (final b in pack.backgrounds) {
      expect(find.text('Start as ${b.title}'), findsOneWidget, reason: b.id);
    }
    expect(find.textContaining('Locked:'), findsNothing);
  });

  testWidgets('starting as the lawyer starts a lawyer career', (tester) async {
    final store = await _withProfile(const Profile(bestTier: 2));
    await tester.pumpWidget(harness(store, const NewCareerScreen()));
    await settle(tester);

    await tapVisible(tester, find.text('Start as Lawyer'));

    final saved = jsonDecode(store.files['career.json']!) as Map;
    expect(saved['backgroundId'], 'lawyer');
  });
}
