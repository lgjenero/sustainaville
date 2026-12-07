import 'dart:convert';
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
  'voices',
];

Map<String, String> _load() => {
  for (final f in _files)
    '$f.json': File('test/fixtures/content/$f.json').readAsStringSync(),
};

ContentPack _pack() => parseContent(_load());

void main() {
  test('parses the fixture pack', () {
    final p = _pack();
    expect(p.archetypes.length, 8);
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
        p.bills.first.copyWith(
          clausePool: [...p.bills.first.clausePool, 'nope'],
        ),
        ...p.bills.skip(1),
      ],
      events: [
        p.events.first.copyWith(spawnsBillTemplateId: 'ghost_bill'),
        ...p.events.skip(1),
      ],
      lines: p.lines.copyWith(
        lines: {
          for (final e in p.lines.lines.entries)
            if (e.key != 'leave') e.key: e.value,
        },
      ),
    );
    final problems = validateContent(bad).join('\n');
    expect(problems, contains('nope'));
    expect(problems, contains('ghost_bill'));
    expect(problems, contains('leave'));
  });

  test('validator requires 4 councillors, a chief and a journalist', () {
    final p = _pack();
    final bad = p.copyWith(
      archetypes: [
        for (final a in p.archetypes)
          if (a.role != 'chief' && a.role != 'journalist') a,
      ].where((a) => a.id != 'rural_councillor').toList(),
    );
    final problems = validateContent(bad).join('\n');
    expect(problems, contains('4 councillor'));
    expect(problems, contains('chief'));
    expect(problems, contains('journalist'));
  });

  test('validator rejects clause prices that oppose the agenda', () {
    final p = _pack();
    final a = p.archetypes.first;
    Archetype priced(PriceDef price) =>
        a.copyWith(agenda: const {'jobs': 2, 'tax': -2}, prices: [price]);
    String check(PriceDef price) => validateContent(
      p.copyWith(archetypes: [priced(price), ...p.archetypes.skip(1)]),
    ).join('\n');

    expect(check(const PriceDef(kind: 'cutClauseTag', tag: 'tax')), isEmpty);
    expect(check(const PriceDef(kind: 'addClauseTag', tag: 'jobs')), isEmpty);
    expect(
      check(const PriceDef(kind: 'cutClauseTag', tag: 'jobs')),
      contains(a.id),
    );
    expect(
      check(const PriceDef(kind: 'addClauseTag', tag: 'tax')),
      contains(a.id),
    );
    // A tag missing from the agenda counts as neither for nor against.
    expect(
      check(const PriceDef(kind: 'cutClauseTag', tag: 'nature')),
      contains(a.id),
    );
  });

  test('validator rejects codex entries with fewer than 2 sources', () {
    final p = _pack();
    final bad = p.copyWith(
      codex: [
        p.codex.first.copyWith(sources: ['only one']),
        ...p.codex.skip(1),
      ],
    );
    expect(validateContent(bad).join('\n'), contains(p.codex.first.id));
  });

  test('validator rejects minClauses < 1 or maxClauses > 5', () {
    final p = _pack();
    final low = p.copyWith(
      bills: [p.bills.first.copyWith(minClauses: 0), ...p.bills.skip(1)],
    );
    final high = p.copyWith(
      bills: [p.bills.first.copyWith(maxClauses: 6), ...p.bills.skip(1)],
    );
    expect(validateContent(low), isNotEmpty);
    expect(validateContent(high), isNotEmpty);
  });

  test('validator reports unknown and missing tunables keys', () {
    final files = _load();
    final t = jsonDecode(files['tunables.json']!) as Map<String, dynamic>;
    t.remove('appealGood');
    t['appealGod'] = 8;
    files['tunables.json'] = jsonEncode(t);
    final problems = validateContent(parseContent(files)).join('\n');
    expect(problems, contains('appealGod'));
    expect(problems, contains('appealGood'));
  });

  test('validator rejects out-of-range tags', () {
    final p = _pack();
    final bad = p.copyWith(
      clauses: [
        p.clauses.first.copyWith(tags: {'green': 4}),
        ...p.clauses.skip(1),
      ],
      archetypes: [
        p.archetypes.first.copyWith(agenda: {'green': -5}),
        ...p.archetypes.skip(1),
      ],
    );
    final problems = validateContent(bad).join('\n');
    expect(problems, contains('4'));
    expect(problems, contains('-5'));
  });

  test('validator rejects unknown enum strings', () {
    final p = _pack();
    final a = p.archetypes.first;
    final bad = p.copyWith(
      archetypes: [
        a.copyWith(
          role: 'wizard',
          fears: ['spiders'],
          prices: [const PriceDef(kind: 'bribe')],
        ),
        ...p.archetypes.skip(1),
      ],
      bills: [
        p.bills.first.copyWith(sponsor: 'alien'),
        ...p.bills.skip(1),
      ],
    );
    final problems = validateContent(bad).join('\n');
    for (final w in ['wizard', 'spiders', 'bribe', 'alien']) {
      expect(problems, contains(w));
    }
  });

  test('validator requires a player and a rival bill template', () {
    final p = _pack();
    final noPlayer = p.copyWith(
      bills: [
        for (final b in p.bills)
          if (b.sponsor != 'player') b,
      ],
    );
    final noRival = p.copyWith(
      bills: [
        for (final b in p.bills)
          if (b.sponsor != 'rival') b,
      ],
    );
    expect(validateContent(noPlayer).join('\n'), contains('player bill'));
    expect(validateContent(noRival).join('\n'), contains('rival bill'));
  });

  test('validator requires a non-rider clause in every bill pool', () {
    final p = _pack();
    final rider = p.clauses.firstWhere((c) => c.isRider);
    final b = p.bills.first;
    final bad = p.copyWith(
      bills: [
        b.copyWith(clausePool: [rider.id]),
        ...p.bills.skip(1),
      ],
    );
    expect(
      validateContent(bad).join('\n'),
      contains('Bill "${b.id}" has no non-rider clause'),
    );
  });

  test('validator rejects an event baseWeight <= 0', () {
    final p = _pack();
    final e = p.events.first;
    final bad = p.copyWith(
      events: [e.copyWith(baseWeight: 0), ...p.events.skip(1)],
    );
    expect(
      validateContent(bad).join('\n'),
      contains('Event "${e.id}" baseWeight'),
    );
  });

  test('validator requires each price kind field', () {
    final p = _pack();
    final a = p.archetypes.first;
    String check(PriceDef price) => validateContent(
      p.copyWith(
        archetypes: [
          a.copyWith(prices: [price]),
          ...p.archetypes.skip(1),
        ],
      ),
    ).join('\n');

    expect(check(const PriceDef(kind: 'money')), contains('amount'));
    expect(check(const PriceDef(kind: 'publicSupport')), contains('threshold'));
    expect(check(const PriceDef(kind: 'rider')), contains('riderClauseId'));
    expect(check(const PriceDef(kind: 'cutClauseTag')), contains('tag'));
    expect(check(const PriceDef(kind: 'addClauseTag')), contains('tag'));
    expect(check(const PriceDef(kind: 'money', amount: 5)), isEmpty);
  });

  test('validator rejects a divisor tunable <= 0', () {
    final p = _pack();
    for (final bad in [
      p.tunables.copyWith(trustToLeanDivisor: 0),
      p.tunables.copyWith(electionMoneyDivisor: -1),
    ]) {
      expect(
        validateContent(p.copyWith(tunables: bad)).join('\n'),
        contains('Divisor'),
      );
    }
  });

  test('validator rejects probabilities and decays outside 0..1', () {
    final p = _pack();
    for (final bad in [
      p.tunables.copyWith(appealBackfireChance: 1.2),
      p.tunables.copyWith(journalistBase: -0.1),
      p.tunables.copyWith(journalistPerHeat: 2),
      p.tunables.copyWith(journalistMax: 1.5),
      p.tunables.copyWith(campaignRepeatDecay: 1.1),
    ]) {
      expect(
        validateContent(p.copyWith(tunables: bad)).join('\n'),
        contains('outside 0..1'),
        reason: bad.toString(),
      );
    }
  });

  test('validator allows a missing voiceStyle but rejects empty or long', () {
    final p = _pack();
    final a = p.archetypes.first;
    List<String> check(String? style) => validateContent(
      p.copyWith(
        archetypes: [
          a.copyWith(voiceStyle: style),
          ...p.archetypes.skip(1),
        ],
      ),
    );

    expect(check(null), isEmpty);
    expect(check('dry, precise, never hurried'), isEmpty);
    expect(check('x' * 80), isEmpty);
    expect(check('').join('\n'), contains('voiceStyle'));
    expect(check('   ').join('\n'), contains('voiceStyle'));
    expect(check('x' * 81).join('\n'), contains('voiceStyle'));
  });

  test('names carry a voice tag of f or m', () {
    final p = _pack();
    expect(p.archetypes.first.namePool.first.name, isNotEmpty);
    final a = p.archetypes.first;
    List<String> check(String voice) => validateContent(
      p.copyWith(
        archetypes: [
          a.copyWith(
            namePool: [
              NameEntry(name: 'Ada Brook', voice: voice),
              ...a.namePool.skip(1),
            ],
          ),
          ...p.archetypes.skip(1),
        ],
      ),
    );
    expect(check('f'), isEmpty);
    expect(check('m'), isEmpty);
    expect(check('x').join('\n'), contains('Ada Brook'));
    expect(check('').join('\n'), contains('voice'));
  });

  test('validator needs female and male speakers', () {
    final p = _pack();
    expect(p.voices.f, isNotEmpty);
    expect(p.voices.m, isNotEmpty);
    final noF = validateContent(p.copyWith(voices: VoiceCast(m: p.voices.m)));
    expect(noF.join('\n'), contains('voices.json'));
    final noM = validateContent(p.copyWith(voices: VoiceCast(f: p.voices.f)));
    expect(noM.join('\n'), contains('voices.json'));
  });

  test('fixture archetypes carry a voiceStyle', () {
    for (final a in _pack().archetypes) {
      expect(a.voiceStyle, isNotNull, reason: a.id);
    }
  });
}
