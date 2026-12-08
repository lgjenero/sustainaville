import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/ui/career/election_view.dart';

import '../helpers/career_helpers.dart';

void main() {
  final t = pack.tunables;

  Future<void> show(WidgetTester tester, {required int money}) async {
    final s = generateCareer(content: pack, seed: 1);
    final before = s.copyWith(
      phase: WeekPhase.election,
      resources: s.resources.copyWith(money: money),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ElectionResultView(
            before: before,
            ended: before.copyWith(phase: WeekPhase.promotion),
            content: pack,
            onContinue: () {},
          ),
        ),
      ),
    );
  }

  testWidgets('money at the tier cap is labelled capped', (tester) async {
    await show(tester, money: 1000000);
    expect(find.textContaining('Campaign money (capped): +'), findsOneWidget);
  });

  testWidgets('money under the cap keeps the plain label', (tester) async {
    await show(tester, money: t.electionMoneyDivisor);
    expect(find.textContaining('Campaign money: +'), findsOneWidget);
    expect(find.textContaining('(capped)'), findsNothing);
  });
}
