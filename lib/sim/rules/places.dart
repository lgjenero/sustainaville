import '../content/content.dart';
import '../content/tunables.dart';
import '../model/career.dart';
import '../model/world.dart';
import '../rng.dart';

/// Salts the stream places are dealt from, so seating councillors draws
/// nothing from the career's own stream: every seed keeps its cast, bills
/// and events. Mixed with the seed and the tier.
const placesSalt = 0x91ACE5;

/// A fresh state for each of [tier]'s places: its starting burden, no mood.
/// Empty when the pack has no places for the tier.
Map<String, PlaceState> startPlaces(ContentPack c, int tier) => {
  for (final p in c.placesFor(tier)) p.id: PlaceState(burden: p.burden),
};

/// [councillors] seated at [tier]'s places, one each. A councillor whose
/// archetype lists a free place takes one of those (in councillor order);
/// the rest are dealt what remains. Draws only from [rng].
List<SimCharacter> assignPlaces(
  List<SimCharacter> councillors,
  ContentPack c,
  int tier,
  SimRng rng,
) {
  final free = [for (final p in c.placesFor(tier)) p.id];
  if (free.isEmpty) return councillors;
  final seat = <String, String>{};
  for (final ch in councillors) {
    final home = [
      for (final a in c.archetypes.where((a) => a.id == ch.archetypeId))
        for (final id in a.places)
          if (free.contains(id)) id,
    ];
    if (home.isEmpty) continue;
    final id = rng.pick(home);
    free.remove(id);
    seat[ch.id] = id;
  }
  for (final ch in councillors) {
    if (seat.containsKey(ch.id) || free.isEmpty) continue;
    final id = rng.pick(free);
    free.remove(id);
    seat[ch.id] = id;
  }
  return [for (final ch in councillors) ch.copyWith(placeId: seat[ch.id])];
}

// ---------------------------------------------------------------- siting

/// The places in play this tier, in content order. Empty when the career has
/// none, which makes every rule below inert.
List<PlaceDef> _inPlay(CareerState s, ContentPack c) => [
  for (final p in c.placesFor(s.tier))
    if (s.places.containsKey(p.id)) p,
];

/// A place's [name] inside a sentence: "The uplands" becomes "the uplands".
String placeInSentence(String name) =>
    name.startsWith('The ') ? 't${name.substring(1)}' : name;

/// [placeId]'s clout, 3 once it has organised.
int effectiveClout(CareerState s, ContentPack c, String placeId) =>
    (s.places[placeId]?.organised ?? false) ? 3 : c.place(placeId).clout;

/// The election points a place's [mood] is worth: its share of the voters,
/// the mood as a fraction, the turnout for its [clout] and
/// `siteElectionFactor`. The election's places term is the sum of these.
double placeElectionPoints(Tunables t, PlaceDef place, int clout, int mood) =>
    place.voters *
    (mood / 100) *
    t.siteTurnout[clout - 1] *
    t.siteElectionFactor;

/// The bill's one sited clause, or null: it has none, or the career has no
/// places.
ClauseDef? sitedClause(CareerState s, ContentPack c, Bill bill) {
  if (s.places.isEmpty) return null;
  for (final id in bill.clauseIds) {
    final clause = c.clause(id);
    if (clause.site != null) return clause;
  }
  return null;
}

/// The first of [template]'s pooled (non-rider) clauses that builds
/// something somewhere, or null.
String? firstSitedInPool(ContentPack c, BillTemplate template) {
  for (final id in template.clausePool) {
    final clause = c.clause(id);
    if (!clause.isRider && clause.site != null) return id;
  }
  return null;
}

/// Whether [template] can draw a sited clause.
bool poolsSite(ContentPack c, BillTemplate template) =>
    firstSitedInPool(c, template) != null;

