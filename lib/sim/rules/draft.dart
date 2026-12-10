import '../content/content.dart';
import '../model/career.dart';
import 'meeting.dart';
import 'places.dart';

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

/// Rewrites the player's bill to [clauseIds]. Riders and lean shifts stay;
/// a latched clause price is dropped only if this draft itself broke it. Costs `draftActionCost` actions.
CareerState draft(CareerState s, ContentPack c, List<String> clauseIds) {
  final bill = s.currentBill!;
  final next = bill.copyWith(clauseIds: List.of(clauseIds));
  final stale = <String>{
    for (final ch in s.characters)
      if (bill.priceMetFor.contains(ch.id) &&
          priceMetByBill(bill, ch, c) &&
          !priceMetByBill(next, ch, c))
        ch.id,
  };
  return s.copyWith(
    actionsLeft: s.actionsLeft - c.tunables.draftActionCost,
    currentBill: next.copyWith(priceMetFor: bill.priceMetFor.difference(stale)),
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
