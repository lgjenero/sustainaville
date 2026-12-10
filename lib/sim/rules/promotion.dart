import 'dart:math' show min;

import '../content/content.dart';
import '../content/tunables.dart';
import '../model/career.dart';
import '../model/world.dart';
import '../rng.dart';
import 'background.dart';
import 'places.dart';
import 'run_generator.dart';
import 'score.dart';

/// Seeds the stream that gives tier-1 characters their secrets when they
/// first climb, so tier-1 generation draws nothing extra (and stays the
/// same for a seed as it was before secrets existed).
const _tier1SecretsSalt = 0x5EC12E7;

/// Salts the stream a promotion draws from. The election that came before
/// reads its noise from `rngState` without advancing it, so drawing the new
/// chamber from `rngState` itself would tie both to the same draw.
const _promotionSalt = 0x9A0E1D3;

/// Roles that sit in, or hang around, one tier's chamber and leave it at
/// promotion. The chief and the journalist follow the player.
const _chamberRoles = {'councillor', 'donor', 'media', 'moderator'};

/// The next free character number: ids are `c<n>` and never reused.
int _nextCharacterNumber(CareerState s) {
  var next = 0;
  for (final ch in s.characters) {
    final m = RegExp(r'^c(\d+)$').firstMatch(ch.id);
    if (m != null) {
      final n = int.parse(m.group(1)!);
      if (n >= next) next = n + 1;
    }
  }
  return next;
}

/// A secret for a character from [a] (`secretChance`), drawn from [pool];
/// null when they carry none or the pool is empty.
String? _rollSecret(SimRng rng, Archetype? a, List<SecretDef> pool) {
  if (a == null || pool.isEmpty) return null;
  if (!rng.chance(a.secretChance)) return null;
  return rng.pick(pool).id;
}

