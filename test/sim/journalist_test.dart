import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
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

  group('scandal headline', () {
    /// A career where the player paid [amount]k to a councillor, and the
    /// journalist has just published it.
    (CareerState, LogEntry, SimCharacter) published(ContentPack pack) {
      final s0 = neutralState(pack);
      final ch = s0.characters.firstWhere((x) => x.role == 'councillor');
      final s = s0.copyWith(
        resources: s0.resources.copyWith(heat: 50),
        log: [
          LogEntry(
            kind: LogKind.moneyOffered,
            week: 1,
            characterId: ch.id,
            data: const {'amount': 15},
          ),
        ],
        evidence: [
          Evidence(
            id: 'ev0',
            kind: LogKind.moneyOffered.name,
            characterId: ch.id,
            severity: 3,
            week: 1,
          ),
        ],
      );
      final n = journalistRoll(s, pack);
      final e = n.log.lastWhere((x) => x.kind == LogKind.scandalPublished);
      return (n, e, ch);
    }

    ContentPack withHeadlines(List<String> lines) => sure.copyWith(
      lines: sure.lines.copyWith(
        lines: {...sure.lines.lines, 'scandal_headline': lines},
      ),
    );

    test('fills {name} with the player and {amount} with the deal', () {
      final pack = withHeadlines([
        "TOWN HALL CASH ROW: {name} 'CANNOT RECALL' {amount} PAYMENT",
      ]);
      final (s, e, _) = published(pack);
      final player = s.characters.firstWhere((x) => x.id == s.playerId);
      expect(
        scandalHeadline(s, pack, e),
        "TOWN HALL CASH ROW: ${player.name.toUpperCase()} "
        "'CANNOT RECALL' \$15k PAYMENT",
      );
    });

    test('every shipped headline renders with no empty slot', () {
      final shipped = parseContent({
        for (final f in const [
          'archetypes',
          'clauses',
          'bills',
          'events',
          'donors',
          'campaigns',
          'codex',
          'lines',
          'tunables',
          'world',
          'voices',
        ])
          '$f.json': File('assets/content/$f.json').readAsStringSync(),
      }).lines.lines['scandal_headline']!;
      expect(shipped, isNotEmpty);
      for (final line in shipped) {
        final pack = withHeadlines([line]);
        final (s, e, _) = published(pack);
        final player = s.characters.firstWhere((x) => x.id == s.playerId);
        final h = scandalHeadline(s, pack, e);
        expect(h, contains(player.name.toUpperCase()), reason: line);
        expect(h, isNot(contains('{')), reason: line);
        expect(h, isNot(contains('  ')), reason: line);
      }
    });

    test('the published evidence resolves to its deal', () {
      final (s, e, ch) = published(sure);
      final ev = scandalEvidence(s, e)!;
      expect(ev.kind, LogKind.moneyOffered.name);
      expect(ev.characterId, ch.id);
      expect(scandalDealAmount(s, sure, ev), 15);
    });
  });
}
