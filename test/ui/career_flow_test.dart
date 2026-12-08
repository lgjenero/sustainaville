import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/rules/ending.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/ui/career/career_screen.dart';
import 'package:sustainaville/dialogue/debate_menu.dart';
import 'package:sustainaville/ui/career/election_view.dart';
import 'package:sustainaville/ui/career/greybox.dart';
import 'package:sustainaville/ui/career/vote_view.dart';
import 'package:sustainaville/ui/screens/menu/widgets/menu_content.dart';

import '../helpers/career_helpers.dart';

/// The answer the scripted career gives every debate question.
const _debateAnswer = DebateMove.promise;

/// The scripted player of the three-tier flow, as the sim sees it: straight
/// to the vote each week, votes yes, answers every debate question with
/// [_debateAnswer]; every other phase has one way on. The UI script below
/// taps exactly these.
PlayerAction _scripted(CareerState s) => switch (s.phase) {
  WeekPhase.actions => const PlayerAction.toVote(),
  WeekPhase.vote => const PlayerAction.castVote(true),
  WeekPhase.debate => const PlayerAction.debate(_debateAnswer),
  _ => legalActions(s, pack).single,
};

CareerState _playOut(CareerState s) {
  while (s.phase != WeekPhase.ended) {
    s = reduce(s, pack, _scripted(s));
  }
  return s;
}

/// The first fixture seed whose scripted career completes all three tiers.
int _completingSeed() {
  for (var seed = 1; ; seed++) {
    if (_playOut(generateCareer(content: pack, seed: seed)).ending ==
        Ending.completed) {
      return seed;
    }
  }
}

