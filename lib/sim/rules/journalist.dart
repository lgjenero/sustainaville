import 'dart:math';

import '../content/content.dart';
import '../content/tunables.dart';
import '../model/career.dart';
import '../rng.dart';
import 'background.dart';
import 'lines.dart';
import 'money.dart';
import 'seats.dart';

/// The journalist's chance this week to publish one piece of evidence
/// ([leaked] or not) at [heat]: capped at `journalistMax`, then the
/// background's `publishChance` added, within 0..1. At tier 1 the
/// journalist's trust and leaks play no part.
double publishChance(
  CareerState s,
  ContentPack c, {
  required int heat,
  required bool leaked,
}) {
  final t = c.tunables;
  final full = s.tier >= 2;
  final journalist = s.characters
      .where((x) => x.id == s.journalistId)
      .firstOrNull;
  final trust = full ? journalist?.trust ?? 0 : 0;
  final p =
      (t.journalistBase +
              t.journalistTierBase[s.tier - 1] +
              heat * t.journalistPerHeat -
              trust * t.journalistTrustFactor +
              (full && leaked ? t.leakedChanceBonus : 0.0))
          .clamp(0.0, t.journalistMax);
  return (p + effectsOf(s, c).publishChance).clamp(0.0, 1.0);
}

bool _isDeal(Evidence e) => e.kind == LogKind.corporateDeal.name;

/// The corporate deals the Courier has yet to find: made at any tier, not
/// published and not paid to stay quiet.
List<Evidence> hiddenDeals(CareerState s) => [
  for (final e in s.evidence)
    if (_isDeal(e) && !e.published && !e.buried) e,
];

/// Whether the Courier finding a deal now would end the career: every hidden
/// one's story, on top of those already out. [another]: as if one more deal
/// had been made.
bool dealsWouldDisgrace(CareerState s, ContentPack c, {bool another = false}) {
  final t = c.tunables;
  final total = [
    for (final x in s.playerScandals) x.severity,
    for (final e in hiddenDeals(s)) e.severity,
    if (another) t.dealSeverity,
  ].fold<int>(0, (a, x) => a + x);
  return total >= t.disgraceAt(s.tier);
}

/// Week-end heat decay and the journalist's chance to publish evidence.
CareerState journalistRoll(CareerState s, ContentPack c) {
  final t = c.tunables;
  final heat = (s.resources.heat - t.heatDecayPerWeek).clamp(0, 100);
  var out = s.copyWith(resources: s.resources.copyWith(heat: heat));
  // Tier 1 keeps the exact M1 path: the journalist cannot be met there, so
  // their trust and leaked evidence play no part.
  final full = out.tier >= 2;
  final belowFloor = heat < t.journalistHeatFloor;

  // Leaked evidence is the journalist's first pick and ignores the heat
  // floor; otherwise the most severe unpublished, unburied evidence of any
  // tier. A corporate deal ignores the floor too, at every tier: keeping cool
  // hides a bribe, but a bill somebody else paid for is there to be read.
  Evidence? target;
  Evidence? deal;
  for (final e in out.evidence) {
    if (e.published || e.buried) continue;
    bool beats(Evidence? best) =>
        best == null ||
        (full && e.leaked && !best.leaked) ||
        ((!full || e.leaked == best.leaked) && e.severity > best.severity);
    if (_isDeal(e) && beats(deal)) deal = e;
    if (belowFloor && !(full && e.leaked) && !_isDeal(e)) continue;
    if (beats(target)) target = e;
  }
  if (target == null) return out;

  // A deal gets out at its own least chance, and no story that is less
  // likely than that to run keeps one in.
  var p = publishChance(out, c, heat: heat, leaked: target.leaked);
  if (deal != null && p < t.dealPublishChance) {
    target = deal;
    p = t.dealPublishChance;
  }
  final rng = SimRng(out.rngState);
  final hit = rng.chance(p);
  out = out.copyWith(rngState: rng.state);
  if (!hit) return out;

  // Whoever finds one deal finds them all: the same books hold the rest.
  final told = [
    target,
    if (_isDeal(target))
      for (final e in hiddenDeals(out))
        if (e.id != target.id) e,
  ];
  final toldIds = {for (final e in told) e.id};
  final gravest = told.fold<int>(0, (a, e) => max(a, e.severity));

  // A term costs what its worst story costs, whatever order they break in.
  final worst = out.playerScandals
      .where((x) => x.tier == out.tier)
      .fold<int>(0, (a, x) => max(a, x.severity));
  final opinionLost = max(0, gravest - worst) * t.scandalOpinionPerSeverity;
  final scandals = [
    ...out.scandals,
    for (final e in told)
      Scandal(
        evidenceId: e.id,
        severity: e.severity,
        week: out.week,
        tier: out.tier,
      ),
  ];
  final total = scandals
      .where((x) => x.subjectId == null)
      .fold<int>(0, (a, x) => a + x.severity);
  final disgraced = total >= t.disgraceAt(out.tier);
  return out.copyWith(
    evidence: [
      for (final e in out.evidence)
        toldIds.contains(e.id) ? e.copyWith(published: true) : e,
    ],
    scandals: scandals,
    resources: out.resources.copyWith(
      publicOpinion: (out.resources.publicOpinion - opinionLost).clamp(0, 100),
      heat: (heat - t.scandalHeatRelief).clamp(0, 100),
    ),
    characters: [
      for (final ch in out.characters)
        ch.incorruptible
            ? ch.copyWith(
                trust: (ch.trust + t.scandalIncorruptibleTrust).clamp(
                  -100,
                  100,
                ),
              )
            : ch,
    ],
    ending: disgraced ? Ending.disgraced : out.ending,
    phase: disgraced ? WeekPhase.ended : out.phase,
    log: [
      ...out.log,
      for (final (i, e) in told.indexed)
        LogEntry(
          kind: LogKind.scandalPublished,
          week: out.week,
          tier: out.tier,
          characterId: e.characterId,
          data: {
            'evidenceId': e.id,
            'severity': e.severity,
            'opinionLost': i == 0 ? opinionLost : 0,
          },
        ),
      if (disgraced)
        LogEntry(kind: LogKind.disgraced, week: out.week, tier: out.tier),
    ],
  );
}

