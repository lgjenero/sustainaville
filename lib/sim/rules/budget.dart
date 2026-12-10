import 'dart:math' show max;

import '../content/content.dart';
import '../model/career.dart';
import 'actions.dart';
import 'lean.dart';
import 'places.dart';

/// Marks a `Bill.funderId` as a corporate deal: what follows is the id of
/// the donor who pays.
const dealPrefix = 'deal:';

/// The donor behind [funderId], or null when it is not a deal.
String? dealDonorId(String? funderId) =>
    funderId != null && funderId.startsWith(dealPrefix)
    ? funderId.substring(dealPrefix.length)
    : null;

/// Whether public money matters to [bill]: the career has a pot and the bill
/// is the player's own. Nothing else is charged, funded or held back.
bool _usesPot(CareerState s, Bill bill) =>
    s.pot != null && bill.sponsor == 'player';

/// What [bill]'s clauses cost in public money; negative when they raise more
/// than they spend. Riders are paid for in campaign money, so not counted.
int billCost(ContentPack c, Bill bill) =>
    bill.clauseIds.fold(0, (sum, id) => sum + c.clause(id).budgetCost);

/// How much more [bill] costs than the pot holds, before any funder.
int _shortfall(CareerState s, ContentPack c, Bill bill) =>
    max(0, billCost(c, bill) - (s.pot ?? 0));

/// The tax [funderId] names, or null.
FunderDef? _tax(ContentPack c, String? funderId) =>
    c.funders.where((f) => f.id == funderId).firstOrNull;

/// The donors who will make a deal: dirty, wanting something, serving in
/// this career at this tier, and yet to fund a bill this term.
List<String> _dealDonors(CareerState s, ContentPack c) {
  final used = {
    for (final e in s.log)
      if (e.kind == LogKind.corporateDeal && e.tier == s.tier)
        e.data['donorId'],
  };
  return [
    for (final id in careerDonorIds(s, c))
      if (c.donor(id).dirty &&
          c.donor(id).demandTag != null &&
          !used.contains(id))
        id,
  ];
}

/// What [bill]'s funder raises: a tax its fixed sum, a deal exactly the
/// shortfall. 0 for nobody, for a choice no longer open, and for a bill the
/// pot does not pay for.
int raisedBy(CareerState s, ContentPack c, Bill bill) {
  if (!_usesPot(s, bill)) return 0;
  final donor = dealDonorId(bill.funderId);
  if (donor == null) return _tax(c, bill.funderId)?.raises ?? 0;
  return _dealDonors(s, c).contains(donor) ? _shortfall(s, c, bill) : 0;
}

/// How far [bill] is from affordable with its funder: 0 when it fits, when
/// it is not the player's, and when the career has no pot.
int shortBy(CareerState s, ContentPack c, Bill bill) => _usesPot(s, bill)
    ? max(0, _shortfall(s, c, bill) - raisedBy(s, c, bill))
    : 0;

/// Whether the player may settle who pays now: the actions phase, on their
/// own bill, in a career with a pot.
bool canFund(CareerState s) {
  final bill = s.currentBill;
  return s.phase == WeekPhase.actions && bill != null && _usesPot(s, bill);
}

/// Who could pay for a bill this week: every tax, then every deal on offer.
/// Empty when the career has no pot.
List<String> funderChoices(CareerState s, ContentPack c) => s.pot == null
    ? const []
    : [
        for (final f in c.funders) f.id,
        for (final id in _dealDonors(s, c)) '$dealPrefix$id',
      ];

/// The lean [bill]'s tax gives [ch], as a clause with its tags would. Public,
/// so estimates count it; a deal is secret and moves nobody.
int funderLean(CareerState s, ContentPack c, Bill bill, SimCharacter ch) {
  final tax = _usesPot(s, bill) ? _tax(c, bill.funderId) : null;
  return tax == null ? 0 : tagTerm(ch.agenda, tax.tags, c.tunables);
}

/// Election points [funderId] would change if a bill it paid for passed: the
/// places term's change (moods clamped) and its public opinion. Negative
/// costs votes; a deal costs none.
double funderVotes(CareerState s, ContentPack c, String funderId) {
  final tax = _tax(c, funderId);
  if (tax == null) return 0;
  final t = c.tunables;
  var votes = tax.opinion * t.electionOpinionFactor;
  for (final MapEntry(key: id, value: state) in s.places.entries) {
    final place = c.place(id);
    final clout = effectiveClout(s, c, id);
    final after = (state.mood + (tax.mood[place.wealth] ?? 0)).clamp(-100, 100);
    votes +=
        placeElectionPoints(t, place, clout, after) -
        placeElectionPoints(t, place, clout, state.mood);
  }
  return votes;
}
