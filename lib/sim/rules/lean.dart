import '../content/content.dart';
import '../content/tunables.dart';
import '../model/career.dart';
import 'places.dart';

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

/// The lean term an [agenda] (tag -> -3..3) gives a bill of [clauses]:
/// agenda weight x clause tag x `leanPerTagPoint`, summed.
int agendaTerm(
  Map<String, int> agenda,
  Iterable<ClauseDef> clauses,
  Tunables t,
) {
  var sum = 0;
  for (final clause in clauses) {
    for (final e in clause.tags.entries) {
      sum += (agenda[e.key] ?? 0) * e.value * t.leanPerTagPoint;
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

/// The party whip on [charId] for the current bill: +1 whipped yes, -1
/// whipped no, 0 for a free vote, no whip, or no party. A bill whips its
/// sponsor's party: the player's for a player bill, the rival's for a rival
/// bill; a crisis bill whips both parties yes, whatever its template
/// says: the validator rejects a crisis bill whipped 'no', so a crisis
/// whip is only ever 'yes' or 'free'. [charId] may be the player.
int whipFor(CareerState s, String charId) {
  final bill = s.currentBill;
  final direction = switch (bill?.whip) {
    'yes' => 1,
    'no' => -1,
    _ => 0,
  };
  if (direction == 0) return 0;
  final party = charId == s.playerId
      ? s.playerPartyId
      : _character(s, charId).partyId;
  if (party == null) return 0;
  return switch (bill!.sponsor) {
    'player' => party == s.playerPartyId ? direction : 0,
    'rival' => party == _character(s, s.rivalId).partyId ? direction : 0,
    _ => () {
      assert(direction > 0, 'a crisis bill may not whip no');
      return 1;
    }(),
  };
}

/// Exact lean of [characterId] on the current bill, clamped to -100..100.
int computeLean(CareerState s, ContentPack c, String characterId) {
  final t = c.tunables;
  final bill = s.currentBill;
  final clauses = _billClauses(s, c);
  final ch = _character(s, characterId);
  var lean = agendaTerm(ch.agenda, clauses, t);
  lean += ch.trust ~/ t.trustToLeanDivisor;
  if (priceMet(bill!, ch)) lean += t.priceMetBonus;
  lean += bill.leanShift[characterId] ?? 0;
  lean += siteLean(s, c, bill, ch);
  if (ch.fear == 'voters') {
    lean += ((bill.publicSupport - 50) * t.voterFearFactor).round();
  }
  if ((ch.agenda['nature'] ?? 0) >= 0) {
    final crisisClauses = clauses
        .where((cl) => cl.crisisTag != null && cl.crisisTag == s.crisisTag)
        .length;
    lean += t.crisisClauseBonus * crisisClauses;
  }
  final whip = whipFor(s, characterId);
  if (whip != 0) {
    final pull = ch.fear == 'whip' ? t.whipLean : t.whipLean ~/ 2;
    lean += pull * whip;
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
  final ch = _character(s, id);
  final lean =
      (agendaTerm(ch.agenda, _billClauses(s, c), c.tunables) +
              siteLean(s, c, s.currentBill!, ch))
          .clamp(-100, 100);
  return stepOf(lean, c.tunables);
}
