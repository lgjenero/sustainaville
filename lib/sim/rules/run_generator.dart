import 'dart:math' show min;

import '../content/content.dart';
import '../content/tunables.dart';
import '../model/career.dart';
import '../rng.dart';
import 'background.dart';
import 'places.dart';

const _playerId = 'player';

/// One bill slot per week of a [weeks]-week term: the rival's bill in week 2
/// and every third week after, a crisis (or the player's bill) in week 3, a
/// player bill with a sited clause in week 4, the player's bill otherwise.
List<String> billScheduleFor(int weeks) => [
  for (var w = 1; w <= weeks; w++)
    if (w == 3)
      'crisisOrPlayer'
    else if (w == 4)
      'sited'
    else if (w % 3 == 2)
      'rival'
    else
      'player',
];

/// A price drawn from [a]'s, or none for an archetype without prices (a
/// journalist, whose price is only whether money moves them).
PriceDef drawPrice(SimRng rng, Archetype a) =>
    a.prices.isEmpty ? const PriceDef(kind: 'none') : rng.pick(a.prices);

/// Builds a fresh tier-1 career deterministically from [seed]. The
/// background ([backgroundOr]) is applied after every draw, so it never
/// changes the cast, bills or events a seed gives.
CareerState generateCareer({
  required ContentPack content,
  required int seed,
  String backgroundId = defaultBackgroundId,
}) {
  final rng = SimRng(seed);
  final t = content.tunables;
  var next = 0;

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
    );
  }

  List<Archetype> byRole(String role) => [
    for (final a in content.archetypesFor(1))
      if (a.role == role) a,
  ];

  final councillors = [
    for (final a in rng.sample(byRole('councillor'), 4)) draw(a),
  ];
  final rival = rng.pick(councillors);
  final chief = draw(rng.pick(byRole('chief')));
  final journalist = draw(rng.pick(byRole('journalist')));
  // A career meets a sample of the tier's donor pool, like the chamber.
  final donorPool = content.donorsFor(1);
  final donors = [
    for (final d in rng.sample(
      donorPool,
      min(t.donorsPerTier, donorPool.length),
    ))
      draw(content.archetype(d.archetypeId))
          .copyWith(donorId: d.id, factionId: d.factionId),
  ];

  const player = SimCharacter(
    id: _playerId,
    archetypeId: _playerId,
    name: 'You',
    bio: '',
    role: 'player',
    price: PriceDef(kind: 'none'),
    fear: 'voters',
  );

  // Seated last, from their own stream, so nothing else a seed draws moves.
  final seated = {
    for (final ch in assignPlaces(
      councillors,
      content,
      1,
      SimRng(seed ^ placesSalt ^ 1),
    ))
      ch.id: ch,
  };
  final characters = [
    player,
    for (final ch in councillors) seated[ch.id]!,
    chief,
    journalist,
    ...donors,
  ];

  final state = CareerState(
    seed: seed,
    rngState: rng.state,
    week: 1,
    phase: WeekPhase.briefing,
    actionsLeft: t.actionsPerWeek,
    backgroundId: backgroundId,
    characters: characters,
    playerId: _playerId,
    rivalId: rival.id,
    chiefId: chief.id,
    journalistId: journalist.id,
    billSchedule: billScheduleFor(t.weeksFor(1)),
    worldStart: content.worldStart(1),
    world: content.worldStart(1),
    worldTarget: content.worldTarget(1),
    resources: Resources(money: t.startMoney, publicOpinion: t.startOpinion),
    knowledge: {for (final c in characters) c.id: const Knowledge()},
    places: startPlaces(content, 1),
    pot: content.funders.isEmpty ? null : 0,
  );
  return applyBackground(state, backgroundOr(content, backgroundId));
}
