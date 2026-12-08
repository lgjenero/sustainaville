import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/rules/ending.dart';
import 'package:sustainaville/ui/codex/codex_screen.dart';
import 'package:sustainaville/ui/gallery/endings_gallery_screen.dart';

import '../helpers/career_helpers.dart';

const _entry = CodexEntry(
  id: 'x',
  title: 'X',
  body: 'Body.',
  sources: ['https://a.example', 'https://b.example'],
  trigger: 'clauseCut',
);

/// The fixture Codex plus entries with a tier and an ending trigger.
final _codex = [
  ...pack.codex,
  _entry.copyWith(id: 'cut', title: 'Cut'),
  _entry.copyWith(id: 'cut2', title: 'Cut at the region', triggerTier: 2),
  _entry.copyWith(id: 'saint', title: 'Saintly', trigger: 'ending:saint'),
];

Future<void> _pump(WidgetTester tester, Set<String> unlocked) async {
  final store = MemorySaveStore();
  await SaveRepository(store).saveProfile(Profile(codexUnlocked: unlocked));
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        contentPackProvider.overrideWith(
          (ref) async => pack.copyWith(codex: _codex),
        ),
        saveRepositoryProvider.overrideWith(
          (ref) async => SaveRepository(store),
        ),
      ],
      child: const MaterialApp(home: CodexScreen()),
    ),
  );
  await settle(tester);
}

double _top(WidgetTester tester, String text) =>
    tester.getTopLeft(find.text(text).first).dy;

void main() {
  testWidgets('counts the unlocked entries out of the whole Codex', (
    tester,
  ) async {
    // An id no longer in the content does not count.
    await _pump(tester, {'wetlands', 'cut', 'gone'});
    expect(find.text('2 of ${_codex.length} unlocked'), findsOneWidget);
  });

  testWidgets('shows the unlocked entries first', (tester) async {
    await _pump(tester, {'wetlands', 'saint'});
    final firstLocked = _top(tester, '???');
    expect(_top(tester, 'Wetlands'), lessThan(firstLocked));
    expect(_top(tester, 'Saintly'), lessThan(firstLocked));
    expect(find.text('Flood buffers and habitat.'), findsOneWidget);
    expect(find.text('???'), findsNWidgets(_codex.length - 2));
  });

  testWidgets('a locked entry shows a hint drawn from its trigger', (
    tester,
  ) async {
    await _pump(tester, const {});
    expect(find.text('???'), findsNWidgets(_codex.length));
    expect(find.text('Cut'), findsNothing);
    expect(find.text('Cut a clause to unlock.'), findsOneWidget);
    expect(
      find.text('Cut a clause in the Regional Assembly to unlock.'),
      findsOneWidget,
    );
    expect(find.text('Pass a bill to unlock.'), findsOneWidget);
    expect(
      find.text(
        'To unlock, end a career this way: '
        '${endingHint(EndingTitle.saint)}',
      ),
      findsOneWidget,
    );
  });
}
