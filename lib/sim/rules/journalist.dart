import '../content/content.dart';
import '../model/career.dart';
import '../rng.dart';

/// Week-end heat decay and the journalist's chance to publish evidence.
CareerState journalistRoll(CareerState s, ContentPack c) {
  final t = c.tunables;
  final heat = (s.resources.heat - t.heatDecayPerWeek).clamp(0, 100);
  var out = s.copyWith(resources: s.resources.copyWith(heat: heat));
  if (heat < t.journalistHeatFloor) return out;

  Evidence? target;
  for (final e in out.evidence) {
    if (!e.published && (target == null || e.severity > target.severity)) {
      target = e;
    }
  }
  if (target == null) return out;

  final p = (t.journalistBase + heat * t.journalistPerHeat).clamp(
    0.0,
    t.journalistMax,
  );
  final rng = SimRng(out.rngState);
  final hit = rng.chance(p);
  out = out.copyWith(rngState: rng.state);
  if (!hit) return out;

  final scandals = [
    ...out.scandals,
    Scandal(evidenceId: target.id, severity: target.severity, week: out.week),
  ];
  final total = scandals.fold<int>(0, (a, x) => a + x.severity);
  final disgraced = total >= t.disgraceSeverity;
  return out.copyWith(
    evidence: [
      for (final e in out.evidence)
        e.id == target.id ? e.copyWith(published: true) : e,
    ],
    scandals: scandals,
    resources: out.resources.copyWith(
      publicOpinion:
          (out.resources.publicOpinion -
                  target.severity * t.scandalOpinionPerSeverity)
              .clamp(0, 100),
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
      LogEntry(
        kind: LogKind.scandalPublished,
        week: out.week,
        characterId: target.characterId,
        data: {'evidenceId': target.id, 'severity': target.severity},
      ),
      if (disgraced) LogEntry(kind: LogKind.disgraced, week: out.week),
    ],
  );
}
