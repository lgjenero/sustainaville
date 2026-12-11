import 'dart:math' show max;

import '../content/content.dart';
import '../model/career.dart';
import '../model/world.dart';
import 'actions.dart';
import 'election.dart' show populistStats;
import 'lean.dart';
import 'places.dart';

export 'actions.dart' show donationAmount;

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
bool usesPot(CareerState s, Bill bill) =>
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

/// Who would pay for [bill] as things stand: its funder, or null for nobody,
/// for a choice no longer open, and for a bill the pot does not pay for.
String? funderOf(CareerState s, ContentPack c, Bill bill) {
  final id = bill.funderId;
  if (!usesPot(s, bill)) return null;
  final donor = dealDonorId(id);
  final open = donor == null
      ? _tax(c, id) != null
      : _dealDonors(s, c).contains(donor);
  return open ? id : null;
}

/// What [bill]'s funder raises: a tax its fixed sum, a deal exactly the
/// shortfall. 0 when [funderOf] is nobody.
int raisedBy(CareerState s, ContentPack c, Bill bill) {
  final id = funderOf(s, c, bill);
  return dealDonorId(id) == null
      ? _tax(c, id)?.raises ?? 0
      : _shortfall(s, c, bill);
}

/// What the pot would hold once [bill] passed and was paid for. Null when
/// the career has no pot; unchanged by a bill the pot does not pay for.
int? potAfter(CareerState s, ContentPack c, Bill bill) {
  final pot = s.pot;
  if (pot == null || !usesPot(s, bill)) return pot;
  return (pot + raisedBy(s, c, bill) - billCost(c, bill)).clamp(
    0,
    c.tunables.potMax,
  );
}

/// How far [bill] is from affordable with its funder: 0 when it fits, when
/// it is not the player's, and when the career has no pot.
int shortBy(CareerState s, ContentPack c, Bill bill) => usesPot(s, bill)
    ? max(0, _shortfall(s, c, bill) - raisedBy(s, c, bill))
    : 0;

/// Whether the player may settle who pays now: the actions phase, on their
/// own bill, in a career with a pot.
bool canFund(CareerState s) {
  final bill = s.currentBill;
  return s.phase == WeekPhase.actions && bill != null && usesPot(s, bill);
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
  final tax = usesPot(s, bill) ? _tax(c, bill.funderId) : null;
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

/// The stats [funderId]'s tax would take over a line the election punishes
/// ([populistStats]) if [bill] passed. Empty when it takes none over, and when
/// the bill passed without it would bring that penalty anyway: it comes once.
/// [funderVotes] leaves this out.
Set<Stat> funderPopulist(
  CareerState s,
  ContentPack c,
  Bill bill,
  String? funderId,
) {
  final tax = _tax(c, funderId);
  if (tax == null || !usesPot(s, bill)) return const {};
  final deltas = <Stat, double>{};
  for (final id in [...bill.clauseIds, ...bill.riderClauseIds]) {
    c.clause(id).effects.forEach((x, v) => deltas[x] = (deltas[x] ?? 0) + v);
  }
  // In the order a vote applies them: the clauses, then the tax.
  final without = s.world.apply(deltas);
  return populistStats(without, c.tunables).isNotEmpty
      ? const {}
      : populistStats(without.apply(tax.effects), c.tunables);
}

// --------------------------------------------------------------- effects

/// What passing [bill] does to the public purse and to whoever paid: the pot
/// is charged, and the player's funder has its effect. Changes nothing for a
/// bill the pot does not pay for. Call once, after the bill passes. Draws
/// nothing.
CareerState payForBill(CareerState s, ContentPack c, Bill bill) {
  if (!usesPot(s, bill)) return s;
  // Before the deal is logged: from then on its donor counts as used.
  final raised = raisedBy(s, c, bill);
  final out = s.copyWith(pot: potAfter(s, c, bill));
  final tax = _tax(c, bill.funderId);
  if (tax != null) return _applyTax(out, c, bill, tax, raised);
  final donor = dealDonorId(bill.funderId);
  // A deal no longer on offer is nobody's.
  return donor != null && _dealDonors(s, c).contains(donor)
      ? _applyDeal(out, c, bill, donor, raised)
      : out;
}

/// [tax] takes effect: on the world, on public opinion and on how this
/// term's places feel. It is no burden, so no place organises over it.
CareerState _applyTax(
  CareerState s,
  ContentPack c,
  Bill bill,
  FunderDef tax,
  int raised,
) {
  final before = s.resources.publicOpinion;
  final opinion = (before + tax.opinion).clamp(0, 100);
  return s.copyWith(
    world: s.world.apply(tax.effects),
    resources: s.resources.copyWith(publicOpinion: opinion),
    places: {
      for (final MapEntry(key: id, value: state) in s.places.entries)
        id: state.copyWith(
          mood: (state.mood + (tax.mood[c.place(id).wealth] ?? 0)).clamp(
            -100,
            100,
          ),
        ),
    },
    log: [
      ...s.log,
      LogEntry(
        kind: LogKind.taxed,
        week: s.week,
        tier: s.tier,
        billId: bill.id,
        data: {
          'funderId': tax.id,
          'raised': raised,
          'opinionDelta': opinion - before,
        },
      ),
    ],
  );
}

/// [donorId] pays: nobody is taxed, and the player has evidence, heat and a
/// debt to show for it.
CareerState _applyDeal(
  CareerState s,
  ContentPack c,
  Bill bill,
  String donorId,
  int raised,
) {
  final t = c.tunables;
  final donor = donorCharacter(s, donorId);
  return s.copyWith(
    resources: s.resources.copyWith(
      heat: (s.resources.heat + t.dealHeat).clamp(0, 100),
    ),
    ious: [
      ...s.ious,
      Iou(
        id: 'iou${s.ious.length}',
        creditorId: donor.id,
        debtorId: 'player',
        demandTag: c.donor(donorId).demandTag,
      ),
    ],
    evidence: [
      ...s.evidence,
      Evidence(
        id: 'ev${s.evidence.length}',
        kind: LogKind.corporateDeal.name,
        characterId: donor.id,
        severity: t.dealSeverity,
        week: s.week,
        tier: s.tier,
      ),
    ],
    log: [
      ...s.log,
      LogEntry(
        kind: LogKind.corporateDeal,
        week: s.week,
        tier: s.tier,
        characterId: donor.id,
        billId: bill.id,
        data: {'donorId': donorId, 'raised': raised},
      ),
    ],
  );
}

/// Up to three log entries for the ending: the taxes and deals that paid for
/// bills, from every tier. The largest raised first, then the latest. Empty
/// when the career has no pot.
List<LogEntry> whoPaidForIt(CareerState s) {
  if (s.pot == null) return const [];
  final paid = [
    for (final (i, e) in s.log.indexed)
      if (e.kind == LogKind.taxed || e.kind == LogKind.corporateDeal) (i, e),
  ];
  int raised(LogEntry e) => (e.data['raised'] as int?) ?? 0;
  paid.sort((a, b) {
    final r = raised(b.$2).compareTo(raised(a.$2));
    return r != 0 ? r : b.$1.compareTo(a.$1);
  });
  return [for (final p in paid.take(3)) p.$2];
}
