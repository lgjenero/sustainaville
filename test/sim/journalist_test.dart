import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/journalist.dart';

import 'fixture.dart';
import 'lean_helpers.dart';

void main() {
  final base = loadFixturePack();
  // Forces a hit whenever heat is at or above the floor.
  final sure = base.copyWith(
    tunables: base.tunables.copyWith(
      journalistBase: 1,
      journalistMax: 1,
      journalistHeatFloor: 20,
    ),
  );
  // No heat floor, so stacked rolls keep landing as heat drains.
  final always = sure.copyWith(
    tunables: sure.tunables.copyWith(journalistHeatFloor: 0),
  );
  Evidence ev(String id, int sev) =>
      Evidence(id: id, kind: 'dirtyDonation', severity: sev, week: 1);
  CareerState state({int heat = 50, List<Evidence>? evidence}) {
    final s = neutralState(sure);
    return s.copyWith(
      resources: s.resources.copyWith(heat: heat, publicOpinion: 50),
      evidence: evidence ?? [ev('a', 1), ev('b', 3), ev('c', 2)],
    );
  }

  test('no publication below the heat floor', () {
    final s = state(heat: 20); // decays to 15 < 20
    final n = journalistRoll(s, sure);
    expect(n.scandals, isEmpty);
    expect(n.resources.heat, 15);
    expect(n.evidence.every((e) => !e.published), isTrue);
  });

  test('publishes the most severe evidence first', () {
    final n = journalistRoll(state(), sure);
    expect(n.scandals.single.evidenceId, 'b');
    expect(n.evidence.firstWhere((e) => e.id == 'b').published, isTrue);
    expect(
      n.resources.publicOpinion,
      50 - 3 * sure.tunables.scandalOpinionPerSeverity,
    );
    expect(n.resources.heat, 50 - 5 - sure.tunables.scandalHeatRelief);
    expect(n.log.last.kind, LogKind.scandalPublished);
    final n2 = journalistRoll(n, sure);
    expect(n2.scandals.last.evidenceId, 'c');
  });

  test('incorruptible characters lose trust', () {
    var s = state();
    final id = s.characters.first.id;
    s = s.copyWith(
      characters: [
        for (final c in s.characters)
          c.copyWith(incorruptible: c.id == id, trust: 0),
      ],
    );
    final n = journalistRoll(s, sure);
    expect(
      n.characters.firstWhere((c) => c.id == id).trust,
      sure.tunables.scandalIncorruptibleTrust,
    );
    expect(
      n.characters.where((c) => c.id != id).every((c) => c.trust == 0),
      isTrue,
    );
  });

  test('disgrace at threshold ends the career', () {
    final s = state(evidence: [ev('a', 3), ev('b', 3), ev('c', 2)]);
    final n = journalistRoll(
      journalistRoll(journalistRoll(s, always), always),
      always,
    );
    expect(n.ending, Ending.disgraced);
    expect(n.phase, WeekPhase.ended);
    expect(n.log.last.kind, LogKind.disgraced);
    final early = journalistRoll(journalistRoll(s, always), always);
    expect(early.ending, isNull);
  });

  test('resources stay in range under stacked scandals', () {
    var s = state(
      heat: 100,
      evidence: [for (var i = 0; i < 5; i++) ev('e$i', 3)],
    );
    for (var i = 0; i < 5; i++) {
      s = journalistRoll(s, always);
      expect(s.resources.publicOpinion, inInclusiveRange(0, 100));
      expect(s.resources.heat, inInclusiveRange(0, 100));
    }
    expect(s.scandals, hasLength(5));
  });
}