void main() {
  testWidgets('new career shows the briefing', (tester) async {
    final store = MemorySaveStore();
    await tester.pumpWidget(
      harness(store, const Scaffold(body: MenuContent())),
    );
    await settle(tester);

    expect(menuButton(tester, 'Continue').enabled, isFalse);
    menuButton(tester, 'New career').onPressed!();
    await settle(tester);

    await tapVisible(tester, find.text('Start as Activist'));

    expect(find.text('Sustainaville Town Council, week 1 of 4'), findsWidgets);
    expect(find.text('Start week'), findsOneWidget);
    expect(store.files.containsKey('career.json'), isTrue);
  });

  testWidgets('meeting chip shows a reply line and a change row', (
    tester,
  ) async {
    final (store, s) = await savedCareer([const PlayerAction.startWeek()]);
    final meet = legalActions(s, pack).whereType<Meet>().first;
    final expected = reduce(
      reduce(s, pack, meet),
      pack,
      const PlayerAction.move(Move.rapport()),
    ).meeting!.transcript.last;

    await tester.pumpWidget(harness(store, const CareerScreen()));
    await settle(tester);

    await tapVisible(tester, find.byKey(ValueKey('meet-${meet.characterId}')));
    expect(find.text('Small talk'), findsOneWidget);

    await tapVisible(tester, find.text('Small talk'));

    expect(find.text(expected.line), findsOneWidget);
    expect(find.text('Trust +5'), findsOneWidget);
  });

  testWidgets('no chip is shown for outOfLine', (tester) async {
    final (store, s) = await savedCareer([const PlayerAction.startWeek()]);
    final meet = legalActions(s, pack).whereType<Meet>().first;

    await tester.pumpWidget(harness(store, const CareerScreen()));
    await settle(tester);
    await tapVisible(tester, find.byKey(ValueKey('meet-${meet.characterId}')));

    expect(find.text('Small talk'), findsOneWidget);
    expect(find.text('Say something out of line'), findsNothing);
    expect(find.text('The meeting is over.'), findsNothing);
  });

  testWidgets('vote shows roll call and recap', (tester) async {
    final (store, s) = await savedCareer([
      const PlayerAction.startWeek(),
      const PlayerAction.toVote(),
    ]);
    final voted = reduce(s, pack, const PlayerAction.castVote(true));

    await tester.pumpWidget(harness(store, const CareerScreen()));
    await settle(tester);

    expect(find.text('Vote no'), findsOneWidget);
    await tester.ensureVisible(find.text('Vote yes'));
    await tester.tap(find.text('Vote yes'));
    await tester.pump();
    await tester.pump();

    // Names are called one at a time.
    expect(find.byKey(const ValueKey('rollcall-0')), findsOneWidget);
    expect(find.byKey(const ValueKey('rollcall-1')), findsNothing);
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 700));
    }
    for (var i = 0; i < voted.playerVote!.length; i++) {
      expect(find.byKey(ValueKey('rollcall-$i')), findsOneWidget);
    }

    await tapVisible(tester, find.text('See the recap'));

    expect(
      find.text('Sustainaville Town Council, week 1: recap'),
      findsOneWidget,
    );
    final passed = voted.passedBills.isNotEmpty;
    expect(find.textContaining(passed ? 'passed' : 'failed'), findsWidgets);
    expect(find.text('Next week'), findsOneWidget);
  });

  testWidgets('continue resumes a saved career', (tester) async {
    final (store, s) = await savedCareer([const PlayerAction.startWeek()]);
    final meet = legalActions(s, pack).whereType<Meet>().first;

    await tester.pumpWidget(
      harness(store, const Scaffold(body: MenuContent())),
    );
    await settle(tester);

    final cont = menuButton(tester, 'Continue');
    expect(cont.enabled, isTrue);
    cont.onPressed!();
    await settle(tester);

    expect(find.text('Sustainaville Town Council, week 1 of 4'), findsWidgets);
    expect(find.text('Actions left: 3'), findsOneWidget);
    expect(find.byKey(ValueKey('meet-${meet.characterId}')), findsOneWidget);
    expect(find.text(s.currentBill!.title), findsWidgets);
  });

  for (final size in const [Size(390, 844), Size(1280, 800)]) {
    testWidgets('a career plays to its ending at ${size.width.toInt()} wide', (
      tester,
    ) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final (store, s) = await savedCareer(const []);
      await tester.pumpWidget(harness(store, const CareerScreen()));
      await settle(tester);

      bool has(String text) => find.text(text).evaluate().isNotEmpty;

      // Week 1: a short meeting, a sheet each, then the vote.
      await tapVisible(tester, find.text('Start week'));
      final meet = find.byKey(ValueKey('meet-${s.characters[1].id}'));
      await tapVisible(tester, meet);
      await tapVisible(tester, find.text('What would it take?'));
      await tapVisible(tester, find.text('Leave'));
      expect(find.text('The meeting is over.'), findsOneWidget);
      await tapVisible(tester, find.text('Back to the week'));
      await tapVisible(tester, find.text('Read the bill'));
      expect(find.text('Projected impact if passed'), findsOneWidget);
      await tester.tapAt(const Offset(5, 5));
      await settle(tester);
      await tapVisible(tester, find.text('Fundraise'));
      await tapVisible(tester, find.text('Take \$5k'));
      expect(find.text('Actions left: 1'), findsOneWidget);

      var electionShown = false;
      for (var step = 0; step < 40 && !has('Back to the menu'); step++) {
        if (has('Start week')) {
          await tapVisible(tester, find.text('Start week'));
        } else if (has('Go to the vote')) {
          await tapVisible(tester, find.text('Go to the vote'));
        } else if (has('Vote yes')) {
          await tapVisible(tester, find.text('Vote yes'));
          for (var i = 0; i < 8; i++) {
            await tester.pump(RollCallView.step);
          }
        } else if (has('See the recap')) {
          await tapVisible(tester, find.text('See the recap'));
        } else if (has('Next week')) {
          await tapVisible(tester, find.text('Next week'));
        } else if (has('On to election night')) {
          await tapVisible(tester, find.text('On to election night'));
        } else if (has('Count the votes')) {
          await tapVisible(tester, find.text('Count the votes'));
          await tester.pump(ElectionResultView.countUp);
          await settle(tester);
          expect(find.textContaining('Your share:'), findsOneWidget);
          electionShown = true;
          await tapVisible(tester, find.text('Continue'));
        } else {
          fail('stuck: no known button on screen');
        }
      }

      expect(electionShown, isTrue);
      expect(find.text('Back to the menu'), findsOneWidget);
      expect(find.text('Deals that mattered'), findsOneWidget);
      expect(store.files.containsKey('career.json'), isFalse);
    });
  }

  testWidgets('career_flow plays a scripted 3-tier career to completed', (
    tester,
  ) async {
    final seed = _completingSeed();
    final ended = _playOut(generateCareer(content: pack, seed: seed));
    final (store, _) = await savedCareer(const [], seed: seed);
    await tester.pumpWidget(harness(store, const CareerScreen()));
    await settle(tester);

    bool has(String text) => find.text(text).evaluate().isNotEmpty;
    final seats = <String>{};
    var debated = 0;
    var promoted = 0;
    for (var step = 0; step < 300 && !has('Back to the menu'); step++) {
      if (has('Got it')) {
        await tapVisible(tester, find.text('Got it'));
      } else if (has('Start week')) {
        for (final seat in [seatName(1), seatName(2), seatName(3)]) {
          if (has(seat)) seats.add(seat);
        }
        await tapVisible(tester, find.text('Start week'));
      } else if (has('Go to the vote')) {
        await tapVisible(tester, find.text('Go to the vote'));
      } else if (has('Vote yes')) {
        await tapVisible(tester, find.text('Vote yes'));
        for (var i = 0; i < 8; i++) {
          await tester.pump(RollCallView.step);
        }
      } else if (has('See the recap')) {
        await tapVisible(tester, find.text('See the recap'));
      } else if (has('Next week')) {
        await tapVisible(tester, find.text('Next week'));
      } else if (has('On to election night')) {
        await tapVisible(tester, find.text('On to election night'));
      } else if (has(debateMoveLabel(_debateAnswer))) {
        debated++;
        await tapVisible(tester, find.text(debateMoveLabel(_debateAnswer)));
      } else if (has('Count the votes')) {
        await tapVisible(tester, find.text('Count the votes'));
        await tester.pump(ElectionResultView.countUp);
        await settle(tester);
        await tapVisible(tester, find.text('Continue'));
      } else if (find.textContaining('Take your seat').evaluate().isNotEmpty) {
        promoted++;
        await tapVisible(tester, find.textContaining('Take your seat'));
      } else {
        fail('stuck: no known button on screen');
      }
    }

    expect(seats, {seatName(1), seatName(2), seatName(3)});
    expect(promoted, 2);
    expect(debated, pack.tunables.debateQuestions);
    expect(find.text('Back to the menu'), findsOneWidget);
    expect(
      find.text(endingTitle(careerEndingTitle(ended, pack)!)),
      findsOneWidget,
    );
    expect(
      find.text('The country re-elected you. Career complete.'),
      findsOneWidget,
    );
    expect(
      find.text('Career score: ${ended.finalScore!.round()}'),
      findsOneWidget,
    );
  });
}
