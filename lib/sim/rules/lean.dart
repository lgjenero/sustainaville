import '../content/content.dart';
import '../content/tunables.dart';
import '../model/career.dart';

enum LeanStep { strongNo, leanNo, undecided, leanYes, strongYes }

SimCharacter _character(CareerState s, String id) =>
    s.characters.firstWhere((c) => c.id == id);

/// Every clause on the bill, riders included.
List<ClauseDef> _billClauses(CareerState s, ContentPack c) {
  final bill = s.currentBill;
  if (bill == null) {
    throw StateError('computeLean requires a current bill');
  }
  return [
    for (final id in [...bill.clauseIds, ...bill.riderClauseIds]) c.clause(id),
  ];
}

int _agendaTerm(SimCharacter ch, List<ClauseDef> clauses, Tunables t) {
  var sum = 0;
  for (final clause in clauses) {
    for (final e in clause.tags.entries) {
      sum += (ch.agenda[e.key] ?? 0) * e.value * t.leanPerTagPoint;
    }
  }
  return sum;
}

/// Whether [ch]'s price is met on [bill]: recorded by a meeting move, or a
/// publicSupport price whose threshold the bill's public support reaches.
bool priceMet(Bill bill, SimCharacter ch) {
  if (bill.priceMetFor.contains(ch.id)) return true;
  final p = ch.price;
  return p.kind == 'publicSupport' &&
      p.threshold != null &&
      bill.publicSupport >= p.threshold!;
}

/// Exact lean of [characterId] on the current bill, clamped to -100..100.
int computeLean(CareerState s, ContentPack c, String characterId) {
  final t = c.tunables;
  final bill = s.currentBill;
  final clauses = _billClauses(s, c);
  final ch = _character(s, characterId);
  var lean = _agendaTerm(ch, clauses, t);
  lean += ch.trust ~/ t.trustToLeanDivisor;
  if (priceMet(bill!, ch)) lean += t.priceMetBonus;
  lean += bill.leanShift[characterId] ?? 0;
  if (ch.fear == 'voters') {
    lean += ((bill.publicSupport - 50) * t.voterFearFactor).round();
  }
  if ((ch.agenda['nature'] ?? 0) >= 0) {
    final crisisClauses = clauses
        .where((cl) => cl.crisisTag != null && cl.crisisTag == s.crisisTag)
        .length;
    lean += t.crisisClauseBonus * crisisClauses;
  }
  return lean.clamp(-100, 100);
}

LeanStep stepOf(int lean, Tunables t) {
  if (lean <= -t.strongStep) return LeanStep.strongNo;
  if (lean <= -t.leanStep) return LeanStep.leanNo;
  if (lean < t.leanStep) return LeanStep.undecided;
  if (lean < t.strongStep) return LeanStep.leanYes;
  return LeanStep.strongYes;
}

/// Exact step if learned this week, else null (UI shows "?").
LeanStep? visibleStep(CareerState s, ContentPack c, String id) {
  if (s.knowledge[id]?.leanKnownWeek != s.week) return null;
  return stepOf(computeLean(s, c, id), c.tunables);
}

/// Public-profile guess: only the agenda x clause term.
LeanStep estimatedStep(CareerState s, ContentPack c, String id) {
  final lean = _agendaTerm(
    _character(s, id),
    _billClauses(s, c),
    c.tunables,
  ).clamp(-100, 100);
  return stepOf(lean, c.tunables);
}