/// Moves a career won at tier 1 or 2 up a tier: a fresh chamber, the same
/// people. Every character id survives; those who leave the chamber become
/// `retired` and are listed in `retiredIds`.
CareerState promoteCareer(CareerState s, ContentPack c) {
  if (s.tier >= 3) {
    throw ArgumentError.value(s.tier, 'tier', 'no tier above 3');
  }
  final t = c.tunables;
  final tier = s.tier + 1;
  // The career stream continues from this one's end (`rngState` below).
  final rng = SimRng(s.rngState ^ _promotionSalt);
  final secrets = c.secretsFor(tier);
  Archetype? archetypeOf(SimCharacter ch) =>
      c.archetypes.where((a) => a.id == ch.archetypeId).firstOrNull;

  // Tier-1 characters get their secrets now, from their own stream.
  var characters = s.characters;
  if (s.tier == 1) {
    final secretRng = SimRng(s.seed ^ _tier1SecretsSalt);
    characters = [
      for (final ch in characters)
        ch.id == s.playerId || ch.secretId != null
            ? ch
            : ch.copyWith(
                secretId: _rollSecret(secretRng, archetypeOf(ch), secrets),
              ),
    ];
  }

  var next = _nextCharacterNumber(s);
  SimCharacter draw(Archetype a) {
    final name = rng.pick(a.namePool);
    return SimCharacter(
      id: 'c${next++}',
      archetypeId: a.id,
      name: name.name,
      bio: rng.pick(a.bioPool),
      role: a.role,
      agenda: a.agenda,
      price: drawPrice(rng, a),
      fear: rng.pick(a.fears),
      incorruptible: a.incorruptible,
      patienceMax: a.patience,
      voice: name.voice,
      secretId: _rollSecret(rng, a, secrets),
    );
  }

  List<Archetype> byRole(String role) => [
    for (final a in c.archetypesFor(tier))
      if (a.role == role) a,
  ];

  // The chamber: the rival climbs unless destroyed; the rest is fresh.
  final oldCouncillors = [
    for (final ch in characters)
      if (ch.role == 'councillor' && ch.id != s.rivalId) ch,
  ];
  final keepRival = !s.rivalDestroyed;
  final fresh = [
    for (final a in rng.sample(byRole('councillor'), keepRival ? 3 : 4))
      draw(a),
  ];
  final rivalId = keepRival ? s.rivalId : rng.pick(fresh).id;

  // Donors: up to maxReturningDonors old councillors come back in a donor's
  // shoes.
  // A sample of the tier's pool, like the chamber; returning donors are
  // drawn from it.
  final donorPool = c.donorsFor(tier);
  final donorDefs = rng.sample(
    donorPool,
    min(t.donorsPerTier, donorPool.length),
  );
  final reuse = min(
    t.maxReturningDonors,
    min(donorDefs.length, oldCouncillors.length),
  );
  final reusedDefs = rng.sample(donorDefs, reuse);
  final returning = rng.sample(oldCouncillors, reuse);
  final donors = <SimCharacter>[];
  for (final d in donorDefs) {
    final a = c.archetype(d.archetypeId);
    final i = reusedDefs.indexOf(d);
    final ch = i < 0
        ? draw(a)
        : returning[i].copyWith(
            archetypeId: a.id,
            bio: rng.pick(a.bioPool),
            role: a.role,
            agenda: a.agenda,
            price: drawPrice(rng, a),
            fear: rng.pick(a.fears),
            incorruptible: a.incorruptible,
            patienceMax: a.patience,
          );
    donors.add(
      ch.copyWith(donorId: d.id, factionId: d.factionId, placeId: null),
    );
  }
  final returningIds = {for (final ch in returning) ch.id};

  final extras = [
    if (tier == 3) ...[
      draw(rng.pick(byRole('media'))),
      draw(rng.pick(byRole('moderator'))),
    ],
  ];

  // Faction ties for councillors new to tier 2+ (the rival's first climb).
  final factions = c.factions;
  SimCharacter tie(SimCharacter ch) =>
      factions.isNotEmpty && rng.chance(t.factionTieChance)
      ? ch.copyWith(factionId: rng.pick(factions).id)
      : ch;
  final chamber = [
    for (final ch in characters)
      if (keepRival && ch.id == s.rivalId) s.tier == 1 ? tie(ch) : ch,
    for (final ch in fresh) tie(ch),
  ];

  // Tier 3: every councillor sits for a party, and so does the player.
  String? playerPartyId = s.playerPartyId;
  var seated = chamber;
  if (tier == 3 && c.parties.isNotEmpty) {
    seated = [
      for (final ch in chamber)
        ch.copyWith(
          partyId: archetypeOf(ch)?.partyId ?? rng.pick(c.parties).id,
        ),
    ];
    playerPartyId = rng.pick(c.parties).id;
  }
  // Places are dealt afresh from their own stream, to a career that has
  // them; everyone outside the new chamber lets go of theirs.
  final places = s.places.isEmpty
      ? <String, PlaceState>{}
      : startPlaces(c, tier);
  if (s.places.isNotEmpty) {
    seated = assignPlaces(
      [for (final ch in seated) ch.copyWith(placeId: null)],
      c,
      tier,
      SimRng(s.seed ^ placesSalt ^ tier),
    );
  }
  final byId = {
    for (final ch in [...seated, ...donors]) ch.id: ch,
  };

  // Everyone else from the old chamber retires; no one is deleted.
  final retiring = [
    for (final ch in characters)
      if (_chamberRoles.contains(ch.role) && !byId.containsKey(ch.id)) ch.id,
  ];
  // Newcomers take the background's trust as they enter; anyone already in
  // the career keeps what they think of the player.
  final effects = effectsOf(s, c);
  final newcomers = [
    for (final ch in [...seated, ...donors, ...extras])
      if (!characters.any((x) => x.id == ch.id))
        withEntryTrust(
          ch,
          effects,
          rivalId: rivalId,
          journalistId: s.journalistId,
        ),
  ];
  final cast = [
    for (final ch in characters)
      byId[ch.id] ??
          (retiring.contains(ch.id)
              ? ch.copyWith(role: 'retired', placeId: null)
              : ch),
    ...newcomers,
  ];

  // The world keeps a share of the last tier's progress.
  final previous = s.tierScores.isEmpty ? tierScore(s) : s.tierScores.last;
  final start = c.worldStart(tier);
  final target = c.worldTarget(tier);
  final share = t.carryFactor * previous / 100;
  final world = start.apply({
    for (final stat in sustainabilityStats)
      stat: (target[stat] - start[stat]) * share,
  });

  final blend = t.promotionOpinionBlend;
  final opinion =
      (blend * s.resources.publicOpinion + (1 - blend) * t.startOpinion)
          .round();

  return s.copyWith(
    rngState: rng.state,
    tier: tier,
    week: 1,
    phase: WeekPhase.briefing,
    actionsLeft: t.actionsPerWeek,
    characters: cast,
    places: places,
    // Nothing carries over; a career without a pot stays without.
    pot: s.pot == null ? null : 0,
    rivalId: rivalId,
    // A fresh rival stands until destroyed in turn.
    rivalDestroyed: keepRival ? s.rivalDestroyed : false,
    billSchedule: billScheduleFor(t.weeksFor(tier)),
    currentBill: null,
    worldStart: start,
    world: world,
    worldTarget: target,
    resources: s.resources.copyWith(
      money: t.promotionMoney,
      publicOpinion: opinion,
    ),
    endorsements: const {},
    knowledge: {
      // What was learnt stays learnt, but last tier's leans are stale.
      for (final e in s.knowledge.entries)
        e.key: e.value.copyWith(leanKnownWeek: -1),
      // Someone in a new role has a new price and fear to learn; their
      // secret, and whether you offered to bury it, stay as they were.
      for (final id in returningIds)
        id: Knowledge(
          secretKnown: s.knowledge[id]?.secretKnown ?? false,
          secretBuried: s.knowledge[id]?.secretBuried ?? false,
        ),
      for (final ch in newcomers) ch.id: const Knowledge(),
    },
    meeting: null,
    lastMeeting: null,
    currentEventId: null,
    crisisTag: null,
    playerVote: null,
    donorsTapped: const {},
    partyLoyalty: tier == 3 ? t.partyLoyaltyStart : s.partyLoyalty,
    playerPartyId: playerPartyId,
    partyEndorsed: tier == 3 ? playerPartyId != null : s.partyEndorsed,
    retiredIds: [...s.retiredIds, ...retiring],
  );
}