/// Election points [clause] would change at [placeId] if it passed with the
/// player to blame: the places term's change (mood clamped), less what a
/// burden at a clout 3 place costs in public opinion. Negative costs votes.
double siteVotes(
  CareerState s,
  ContentPack c,
  ClauseDef clause,
  String placeId,
) {
  final t = c.tunables;
  final site = clause.site!;
  final place = c.place(placeId);
  final mood = s.places[placeId]?.mood ?? 0;
  final shift = site.size * t.siteMoodPerSize;
  final after = (site.kind == SiteKind.benefit ? mood + shift : mood - shift)
      .clamp(-100, 100);
  final clout = effectiveClout(s, c, placeId);
  var votes =
      placeElectionPoints(t, place, clout, after) -
      placeElectionPoints(t, place, clout, mood);
  if (site.kind != SiteKind.benefit && clout == 3) {
    votes -= t.siteCourierOpinion * t.electionOpinionFactor;
  }
  return votes;
}

/// The air and water a pollution of [size] costs a place that already holds
/// [burden]: the worse the place, the worse the harm.
double siteHarm(Tunables t, int size, int burden) =>
    size * burden * t.siteHarmFactor;

/// What [clause] would cost the world's air and water if it went to
/// [placeId] now: 0 unless it is pollution.
double siteAirCost(
  CareerState s,
  ContentPack c,
  ClauseDef clause,
  String placeId,
) => clause.site!.kind == SiteKind.pollution
    ? siteHarm(c.tunables, clause.site!.size, s.places[placeId]?.burden ?? 0)
    : 0;

/// Whether a [kind] of siting leaves evidence: pollution the player is
/// [blamed] for, at a place of effective [clout] 1 that already held
/// [burden] of `siteEvidenceBurden` or more.
bool siteLeavesEvidence(
  Tunables t,
  SiteKind kind, {
  required bool blamed,
  required int clout,
  required int burden,
}) =>
    blamed &&
    kind == SiteKind.pollution &&
    clout == 1 &&
    burden >= t.siteEvidenceBurden;

/// Whether [place] can organise at week-end: given a burden this term, not
/// yet organised, with burden and anger enough.
bool canOrganise(Tunables t, PlaceState place) =>
    place.burdened &&
    !place.organised &&
    place.burden >= t.organiseBurden &&
    place.mood <= t.organiseMood;

/// [placeId] as it would stand after [clause] went there. Blame moves the
/// mood; a burden always lands, and pollution adds its size to the burden.
PlaceState placeAfterSite(
  CareerState s,
  ContentPack c,
  ClauseDef clause,
  String placeId, {
  required bool blamed,
}) {
  final site = clause.site!;
  final place = s.places[placeId]!;
  final burden = site.kind != SiteKind.benefit;
  final shift = site.size * c.tunables.siteMoodPerSize;
  final mood = !blamed
      ? place.mood
      : (burden ? place.mood - shift : place.mood + shift).clamp(-100, 100);
  return place.copyWith(
    mood: mood,
    burden: site.kind == SiteKind.pollution
        ? (place.burden + site.size).clamp(0, 5)
        : place.burden,
    burdened: place.burdened || burden,
  );
}

bool _burden(ClauseDef clause) => clause.site!.kind != SiteKind.benefit;

/// The weakest of [candidates] for [clause]: the most votes (a benefit's
/// gain, a burden's smallest loss); ties go to the lowest clout, then the
/// highest burden, then content order.
String? _weakest(
  CareerState s,
  ContentPack c,
  ClauseDef clause,
  Iterable<PlaceDef> candidates,
) {
  String? best;
  double? bestVotes;
  for (final p in candidates) {
    final votes = siteVotes(s, c, clause, p.id);
    var better = best == null;
    if (!better) {
      if ((votes - bestVotes!).abs() > 1e-9) {
        better = votes > bestVotes;
      } else {
        final cl = effectiveClout(s, c, p.id);
        final bl = effectiveClout(s, c, best);
        if (cl != bl) {
          better = cl < bl;
        } else {
          better = s.places[p.id]!.burden > s.places[best]!.burden;
        }
      }
    }
    if (better) {
      best = p.id;
      bestVotes = votes;
    }
  }
  return best;
}

