import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/ending.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/ui/career/ending_view.dart';
import 'package:sustainaville/ui/gallery/endings_gallery_screen.dart';

import '../helpers/career_helpers.dart';
import '../helpers/scripted_career.dart';

void main() {
  final ended = playScripted(generateCareer(content: pack, seed: 3));
  final title = careerEndingTitle(ended, pack)!;

  Widget view({Profile? before, Profile? after}) => MaterialApp(
    home: Scaffold(
      body: EndingView(
        state: ended,
        content: pack,
        profileBefore: before,
        profileAfter: after,
      ),
    ),
  );

  testWidgets('a title reached before is not marked new', (tester) async {
    final before = Profile(bestTier: 3, titlesReached: {title.name: 1});
    await tester.pumpWidget(
      view(before: before, after: recordEnding(before, ended, pack)),
    );
    expect(find.text(endingTitleText(title)), findsOneWidget);
    expect(find.textContaining('New:'), findsNothing);
    expect(find.textContaining('Unlocked:'), findsNothing);
  });

  testWidgets('a first-time title is marked new', (tester) async {
    const before = Profile(bestTier: 3);
    await tester.pumpWidget(
      view(before: before, after: recordEnding(before, ended, pack)),
    );
    expect(find.text('New: ${endingTitleText(title)}'), findsOneWidget);
  });

  testWidgets('without the profile from before, nothing is marked', (
    tester,
  ) async {
    await tester.pumpWidget(
      view(after: recordEnding(const Profile(), ended, pack)),
    );
    expect(find.text(endingTitleText(title)), findsOneWidget);
    expect(find.textContaining('New:'), findsNothing);
    expect(find.textContaining('Unlocked:'), findsNothing);
    expect(ended.phase, WeekPhase.ended);
  });
}
