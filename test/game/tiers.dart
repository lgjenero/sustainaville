import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/tunables.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

/// [s] at its tier's election, sure to win.
CareerState atElection(CareerState s, ContentPack pack) => s.copyWith(
  phase: WeekPhase.election,
  week: pack.tunables.weeksFor(s.tier),
  resources: s.resources.copyWith(publicOpinion: 100),
);

/// [s] won and promoted to the next tier's briefing.
CareerState climb(CareerState s, ContentPack pack) => reduce(
  reduce(atElection(s, pack), pack, const PlayerAction.holdElection()),
  pack,
  const PlayerAction.promote(),
);

/// A tier-3 career of [seed] in the debate, before the first question.
CareerState inDebate(ContentPack pack, {int seed = 3}) {
  final s = climb(climb(generateCareer(content: pack, seed: seed), pack), pack);
  return reduce(
    s.copyWith(phase: WeekPhase.recap, week: pack.tunables.weeksFor(3)),
    pack,
    const PlayerAction.nextWeek(),
  );
}
