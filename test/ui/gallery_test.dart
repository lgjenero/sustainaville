import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/sim/rules/ending.dart';
import 'package:sustainaville/ui/gallery/endings_gallery_screen.dart';
import 'package:sustainaville/ui/screens/menu/widgets/menu_content.dart';

import '../helpers/career_helpers.dart';

Future<MemorySaveStore> _withProfile(Profile p) async {
  final store = MemorySaveStore();
  await SaveRepository(store).saveProfile(p);
  return store;
}

void main() {
  test('every title has its name, a description and a hint', () {
    final names = {for (final t in EndingTitle.values) endingTitleText(t)};
    expect(names, hasLength(EndingTitle.values.length));
    for (final t in EndingTitle.values) {
      expect(endingDescription(t), isNotEmpty, reason: t.name);
      expect(endingHint(t), isNotEmpty, reason: t.name);
    }
  });

  testWidgets('the gallery lists every title; unreached ones show a hint', (
    tester,
  ) async {
    final store = await _withProfile(
      const Profile(titlesReached: {'saint': 3, 'votedOut': 1, 'fixer': 0}),
    );
    await tester.pumpWidget(harness(store, const EndingsGalleryScreen()));
    await settle(tester);

    expect(find.text('2 of 7 endings reached'), findsOneWidget);
    for (final t in EndingTitle.values) {
      final reached = t == EndingTitle.saint || t == EndingTitle.votedOut;
      await tester.ensureVisible(find.byKey(ValueKey('ending-${t.name}')));
      expect(
        find.text(endingTitleText(t)),
        reached ? findsOneWidget : findsNothing,
        reason: t.name,
      );
      expect(
        find.text(endingDescription(t)),
        reached ? findsOneWidget : findsNothing,
        reason: t.name,
      );
      expect(
        find.text(endingHint(t)),
        reached ? findsNothing : findsOneWidget,
        reason: t.name,
      );
    }
    expect(find.text('???'), findsNWidgets(5));
    expect(find.text('Reached 3 times'), findsOneWidget);
    expect(find.text('Reached once'), findsOneWidget);
  });

  testWidgets('the clean win comes first, marked as the rarest', (
    tester,
  ) async {
    final store = await _withProfile(const Profile());
    await tester.pumpWidget(harness(store, const EndingsGalleryScreen()));
    await settle(tester);

    final tops = [
      for (final t in EndingTitle.values)
        tester.getTopLeft(find.byKey(ValueKey('ending-${t.name}'))).dy,
    ];
    expect(tops.first, lessThan(tops.skip(1).reduce((a, b) => a < b ? a : b)));
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('ending-cleanWin')),
        matching: find.text('The rarest ending'),
      ),
      findsOneWidget,
    );
    expect(find.text('The rarest ending'), findsOneWidget);
  });

  testWidgets('the menu opens the gallery from an Endings button', (
    tester,
  ) async {
    await tester.pumpWidget(
      harness(MemorySaveStore(), const Scaffold(body: MenuContent())),
    );
    await settle(tester);
    menuButton(tester, 'Endings').onPressed!();
    await settle(tester);
    expect(find.byType(EndingsGalleryScreen), findsOneWidget);
  });
}
