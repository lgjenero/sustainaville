import '../content/content.dart';
import '../model/career.dart';
import '../model/move.dart';

/// Plain-speech phrasing of a meeting move: the chip text in the UI and the
/// menu entries the free-speech classifier picks from. [s] is the state the
/// move is made in.
String moveLabel(Move m, CareerState s, ContentPack c) => switch (m) {
  MoveAppeal() => 'Make the case',
  MoveRapport() => 'Small talk',
  MoveProbe() => 'What would it take?',
  MoveCutClause(:final clauseId) => 'Drop: ${c.clause(clauseId).title}',
  MoveAddClause(:final clauseId) => 'Add: ${c.clause(clauseId).title}',
  MoveOfferRider(:final clauseId) =>
    'Attach ${c.clause(clauseId).title} for them',
  MovePromiseFavour() => "I'll owe you one",
  MoveCallInFavour(:final iouId) => _youOweMe(iouId, s),
  MoveOfferMoney(:final size) =>
    'Campaign help (\$${size == 'large' ? c.tunables.moneyLarge : c.tunables.moneySmall}k)',
  MoveAskSupport() => 'Will you endorse me?',
  MoveLeave() => 'Leave',
  MoveOutOfLine() => 'Say something out of line',
  MoveThreaten() => 'Use what I know about them',
  MoveOfferToBury() => 'I can keep this quiet',
  MoveFeedDirt(:final targetId) =>
    "I've got a story for you: ${s.characters.firstWhere((x) => x.id == targetId).name}",
  MovePayJournalist() =>
    'Make the story go away (\$${c.tunables.payJournalistCost}k)',
};

/// "You owe me", numbered when the same character owes the player more than
/// one open favour, so each has its own chip and menu entry.
String _youOweMe(String iouId, CareerState s) {
  final iou = s.ious.where((i) => i.id == iouId).firstOrNull;
  if (iou == null) return 'You owe me';
  final open = [
    for (final i in s.ious)
      if (!i.calledIn &&
          i.creditorId == iou.creditorId &&
          i.debtorId == iou.debtorId)
        i.id,
  ];
  final n = open.indexOf(iouId);
  return open.length < 2 || n < 0
      ? 'You owe me'
      : 'You owe me (favour ${n + 1})';
}
