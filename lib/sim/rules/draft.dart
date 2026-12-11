import '../content/content.dart';
import '../model/career.dart';
import 'lean.dart';
import 'meeting.dart';
import 'places.dart';
import 'vote.dart';

/// Whether the player may draft now: tier 2 and up, in the actions phase, on
/// their own bill, with enough actions left.
bool canDraft(CareerState s, ContentPack c) {
  final bill = s.currentBill;
  return s.tier >= 2 &&
      s.phase == WeekPhase.actions &&
      bill != null &&
      bill.sponsor == 'player' &&
      s.actionsLeft >= c.tunables.draftActionCost;
}

/// The non-rider clauses of the current bill's template: what a draft picks
/// from. Empty when there is no bill.
List<String> draftable(CareerState s, ContentPack c) {
  final bill = s.currentBill;
  if (bill == null) return const [];
  return [
    for (final id in c.bill(bill.templateId).clausePool)
      if (!c.clause(id).isRider) id,
  ];
}

/// Whether [clauseIds] is a legal rewrite: distinct pool clauses, a count
/// within the template's range, and a different set from the current one.
bool validDraft(CareerState s, ContentPack c, List<String> clauseIds) {
  final bill = s.currentBill;
  if (bill == null) return false;
  final ids = clauseIds.toSet();
  if (ids.length != clauseIds.length) return false;
  final template = c.bill(bill.templateId);
  if (ids.length < template.minClauses || ids.length > template.maxClauses) {
    return false;
  }
  if (!draftable(s, c).toSet().containsAll(ids)) return false;
  if (!allowsOneSite(s, c, ids)) return false;
  return !(ids.length == bill.clauseIds.length &&
      ids.containsAll(bill.clauseIds));
}

/// [bill] rewritten to [clauseIds]. Everything else stays, but a latched
/// clause price that this rewrite itself broke is no longer met.
Bill _rewrite(CareerState s, ContentPack c, Bill bill, List<String> clauseIds) {
  final next = bill.copyWith(clauseIds: List.of(clauseIds));
  final stale = <String>{
    for (final ch in s.characters)
      if (bill.priceMetFor.contains(ch.id) &&
          priceMetByBill(bill, ch, c) &&
          !priceMetByBill(next, ch, c))
        ch.id,
  };
  return next.copyWith(priceMetFor: bill.priceMetFor.difference(stale));
}

/// The voters the player knows want [clauseId] off the bill, and whose price
/// is not met: only cutting it in a meeting with them meets it.
List<SimCharacter> askedToDrop(CareerState s, ContentPack c, String clauseId) =>
    [
      for (final ch in s.characters)
        if (isVoter(s, ch) &&
            (s.knowledge[ch.id]?.priceKnown ?? false) &&
            ch.price.kind == 'cutClauseTag' &&
            (c.clause(clauseId).tags[ch.price.tag] ?? 0) > 0 &&
            !priceMet(s.currentBill!, ch))
          ch,
    ];

/// Drops [clauseId] from the player's bill, which costs nothing.
CareerState dropClause(CareerState s, ContentPack c, String clauseId) {
  final bill = s.currentBill!;
  return s.copyWith(
    currentBill: _rewrite(s, c, bill, [
      for (final id in bill.clauseIds)
        if (id != clauseId) id,
    ]),
  );
}

/// Rewrites the player's bill to [clauseIds], as [_rewrite]. Costs
/// `draftActionCost` actions.
CareerState draft(CareerState s, ContentPack c, List<String> clauseIds) {
  final bill = s.currentBill!;
  return s.copyWith(
    actionsLeft: s.actionsLeft - c.tunables.draftActionCost,
    currentBill: _rewrite(s, c, bill, clauseIds),
    log: [
      ...s.log,
      LogEntry(
        kind: LogKind.drafted,
        week: s.week,
        tier: s.tier,
        billId: bill.id,
      ),
    ],
  );
}
