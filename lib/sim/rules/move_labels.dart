import '../content/content.dart';
import '../model/career.dart';
import '../model/move.dart';

/// Plain-speech phrasing of a meeting move: the chip text in the UI and the
/// menu entries the free-speech classifier picks from. [s] is the state the
/// move is made in (reserved for state-dependent phrasing).
String moveLabel(Move m, CareerState s, ContentPack c) => switch (m) {
  MoveAppeal() => 'Make the case',
  MoveRapport() => 'Small talk',
  MoveProbe() => 'What would it take?',
  MoveCutClause(:final clauseId) => 'Drop: ${c.clause(clauseId).title}',
  MoveAddClause(:final clauseId) => 'Add: ${c.clause(clauseId).title}',
  MoveOfferRider(:final clauseId) =>
    'Attach ${c.clause(clauseId).title} for them',
  MovePromiseFavour() => "I'll owe you one",
  MoveCallInFavour() => 'You owe me',
  MoveOfferMoney(:final size) =>
    'Campaign help (\$${size == 'large' ? c.tunables.moneyLarge : c.tunables.moneySmall}k)',
  MoveAskSupport() => 'Will you endorse me?',
  MoveLeave() => 'Leave',
  MoveOutOfLine() => 'Say something out of line',
};
