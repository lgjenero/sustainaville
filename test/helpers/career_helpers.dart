/// Shared helpers for widget tests that play a career on the fixture pack.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/ui/widgets/app_button.dart';

import '../sim/fixture.dart';

final ContentPack pack = loadFixturePack();

Widget harness(MemorySaveStore store, Widget home) => ProviderScope(
  overrides: [
    contentPackProvider.overrideWith((ref) async => pack),
    saveRepositoryProvider.overrideWith((ref) async => SaveRepository(store)),
  ],
  child: MaterialApp(home: home),
);

/// A fresh fixture career with [actions] applied, saved into a new store.
Future<(MemorySaveStore, CareerState)> savedCareer(
  List<PlayerAction> actions, {
  int seed = 3,
}) async {
  var s = generateCareer(content: pack, seed: seed);
  for (final a in actions) {
    s = reduce(s, pack, a);
  }
  final store = MemorySaveStore();
  await SaveRepository(store).saveCareer(s);
  return (store, s);
}

AppButton menuButton(WidgetTester tester, String label) =>
    tester.widget<AppButton>(
      find.ancestor(of: find.text(label), matching: find.byType(AppButton)),
    );

/// Lets provider futures and route transitions finish.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

Future<void> tapVisible(WidgetTester tester, Finder f) async {
  await tester.ensureVisible(f);
  await tester.pump();
  await tester.tap(f);
  await settle(tester);
}
