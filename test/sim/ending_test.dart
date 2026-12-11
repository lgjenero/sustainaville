import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/ending.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import 'fixture.dart';

void main() {
  final pack = loadFixturePack();
  final t = pack.tunables;
  final base = generateCareer(content: pack, seed: 1);

  CareerState ended(
    Ending? ending, {
    required double score,
    int dirt = 0,
    int favours = 0,
  }) => base.copyWith(
    tier: 3,
    phase: ending == null ? base.phase : WeekPhase.ended,
    ending: ending,
    finalScore: score,
    evidence: [
      for (var i = 0; i < dirt; i++)
        Evidence(id: 'ev$i', kind: 'moneyOffered', severity: 1, week: 1),
    ],
    ious: [
      for (var i = 0; i < favours; i++)
        Iou(id: 'iou$i', creditorId: 'player', debtorId: 'c$i'),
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
      (
        ended(
          Ending.completed,
          score: win - 1,
          dirt: dirty,
          favours: t.kingmakerFavours,
        ),
        EndingTitle.kingmaker,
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

  test('kingmaker: favours held at a completed career below the win', () {
    expect(t.kingmakerFavours, 2);
    final k = t.kingmakerFavours;
    expect(
      careerEndingTitle(
        ended(Ending.completed, score: win - 1, dirt: dirty, favours: k),
        pack,
      ),
      EndingTitle.kingmaker,
    );
    expect(
      careerEndingTitle(
        ended(Ending.completed, score: win - 1, dirt: dirty, favours: k - 1),
        pack,
      ),
      EndingTitle.survivor,
    );
    // Holding favours outranks saint.
    expect(
      careerEndingTitle(
        ended(Ending.completed, score: win - 1, favours: k),
        pack,
      ),
      EndingTitle.kingmaker,
    );
    // A win stays a win; other endings never give kingmaker.
    expect(
      careerEndingTitle(
        ended(Ending.completed, score: win, dirt: dirty, favours: k),
        pack,
      ),
      EndingTitle.fixer,
    );
    for (final e in [Ending.promoted, Ending.votedOut, Ending.disgraced]) {
      expect(
        careerEndingTitle(ended(e, score: 10, favours: k), pack),
        isNot(EndingTitle.kingmaker),
        reason: '$e',
      );
    }
  });

  test('a corporate deal rules out a clean win, however small', () {
    for (final severity in [0, 1]) {
      for (final (score, title) in [
        (win, EndingTitle.fixer),
        (win - 1, EndingTitle.survivor),
      ]) {
        final s = ended(Ending.completed, score: score);
        final deal = Evidence(
          id: 'd',
          kind: LogKind.corporateDeal.name,
          severity: severity,
          week: 1,
        );
        for (final e in [
          deal,
          deal.copyWith(buried: true),
          deal.copyWith(published: true),
        ]) {
          expect(careerEndingTitle(s.copyWith(evidence: [e]), pack), title);
        }
      }
    }
  });

  test('favoursHeld counts uncalled IOUs owed to the player', () {
    final s = base.copyWith(
      ious: const [
        Iou(id: 'a', creditorId: 'player', debtorId: 'c1'),
        Iou(id: 'b', creditorId: 'player', debtorId: 'c2', calledIn: true),
        Iou(id: 'c', creditorId: 'c3', debtorId: 'player'),
        Iou(id: 'd', creditorId: 'player', debtorId: 'player'),
        Iou(id: 'e', creditorId: 'player', debtorId: 'c4'),
      ],
    );
    expect(favoursHeld(s), 2);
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
