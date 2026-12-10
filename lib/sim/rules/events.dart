import '../content/content.dart';
import '../model/career.dart';
import '../rng.dart';
import 'places.dart';

/// Draws this week's event (weighted, never repeating within a career) and
/// applies it. Does not choose the week's bill; see [resolveWeekBillTemplate].
CareerState drawWeekEvent(CareerState s, ContentPack c) {
  final pool = [
    for (final e in c.eventsFor(s.tier))
      if (!s.seenEventIds.contains(e.id)) e,
  ];
  if (pool.isEmpty) {
    return s.copyWith(currentEventId: null, crisisTag: null);
  }
  double weight(EventDef e) {
    var w = e.baseWeight;
    e.weightIfBelow.forEach((stat, t) {
      if (s.world[stat] < t) w *= 2;
    });
    e.weightIfAbove.forEach((stat, t) {
      if (s.world[stat] > t) w *= 2;
    });
    return w;
  }

  final rng = SimRng(s.rngState);
  final e = rng.weighted(pool, weight);
  return s.copyWith(
    rngState: rng.state,
    world: s.world.apply(e.statEffects),
    resources: s.resources.copyWith(
      publicOpinion: (s.resources.publicOpinion + e.opinionDelta).clamp(0, 100),
    ),
    currentEventId: e.id,
    crisisTag: e.crisisTag,
    seenEventIds: [...s.seenEventIds, e.id],
    log: [
      ...s.log,
      if (e.crisisTag != null)
        LogEntry(
          kind: LogKind.crisis,
          week: s.week,
          tier: s.tier,
          data: {'eventId': e.id, 'crisisTag': e.crisisTag},
        ),
    ],
  );
}

/// The bill template for this week, per the schedule slot. Crisis slots take
/// the current event's bill when there is a crisis; otherwise a template of
/// the slot's sponsor not yet passed or failed (repeats only when exhausted).
({String templateId, int rngState}) resolveWeekBillTemplate(
  CareerState s,
  ContentPack c,
) {
  final slot = s.billSchedule[s.week - 1];
  if (slot == 'crisisOrPlayer' && s.crisisTag != null) {
    final id = s.currentEventId == null
        ? null
        : c.event(s.currentEventId!).spawnsBillTemplateId;
    if (id != null) return (templateId: id, rngState: s.rngState);
  }
  final sponsor = slot == 'rival' ? 'rival' : 'player';
  var all = [
    for (final b in c.billsFor(s.tier))
      if (b.sponsor == sponsor) b,
  ];
  if (slot == 'sited' && s.places.isNotEmpty) {
    // Only templates that can carry a site; any player template if none can.
    final sited = [
      for (final b in all)
        if (poolsSite(c, b)) b,
    ];
    if (sited.isNotEmpty) all = sited;
  }
  final used = {
    for (final b in [...s.passedBills, ...s.failedBills]) b.templateId,
  };
  final fresh = [
    for (final b in all)
      if (!used.contains(b.id)) b,
  ];
  final rng = SimRng(s.rngState);
  final pick = rng.pick(fresh.isEmpty ? all : fresh);
  return (templateId: pick.id, rngState: rng.state);
}
