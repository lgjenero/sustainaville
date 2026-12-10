import '../content/content.dart';
import '../content/tunables.dart';
import '../model/career.dart';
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
