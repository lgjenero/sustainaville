import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/content/validate.dart';

const _files = [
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
];

Map<String, String> _load() => {
      for (final f in _files)
        '$f.json': File('test/fixtures/content/$f.json').readAsStringSync(),
    };

ContentPack _pack() => parseContent(_load());

void main() {
  test('parses the fixture pack', () {
    final p = _pack();
    expect(p.archetypes.length, 6);
    expect(p.clauses.length, 10);
    expect(p.bills.length, 4);
    expect(p.events.length, 4);
    expect(p.donors.length, 3);
    expect(p.campaigns.length, 2);
    expect(p.codex.length, 3);
    expect(p.tunables.actionsPerWeek, 3);
    expect(p.tunables.appealBad, -4);
    expect(p.tunables.journalistPerHeat, 0.006);
    expect(p.clause(p.clauses.first.id).id, p.clauses.first.id);
    expect(p.archetype(p.archetypes.first.id).id, p.archetypes.first.id);
    expect(p.tier1Target.jobs, greaterThan(0));
    for (final k in outcomeKeys) {
      expect(p.lines.lines[k], isNotEmpty, reason: k);
    }
  });

  test('validator passes the fixture pack', () {
    expect(validateContent(_pack()), isEmpty);
  });

  test('validator reports dangling references', () {
    final p = _pack();
    final bad = p.copyWith(
      bills: [
        p.bills.first.copyWith(clausePool: [...p.bills.first.clausePool, 'nope']),
        ...p.bills.skip(1),
      ],
      events: [
        p.events.first.copyWith(spawnsBillTemplateId: 'ghost_bill'),
        ...p.events.skip(1),
      ],
      lines: p.lines.copyWith(lines: {
        for (final e in p.lines.lines.entries)
          if (e.key != 'leave') e.key: e.value,
      }),
    );
    final problems = validateContent(bad).join('\n');
    expect(problems, contains('nope'));
    expect(problems, contains('ghost_bill'));
    expect(problems, contains('leave'));
  });

  test('validator rejects codex entries with fewer than 2 sources', () {
    final p = _pack();
    final bad = p.copyWith(codex: [
      p.codex.first.copyWith(sources: ['only one']),
      ...p.codex.skip(1),
    ]);
    expect(validateContent(bad).join('\n'), contains(p.codex.first.id));
  });

  test('validator rejects minClauses < 1 or maxClauses > 5', () {
    final p = _pack();
    final low = p.copyWith(bills: [
      p.bills.first.copyWith(minClauses: 0),
      ...p.bills.skip(1),
    ]);
    final high = p.copyWith(bills: [
      p.bills.first.copyWith(maxClauses: 6),
      ...p.bills.skip(1),
    ]);
    expect(validateContent(low), isNotEmpty);
    expect(validateContent(high), isNotEmpty);
  });
}