/// The evidence a `scandalPublished` log entry [e] reported, if known.
Evidence? scandalEvidence(CareerState s, LogEntry e) {
  final id = e.data['evidenceId'];
  return s.evidence.where((x) => x.id == id).firstOrNull;
}

/// The log entry of the deal that left evidence [ev]: same kind, tier, week
/// and character.
LogEntry? scandalDealEntry(CareerState s, Evidence ev) => s.log
    .where(
      (x) =>
          x.kind.name == ev.kind &&
          x.tier == ev.tier &&
          x.week == ev.week &&
          x.characterId == ev.characterId,
    )
    .firstOrNull;

/// Money (in k) behind the deal that left [ev]: the money offered, the
/// donation taken or the rider's budget cost. Null when unknown, and for a
/// bill a donor paid for: what that came to is never told.
int? scandalDealAmount(CareerState s, ContentPack c, Evidence ev) {
  if (ev.kind == LogKind.corporateDeal.name) return null;
  final deal = scandalDealEntry(s, ev);
  if (deal == null) return null;
  final amount = deal.data['amount'];
  if (amount is int) return amount;
  final donorId = deal.data['donorId'];
  if (donorId is String) {
    return c.donors.where((d) => d.id == donorId).firstOrNull?.amount;
  }
  final clauseId = deal.data['clauseId'];
  if (clauseId is String) {
    return c.clauses.where((x) => x.id == clauseId).firstOrNull?.budgetCost;
  }
  return null;
}

/// The Courier's headline for a `scandalPublished` log entry [e], from the
/// `scandal_headline` lines (journalist's overrides first). `{name}` is the
/// player, in capitals; `{amount}` and `{clause}` come from the deal. A
/// story about a site has its own lines, where `{place}` is where it went
/// and `{clause}` what was built there, not the clause's title. So has one
/// about a bill a donor paid for, where `{donor}` is who paid. The pick is
/// seeded from the career seed and the evidence, so it is stable.
String scandalHeadline(CareerState s, ContentPack c, LogEntry e) {
  final ev = scandalEvidence(s, e);
  final player = s.characters.firstWhere((x) => x.id == s.playerId);
  final journalist = s.characters
      .where((x) => x.id == s.journalistId)
      .firstOrNull;
  final amount = ev == null || ev.kind == LogKind.sited.name
      ? null
      : scandalDealAmount(s, c, ev);
  final clauseId = ev == null
      ? null
      : scandalDealEntry(s, ev)?.data['clauseId'];
  final clause = clauseId is String
      ? c.clauses.where((x) => x.id == clauseId).firstOrNull
      : null;
  final index = ev == null ? s.log.indexOf(e) : s.evidence.indexOf(ev);
  final siteId = ev?.kind == LogKind.sited.name
      ? scandalDealEntry(s, ev!)?.data['placeId']
      : null;
  final place = siteId is String
      ? c.places.where((p) => p.id == siteId).firstOrNull
      : null;
  final donor = ev?.kind == LogKind.corporateDeal.name
      ? s.characters.where((x) => x.id == ev!.characterId).firstOrNull
      : null;
  return renderLine(
    c.lines,
    journalist?.archetypeId ?? '',
    ev?.kind == LogKind.sited.name
        ? 'scandal_headline_sited'
        : donor != null
        ? 'scandal_headline_deal'
        : 'scandal_headline',
    {
      if (donor != null) 'donor': donor.name.toUpperCase(),
      if (place != null) 'place': place.name.toUpperCase(),
      'name': player.name.toUpperCase(),
      'title': seatTitle(s.tier),
      'amount': amount == null ? 'A' : formatMoney(amount),
      if (clause != null)
        'clause':
            (place == null ? clause.title : clause.site?.noun ?? clause.title)
                .toUpperCase(),
    },
    SimRng(s.seed ^ (0x5CA4D1 + index)),
  );
}

/// The rival digs into your past: from tier 2, while the rival stands, with
/// chance `rivalDigChance` per unpublished, unburied, unleaked evidence item
/// (at most 3 count), one of them is marked leaked. Its opinion cost lands
/// only when the journalist publishes it.
CareerState rivalDigRoll(CareerState s, ContentPack c) {
  if (s.tier < 2 || s.rivalDestroyed || s.phase == WeekPhase.ended) return s;
  final t = c.tunables;
  final pool = [
    for (final e in s.evidence)
      if (!e.published && !e.buried && !e.leaked) e,
  ];
  if (pool.isEmpty) return s;
  final rng = SimRng(s.rngState);
  final hit = rng.chance(t.rivalDigChance * pool.length.clamp(0, 3));
  final found = hit ? pool[rng.nextInt(pool.length)] : null;
  final out = s.copyWith(rngState: rng.state);
  if (found == null) return out;
  return out.copyWith(
    evidence: [
      for (final e in out.evidence)
        e.id == found.id ? e.copyWith(leaked: true) : e,
    ],
    log: [
      ...out.log,
      LogEntry(
        kind: LogKind.rivalDug,
        week: out.week,
        tier: out.tier,
        characterId: out.rivalId,
        data: {'evidenceId': found.id},
      ),
    ],
  );
}