/// Where [bill]'s sited clause goes: the player's choice, else the weakest
/// place. A rival's bill ignores any choice and goes to the weakest of the
/// places that are not the rival's own. Null when there is no sited clause.
String? siteOf(CareerState s, ContentPack c, Bill bill) {
  final clause = sitedClause(s, c, bill);
  if (clause == null) return null;
  final all = _inPlay(s, c);
  if (bill.sponsor == 'rival') {
    final own = s.characters
        .where((ch) => ch.id == s.rivalId)
        .map((ch) => ch.placeId)
        .firstOrNull;
    return _weakest(s, c, clause, all.where((p) => p.id != own));
  }
  final chosen = bill.sitePlaceId;
  if (chosen != null && s.places.containsKey(chosen)) return chosen;
  return _weakest(s, c, clause, all);
}

/// Where the chief of staff suggests [bill]'s sited clause goes: the site it
/// starts at, whatever the player has picked since. Null for a rival's bill,
/// and when there is no sited clause.
String? suggestedSite(CareerState s, ContentPack c, Bill bill) =>
    bill.sponsor == 'rival'
    ? null
    : siteOf(s, c, bill.copyWith(sitePlaceId: null));

/// Whether the player may pick a site now: the actions phase, a bill that is
/// not the rival's, and a sited clause in it.
bool canChooseSite(CareerState s, ContentPack c) {
  final bill = s.currentBill;
  return s.phase == WeekPhase.actions &&
      bill != null &&
      bill.sponsor != 'rival' &&
      sitedClause(s, c, bill) != null;
}

/// The lean the bill's site gives [ch]: size x `siteLeanByClout` for their
/// place's clout, down for a burden and up for a benefit, if the clause is
/// sited at their place. Public, so estimates count it.
int siteLean(CareerState s, ContentPack c, Bill bill, SimCharacter ch) {
  final clause = sitedClause(s, c, bill);
  if (clause == null || ch.placeId == null) return 0;
  if (siteOf(s, c, bill) != ch.placeId) return 0;
  final clout = effectiveClout(s, c, ch.placeId!);
  final lean = clause.site!.size * c.tunables.siteLeanByClout[clout - 1];
  return _burden(clause) ? -lean : lean;
}

/// Whether [clauseIds] holds at most one sited clause. Always true when the
/// career has no places.
bool allowsOneSite(CareerState s, ContentPack c, Iterable<String> clauseIds) =>
    s.places.isEmpty ||
    clauseIds.where((id) => c.clause(id).site != null).length <= 1;

// --------------------------------------------------------------- effects

/// Whether the player answers for [bill]'s site: their own bill, a crisis
/// bill, or a rival's they voted for.
bool _blamed(Bill bill, bool playerYes) => bill.sponsor != 'rival' || playerYes;

/// What a passed [bill]'s sited clause does to the place it goes to, with
/// the player's vote [playerYes]. Resolves the site first and stores it in
/// the passed bill (and the current one) so the recap agrees. Blame moves
/// the mood; a burden always lands on the place and, for pollution, on air
/// and water. Draws nothing. [s] is unchanged without a sited clause.
CareerState applySite(
  CareerState s,
  ContentPack c,
  Bill bill, {
  required bool playerYes,
}) {
  final clause = sitedClause(s, c, bill);
  final placeId = siteOf(s, c, bill);
  if (clause == null || placeId == null) return s;
  final t = c.tunables;
  final site = clause.site!;
  final blamed = _blamed(bill, playerYes);
  final place = s.places[placeId]!;
  final clout = effectiveClout(s, c, placeId);
  final burden = site.kind != SiteKind.benefit;
  final pollution = site.kind == SiteKind.pollution;

  final next = placeAfterSite(s, c, clause, placeId, blamed: blamed);

  var world = s.world;
  double? airDelta;
  if (pollution) {
    world = world.apply({Stat.airWater: -siteHarm(t, site.size, place.burden)});
    // What the clamp left of the harm, not what was asked for.
    airDelta = world.airWater - s.world.airWater;
  }

  var resources = s.resources;
  int? opinionDelta;
  if (blamed && burden && clout == 3) {
    final before = resources.publicOpinion;
    final after = (before - t.siteCourierOpinion).clamp(0, 100);
    opinionDelta = after - before;
    resources = resources.copyWith(publicOpinion: after);
  }

  final evidence = [...s.evidence];
  if (siteLeavesEvidence(
    t,
    site.kind,
    blamed: blamed,
    clout: clout,
    burden: place.burden,
  )) {
    evidence.add(
      Evidence(
        id: 'ev${evidence.length}',
        kind: LogKind.sited.name,
        severity: 1,
        week: s.week,
        tier: s.tier,
      ),
    );
  }

  Bill stamp(Bill b) => b.id == bill.id ? b.copyWith(sitePlaceId: placeId) : b;
  return s.copyWith(
    places: {...s.places, placeId: next},
    world: world,
    resources: resources,
    evidence: evidence,
    passedBills: [for (final b in s.passedBills) stamp(b)],
    currentBill: s.currentBill == null ? null : stamp(s.currentBill!),
    log: [
      ...s.log,
      LogEntry(
        kind: LogKind.sited,
        week: s.week,
        tier: s.tier,
        billId: bill.id,
        data: {
          'clauseId': clause.id,
          'placeId': placeId,
          'kind': site.kind.name,
          'size': site.size,
          'blamed': blamed,
          'opinionDelta': ?opinionDelta,
          'airDelta': ?airDelta,
        },
      ),
    ],
  );
}

