/// A scripted player that needs no choices, for widget tests that play a
/// whole career through the UI and check it against the sim.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import 'career_helpers.dart';

/// The answer the scripted career gives every debate question.
const scriptedDebateAnswer = DebateMove.promise;

/// The scripted player, as the sim sees it: straight to the vote each week,
/// votes yes, answers every debate question with [scriptedDebateAnswer];
/// every other phase has one way on. A UI script taps exactly these.
PlayerAction scriptedAction(CareerState s) => switch (s.phase) {
  WeekPhase.actions => const PlayerAction.toVote(),
  WeekPhase.vote => const PlayerAction.castVote(true),
  WeekPhase.debate => const PlayerAction.debate(scriptedDebateAnswer),
  _ => legalActions(s, pack).single,
};

/// [s] played by [scriptedAction] to its ending.
CareerState playScripted(CareerState s) {
  while (s.phase != WeekPhase.ended) {
    s = reduce(s, pack, scriptedAction(s));
  }
  return s;
}

/// The first fixture seed (up to 200) whose scripted career completes all
/// three tiers.
int completingSeed() {
  for (var seed = 1; seed <= 200; seed++) {
    if (playScripted(generateCareer(content: pack, seed: seed)).ending ==
        Ending.completed) {
      return seed;
    }
  }
  fail('no completing seed');
}
