import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/ending.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import 'fixture.dart';

void main() {
  final pack = loadFixturePack();
  final t = pack.tunables;
  final base = generateCareer(content: pack, seed: 1);

  CareerState ended(Ending? ending, {required double score, int dirt = 0}) =>
      base.copyWith(
        tier: 3,
        phase: ending == null ? base.phase : WeekPhase.ended,
        ending: ending,
        finalScore: score,
        evidence: [
          for (var i = 0; i < dirt; i++)
            Evidence(id: 'ev$i', kind: 'moneyOffered', severity: 1, week: 1),
        ],
      );

  final win = t.careerWinScore.toDouble();
  final clean = t.cleanEvidenceMax;
  final dirty = t.cleanEvidenceMax + 1;

  test('careerEndingTitle covers every ending', () {
    final cases = <(CareerState, EndingTitle)>[
      (ended(Ending.completed, score: win, dirt: clean), EndingTitle.cleanWin),
      (ended(Ending.completed, score: win, dirt: dirty), EndingTitle.fixer),
      (ended(Ending.completed, score: win - 1, dirt: 0), EndingTitle.saint),
      (
        ended(Ending.completed, score: win - 1, dirt: dirty),
        EndingTitle.survivor,
      ),
      (ended(Ending.votedOut, score: 90), EndingTitle.votedOut),
      (ended(Ending.disgraced, score: 90, dirt: 9), EndingTitle.disgraced),
    ];
    expect(
      cases.map((x) => x.$2).toSet(),
      EndingTitle.values.toSet(),
      reason: 'one case per title',
    );
    for (final (s, title) in cases) {
      expect(careerEndingTitle(s, pack), title, reason: '$title');
    }
    expect(careerEndingTitle(ended(null, score: 0), pack), isNull);
    // An M1 career that ended promoted never reached tier 3.
    expect(
      careerEndingTitle(ended(Ending.promoted, score: 99), pack),
      EndingTitle.saint,
    );
  });

  test('careerWon needs a completed career at the win score', () {
    expect(careerWon(ended(Ending.completed, score: win), pack), isTrue);
    expect(
      careerWon(ended(Ending.completed, score: win, dirt: dirty), pack),
      isTrue,
    );
    expect(careerWon(ended(Ending.completed, score: win - 1), pack), isFalse);
    expect(careerWon(ended(Ending.votedOut, score: 100), pack), isFalse);
    expect(careerWon(ended(Ending.promoted, score: 100), pack), isFalse);
  });
}
