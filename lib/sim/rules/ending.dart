import '../content/content.dart';
import '../model/career.dart';

/// How a finished career is remembered, by result, score and integrity.
enum EndingTitle {
  cleanWin,
  fixer,
  kingmaker,
  saint,
  survivor,
  votedOut,
  disgraced,
}

/// Total severity of the evidence the player left, every tier included.
int evidenceSeverity(CareerState s) =>
    s.evidence.fold<int>(0, (a, e) => a + e.severity);

/// Favours other people still owe the player: IOUs to the player not yet
/// called in.
int favoursHeld(CareerState s) => s.ious
    .where((i) => i.creditorId == 'player' && i.debtorId != 'player')
    .where((i) => !i.calledIn)
    .length;

/// The title of an ended career; null while it is still running.
///
/// A completed career is graded by its final score against `careerWinScore`
/// and by whether its evidence stays within `cleanEvidenceMax`, with no
/// corporate deal in it: one of those is never clean. One below the win that
/// still holds `kingmakerFavours` favours is a kingmaker's, clean or not. An
/// M1 career that ended `promoted` never reached tier 3, so it can at best be
/// a saint or a survivor.
EndingTitle? careerEndingTitle(CareerState s, ContentPack c) {
  final ending = s.ending;
  if (ending == null) return null;
  final t = c.tunables;
  final clean =
      evidenceSeverity(s) <= t.cleanEvidenceMax &&
      !s.evidence.any((e) => e.kind == LogKind.corporateDeal.name);
  final high = (s.finalScore ?? 0) >= t.careerWinScore;
  return switch (ending) {
    Ending.disgraced => EndingTitle.disgraced,
    Ending.votedOut => EndingTitle.votedOut,
    Ending.completed when high =>
      clean ? EndingTitle.cleanWin : EndingTitle.fixer,
    Ending.completed when favoursHeld(s) >= t.kingmakerFavours =>
      EndingTitle.kingmaker,
    Ending.completed ||
    Ending.promoted => clean ? EndingTitle.saint : EndingTitle.survivor,
  };
}

/// Whether the career is won: tier 3 completed with a final score of at
/// least `careerWinScore`.
bool careerWon(CareerState s, ContentPack c) =>
    s.ending == Ending.completed &&
    (s.finalScore ?? 0) >= c.tunables.careerWinScore;