/// Week-end: each place given pollution or an eyesore this term, still
/// unorganised, with burden and anger enough, organises with chance
/// `organiseChance`. It then counts as clout 3 and the player loses
/// `organiseOpinion` public opinion. Draws only for eligible places.
CareerState organiseRoll(CareerState s, ContentPack c) {
  final t = c.tunables;
  final eligible = [
    for (final e in s.places.entries)
      if (canOrganise(t, e.value)) e.key,
  ];
  if (eligible.isEmpty) return s;
  final rng = SimRng(s.rngState);
  final places = {...s.places};
  final log = [...s.log];
  var opinion = s.resources.publicOpinion;
  for (final id in eligible) {
    if (!rng.chance(t.organiseChance)) continue;
    places[id] = places[id]!.copyWith(organised: true);
    opinion = (opinion - t.organiseOpinion).clamp(0, 100);
    log.add(
      LogEntry(
        kind: LogKind.placeOrganised,
        week: s.week,
        tier: s.tier,
        data: {'placeId': id},
      ),
    );
  }
  return s.copyWith(
    rngState: rng.state,
    places: places,
    resources: s.resources.copyWith(publicOpinion: opinion),
    log: log,
  );
}

/// The election's places term: each place's [placeElectionPoints] at its
/// mood and current clout, summed. 0 with no places.
double placesTerm(CareerState s, ContentPack c) {
  var sum = 0.0;
  for (final e in s.places.entries) {
    sum += placeElectionPoints(
      c.tunables,
      c.place(e.key),
      effectiveClout(s, c, e.key),
      e.value.mood,
    );
  }
  return sum;
}

/// Up to three `sited` log entries for the ending: the pollution and
/// eyesores that passed, blamed or not, from every tier. Pollution first,
/// then the larger, then the latest. Benefits never appear. With [tier],
/// only that tier's; with [blamedOnly], only those the player answers for.
List<LogEntry> whoLivesWithIt(
  CareerState s, {
  int? tier,
  bool blamedOnly = false,
}) {
  final burdens = [
    for (var i = 0; i < s.log.length; i++)
      if (s.log[i].kind == LogKind.sited &&
          (tier == null || s.log[i].tier == tier) &&
          (!blamedOnly || s.log[i].data['blamed'] == true) &&
          s.log[i].data['kind'] != SiteKind.benefit.name)
        (i, s.log[i]),
  ];
  int rank(LogEntry e) => e.data['kind'] == SiteKind.pollution.name ? 0 : 1;
  burdens.sort((a, b) {
    final r = rank(a.$2).compareTo(rank(b.$2));
    if (r != 0) return r;
    final size = ((b.$2.data['size'] as int?) ?? 0).compareTo(
      (a.$2.data['size'] as int?) ?? 0,
    );
    return size != 0 ? size : b.$1.compareTo(a.$1);
  });
  return [for (final b in burdens.take(3)) b.$2];
}
