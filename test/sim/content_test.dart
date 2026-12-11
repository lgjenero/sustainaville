import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/content/tunables.dart';
import 'package:sustainaville/sim/content/validate.dart';
import 'package:sustainaville/sim/model/world.dart';
import 'package:sustainaville/sim/rules/ending.dart';

Map<String, String> _load() => {
  for (final f in contentFileNames)
    '$f.json': File('test/fixtures/content/$f.json').readAsStringSync(),
};

ContentPack _pack() => parseContent(_load());

void main() {
  _backgroundTests();
  _placeTests();
  _funderTests();

  test('parses the fixture pack', () {
    final p = _pack();
    // Tier-1 content, then the tier-2 and tier-3 copies.
    expect(p.archetypes.length, 8 + 10);
    expect(p.clauses.length, 10 + 8);
    expect(p.bills.length, 4 + 4);
    expect(p.events.length, 4 + 2);
    expect(p.donors.length, 3 + 2);
    expect(p.campaigns.length, 2 + 2);
    expect(p.codex.length, 3);
    expect(p.secrets.length, 2);
    expect(p.factions.single.donorIds, hasLength(2));
    expect(p.parties.length, 2);
    expect(p.debate.length, 4);
    expect(p.tunables.actionsPerWeek, 3);
    expect(p.tunables.appealBad, -4);
    expect(p.tunables.journalistPerHeat, 0.006);
    expect(p.clause(p.clauses.first.id).id, p.clauses.first.id);
    expect(p.archetype(p.archetypes.first.id).id, p.archetypes.first.id);
    expect(p.worldTarget(1).jobs, greaterThan(0));
    for (final k in outcomeKeys) {
      expect(p.lines.lines[k], isNotEmpty, reason: k);
    }
  });

  test('validator passes the fixture pack', () {
    expect(validateContent(_pack()), isEmpty);
  });

  test('a journalist may have no prices; no one else may', () {
    final p = _pack();
    List<Archetype> emptied(bool Function(Archetype) which) => [
      for (final a in p.archetypes) which(a) ? a.copyWith(prices: const []) : a,
    ];
    final journalists = p.copyWith(
      archetypes: emptied((a) => a.role == 'journalist'),
    );
    expect(validateContent(journalists), isEmpty);
    final councillor = p.archetypes.firstWhere((a) => a.role == 'councillor');
    final bad = p.copyWith(archetypes: emptied((a) => a.id == councillor.id));
    expect(
      validateContent(bad),
      contains('Archetype "${councillor.id}" has no prices'),
    );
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

  test('validator requires exactly a card and a reminder per intro', () {
    final p = _pack();
    LineBank withIntro(List<String> lines) =>
        p.lines.copyWith(lines: {...p.lines.lines, 'intro_dig': lines});
    for (final lines in [
      const <String>[],
      const ['Card only.'],
      const ['Card.', 'Reminder.', 'One too many.'],
    ]) {
      final problems = validateContent(
        p.copyWith(lines: withIntro(lines)),
      ).join('\n');
      expect(problems, contains('intro_dig'), reason: '$lines');
    }
    expect(
      validateContent(p.copyWith(lines: withIntro(const ['Card.', 'Line.']))),
      isEmpty,
    );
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
      p.tunables.copyWith(dealPublishChance: 1.5),
      p.tunables.copyWith(dealPublishChance: -0.1),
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

  test('tierless content reads as tier 1', () {
    final a = Archetype.fromJson({
      'id': 'x',
      'title': 'X',
      'role': 'councillor',
    });
    expect(a.tiers, [1]);
    expect(a.secretChance, 0.5);
    expect(a.partyId, isNull);
    expect(ClauseDef.fromJson({'id': 'c', 'title': 'C', 'text': 't'}).tiers, [
      1,
    ]);
    expect(
      BillTemplate.fromJson({
        'id': 'b',
        'title': 'B',
        'sponsor': 'player',
        'clausePool': <String>[],
      }).tiers,
      [1],
    );
    expect(EventDef.fromJson({'id': 'e', 'title': 'E', 'text': 't'}).tiers, [
      1,
    ]);
    final d = DonorDef.fromJson({'id': 'd', 'archetypeId': 'a', 'amount': 5});
    expect(d.tiers, [1]);
    expect(d.factionId, isNull);
    expect(CampaignDef.fromJson({'id': 'k', 'title': 'K', 'cost': 1}).tiers, [
      1,
    ]);
    expect(SecretDef.fromJson({'id': 's', 'text': 't', 'severity': 1}).tiers, [
      1,
    ]);
    expect(
      DebateQuestion.fromJson({
        'id': 'q',
        'text': 't',
        'topicTag': 'jobs',
      }).tiers,
      [1],
    );
    // The fixture's original tier-1 content carries no tiers field.
    final p = _pack();
    expect(p.archetype('green_councillor').tiers, [1]);
    expect(p.archetypesFor(1).map((a) => a.id), contains('green_councillor'));
  });

  test('world has start and target per tier', () {
    final p = _pack();
    expect(p.worlds.keys, unorderedEquals([1, 2, 3]));
    expect(p.worldStart(1).emissions, 70);
    expect(p.worldTarget(1).emissions, 55);
    expect(p.worldStart(2).emissions, 75);
    expect(p.worldTarget(2).emissions, 50);
    expect(p.worldStart(3).emissions, 80);
    expect(p.worldTarget(3).emissions, 45);
  });

  test('each tier draws only its own pool', () {
    final p = _pack();
    for (var tier = 1; tier <= 3; tier++) {
      final pools = <String, List<List<int>>>{
        'archetypes': [for (final x in p.archetypesFor(tier)) x.tiers],
        'clauses': [for (final x in p.clausesFor(tier)) x.tiers],
        'bills': [for (final x in p.billsFor(tier)) x.tiers],
        'events': [for (final x in p.eventsFor(tier)) x.tiers],
        'donors': [for (final x in p.donorsFor(tier)) x.tiers],
        'campaigns': [for (final x in p.campaignsFor(tier)) x.tiers],
        'secrets': [for (final x in p.secretsFor(tier)) x.tiers],
        'debate': [for (final x in p.debateFor(tier)) x.tiers],
      };
      for (final MapEntry(key: kind, value: tiersList) in pools.entries) {
        // Secrets and debates start at tier 2.
        if (tier > 1 || (kind != 'secrets' && kind != 'debate')) {
          expect(tiersList, isNotEmpty, reason: 'tier $tier $kind');
        }
        for (final tiers in tiersList) {
          expect(tiers, contains(tier), reason: 'tier $tier $kind');
        }
      }
    }
    expect(
      p.archetypesFor(1).map((a) => a.id),
      isNot(contains('green_councillor_t2')),
    );
    expect(
      p.archetypesFor(2).map((a) => a.id),
      isNot(contains('green_councillor')),
    );
  });

  test('validator rejects a tier with too few councillors', () {
    final p = _pack();
    final bad = p.copyWith(
      archetypes: [
        for (final a in p.archetypes)
          if (a.id != 'green_councillor_t2') a,
      ],
    );
    expect(
      validateContent(bad).join('\n'),
      contains('Tier 2 needs at least 4 councillor'),
    );
  });

  test('validator rejects an unresolved factionId', () {
    final p = _pack();
    final d = p.donorsFor(2).first;
    final bad = p.copyWith(
      donors: [
        for (final x in p.donors)
          x.id == d.id ? x.copyWith(factionId: 'ghost_faction') : x,
      ],
    );
    expect(validateContent(bad).join('\n'), contains('ghost_faction'));
  });

  test('validator rejects tier-3 bills without whip', () {
    final p = _pack();
    final b = p.billsFor(3).first;
    final bad = p.copyWith(
      bills: [
        for (final x in p.bills) x.id == b.id ? x.copyWith(whip: null) : x,
      ],
    );
    expect(
      validateContent(bad).join('\n'),
      contains('Tier 3 bill "${b.id}" needs a whip'),
    );
  });

  test('validator rejects a crisis bill whipped no', () {
    // whipFor reads every crisis whip as yes for both parties, so a 'no'
    // whip there would silently flip: content may not say it.
    final p = _pack();
    final crisis = p.bills.firstWhere((b) => b.sponsor == 'crisis');
    ContentPack whipped(String? whip) => p.copyWith(
      bills: [
        for (final x in p.bills) x.id == crisis.id ? x.copyWith(whip: whip) : x,
      ],
    );
    expect(
      validateContent(whipped('no')).join('\n'),
      contains('Crisis bill "${crisis.id}" may not whip no'),
    );
    for (final ok in ['yes', 'free', null]) {
      expect(
        validateContent(whipped(ok)).join('\n'),
        isNot(contains('may not whip no')),
        reason: '$ok',
      );
    }
  });

  test('validator rejects other broken tier content', () {
    final p = _pack();
    String check(ContentPack bad) => validateContent(bad).join('\n');

    expect(
      check(p.copyWith(parties: p.parties.take(1).toList())),
      contains('exactly 2 parties'),
    );
    expect(
      check(
        p.copyWith(
          archetypes: [
            for (final a in p.archetypes)
              a.copyWith(partyId: a.partyId == null ? null : 'ghost_party'),
          ],
        ),
      ),
      contains('ghost_party'),
    );
    expect(
      check(
        p.copyWith(
          factions: [
            p.factions.first.copyWith(donorIds: ['ghost_donor']),
            ...p.factions.skip(1),
          ],
        ),
      ),
      contains('ghost_donor'),
    );
    expect(
      check(
        p.copyWith(
          events: [
            p.events.first.copyWith(tiers: [4]),
            ...p.events.skip(1),
          ],
        ),
      ),
      contains('within 1..3'),
    );
    expect(
      check(p.copyWith(debate: p.debate.take(2).toList())),
      contains('debate questions'),
    );
    expect(
      check(p.copyWith(secrets: [])),
      contains('Tier 2 needs at least 1 secret'),
    );
    expect(
      check(
        p.copyWith(
          archetypes: [
            for (final a in p.archetypes)
              if (a.role != 'media') a,
          ],
        ),
      ),
      contains('Tier 3 needs at least 1 media'),
    );
    expect(
      check(
        p.copyWith(
          archetypes: [
            p.archetypes.first.copyWith(role: 'retired'),
            ...p.archetypes.skip(1),
          ],
        ),
      ),
      contains('retired'),
    );
    expect(
      check(p.copyWith(worlds: {...p.worlds}..remove(3))),
      contains('world.json has no entry for tier 3'),
    );
  });

  test('loader reports a missing journalistTierBase tunable', () {
    final files = _load();
    final t = jsonDecode(files['tunables.json']!) as Map<String, dynamic>;
    expect(t['journalistTierBase'], [0.0, 0.05, 0.1]);
    expect(parseContent(files).tunables.journalistTierBase, [0.0, 0.05, 0.1]);
    t.remove('journalistTierBase');
    files['tunables.json'] = jsonEncode(t);
    expect(
      validateContent(parseContent(files)).join('\n'),
      contains('journalistTierBase'),
    );
  });

  test('electionMoneyCaps needs one cap per tier', () {
    final p = parseContent(_load());
    expect(validateContent(p).join('\n'), isNot(contains('electionMoneyCaps')));
    final short = p.copyWith(
      tunables: p.tunables.copyWith(electionMoneyCaps: const [6, 15]),
    );
    expect(
      validateContent(short).join('\n'),
      contains('"electionMoneyCaps" needs 3 values'),
    );
  });

  test('journalistTierBase must not fall as the tiers rise', () {
    final p = parseContent(_load());
    String check(List<double> bases) => validateContent(
      p.copyWith(tunables: p.tunables.copyWith(journalistTierBase: bases)),
    ).join('\n');
    expect(check(const [0.0, 0.02, 0.08]), isNot(contains('must not fall')));
    expect(check(const [0.05, 0.05, 0.05]), isNot(contains('must not fall')));
    expect(
      check(const [0.3, 0.02, 0.08]),
      contains('"journalistTierBase" must not fall from tier 1 to tier 2'),
    );
    expect(
      check(const [0.0, 0.1, 0.05]),
      contains('"journalistTierBase" must not fall from tier 2 to tier 3'),
    );
  });

  test('disgrace step and election money caps must not be negative', () {
    final p = parseContent(_load());
    String check(Tunables t) =>
        validateContent(p.copyWith(tunables: t)).join('\n');
    expect(
      check(p.tunables.copyWith(disgraceSeverityPerTier: -1)),
      contains('"disgraceSeverityPerTier" is -1; must be >= 0'),
    );
    expect(
      check(p.tunables.copyWith(electionMoneyCaps: const [6, -1, 10])),
      contains('"electionMoneyCaps[1]" is -1; must be >= 0'),
    );
    expect(check(p.tunables), isNot(contains('must be >= 0')));
  });

  test('shipped content validates', () {
    final shipped = parseContent({
      for (final f in contentFileNames)
        '$f.json': File('assets/content/$f.json').readAsStringSync(),
    });
    expect(validateContent(shipped), isEmpty);
  });

  test('weeksFor reads the per-tier weeks', () {
    final t = _pack().tunables;
    expect([t.weeksFor(1), t.weeksFor(2), t.weeksFor(3)], [5, 6, 7]);
  });

  test('validator requires faction and donor links to agree', () {
    final p = _pack();
    final f = p.factions.first;
    final d = p.donor(f.donorIds.first);
    final unlisted = p.copyWith(
      factions: [
        f.copyWith(donorIds: f.donorIds.skip(1).toList()),
        ...p.factions.skip(1),
      ],
    );
    expect(
      validateContent(unlisted).join('\n'),
      contains('Donor "${d.id}" is in faction "${f.id}" but not in its'),
    );
    final unclaimed = p.copyWith(
      donors: [
        for (final x in p.donors)
          x.id == d.id ? x.copyWith(factionId: null) : x,
      ],
    );
    expect(
      validateContent(unclaimed).join('\n'),
      contains('Faction "${f.id}" lists donor "${d.id}"'),
    );
  });

  test('validator rejects a tier with no faction donor', () {
    final p = _pack();
    final t3 = {for (final d in p.donorsFor(3)) d.id};
    final bad = p.copyWith(
      donors: [
        for (final d in p.donors)
          if (!t3.contains(d.id)) d,
      ],
      factions: [
        for (final f in p.factions)
          f.copyWith(
            donorIds: [
              for (final id in f.donorIds)
                if (!t3.contains(id)) id,
            ],
          ),
      ],
    );
    final problems = validateContent(bad).join('\n');
    expect(problems, contains('Tier 3 needs at least 1 faction'));
    expect(problems, isNot(contains('Tier 2 needs at least 1 faction')));
  });

  test('validator rejects references across tiers', () {
    final p = _pack();
    String check(ContentPack bad) => validateContent(bad).join('\n');
    final tier1Clause = p.clausesFor(1).firstWhere((c) => !c.isRider);
    final b2 = p.billsFor(2).first;
    expect(
      check(
        p.copyWith(
          bills: [
            for (final b in p.bills)
              b.id == b2.id
                  ? b.copyWith(clausePool: [...b.clausePool, tier1Clause.id])
                  : b,
          ],
        ),
      ),
      contains(
        'Bill "${b2.id}" uses clause "${tier1Clause.id}", which is not in '
        'tier 2',
      ),
    );

    final d2 = p.donorsFor(2).first;
    final councillor1 = p.archetypesFor(1).first;
    expect(
      check(
        p.copyWith(
          donors: [
            for (final d in p.donors)
              d.id == d2.id ? d.copyWith(archetypeId: councillor1.id) : d,
          ],
        ),
      ),
      contains(
        'Donor "${d2.id}" uses archetype "${councillor1.id}", which is not '
        'in tier 2',
      ),
    );

    final e1 = p.eventsFor(1).first;
    expect(
      check(
        p.copyWith(
          events: [
            for (final e in p.events)
              e.id == e1.id ? e.copyWith(spawnsBillTemplateId: b2.id) : e,
          ],
        ),
      ),
      contains(
        'Event "${e1.id}" spawns bill "${b2.id}", which is not in tier 1',
      ),
    );

    // Factions are in play at tiers 2 and 3, so each needs a donor in both.
    final f = p.factions.first;
    final t3 = {for (final d in p.donorsFor(3)) d.id};
    final onlyTier2 = p.copyWith(
      factions: [
        f.copyWith(
          donorIds: [
            for (final id in f.donorIds)
              if (!t3.contains(id)) id,
          ],
        ),
        ...p.factions.skip(1),
      ],
      donors: [
        for (final d in p.donors)
          t3.contains(d.id) && d.factionId == f.id
              ? d.copyWith(factionId: null)
              : d,
      ],
    );
    expect(check(onlyTier2), contains('Faction "${f.id}" has no tier-3 donor'));
    expect(check(onlyTier2), isNot(contains('has no tier-2 donor')));
  });

  test('validator rejects a codex trigger clause that does not exist', () {
    final p = _pack();
    final entry = p.codex.first;
    String check(String clauseId) => validateContent(
      p.copyWith(
        codex: [
          entry.copyWith(trigger: 'clauseCut', triggerClauseId: clauseId),
          ...p.codex.skip(1),
        ],
      ),
    ).join('\n');
    expect(
      check('no_such_clause'),
      contains(
        'Codex entry "${entry.id}" triggers on unknown clause '
        '"no_such_clause"',
      ),
    );
    expect(check(p.clauses.first.id), isNot(contains('triggers on unknown')));
  });

  test('validator rejects a rider price from another tier', () {
    final p = _pack();
    final a3 = p
        .archetypesFor(3)
        .firstWhere((a) => a.prices.any((x) => x.kind == 'rider'));
    final tier1Rider = p.clauses.firstWhere(
      (c) => c.isRider && !c.tiers.contains(3),
    );
    final bad = p.copyWith(
      archetypes: [
        for (final a in p.archetypes)
          a.id == a3.id
              ? a.copyWith(
                  prices: [
                    PriceDef(kind: 'rider', riderClauseId: tier1Rider.id),
                  ],
                )
              : a,
      ],
    );
    expect(
      validateContent(bad).join('\n'),
      contains(
        'Archetype "${a3.id}" price uses rider "${tier1Rider.id}", which is '
        'not in tier 3',
      ),
    );
    expect(validateContent(p), isEmpty);
  });

  test('unknownTags reports tags outside the vocabulary', () {
    final p = _pack();
    // The fixture pack speaks its own small vocabulary.
    const fixtureTags = {
      'green',
      'jobs',
      'growth',
      'fairness',
      'cost',
      'nature',
    };
    expect(unknownTags(p, known: fixtureTags), isEmpty);
    expect(unknownTags(p).join('\n'), contains('"green"'));

    final a = p.archetypes.first;
    final bad = p.copyWith(
      archetypes: [
        a.copyWith(
          prices: [const PriceDef(kind: 'cutClauseTag', tag: 'bogus_price')],
        ),
        ...p.archetypes.skip(1),
      ],
      clauses: [
        p.clauses.first.copyWith(tags: {'bogus_clause': 1}),
        ...p.clauses.skip(1),
      ],
      donors: [
        p.donors.first.copyWith(demandTag: 'bogus_demand'),
        ...p.donors.skip(1),
      ],
      factions: [
        p.factions.first.copyWith(agenda: {'bogus_faction': 1}),
        ...p.factions.skip(1),
      ],
      parties: [
        p.parties.first.copyWith(agenda: {'bogus_party': 1}),
        ...p.parties.skip(1),
      ],
      debate: [
        p.debate.first.copyWith(topicTag: 'bogus_topic'),
        ...p.debate.skip(1),
      ],
    );
    final problems = unknownTags(bad, known: fixtureTags).join('\n');
    for (final tag in [
      'bogus_price',
      'bogus_clause',
      'bogus_demand',
      'bogus_faction',
      'bogus_party',
      'bogus_topic',
    ]) {
      expect(problems, contains('"$tag"'), reason: tag);
    }
  });

  test('the tag vocabulary names the debate tags', () {
    expect(agendaTags, containsAll(['emissions', 'cost_of_living']));
  });

  test('validator requires player and rival bills per tier', () {
    final p = _pack();
    ContentPack without(int tier, String sponsor) => p.copyWith(
      bills: [
        for (final b in p.bills)
          if (!(b.tiers.contains(tier) && b.sponsor == sponsor)) b,
      ],
    );
    expect(
      validateContent(without(2, 'player')).join('\n'),
      contains('Tier 2 needs at least 1 player bill'),
    );
    expect(
      validateContent(without(3, 'rival')).join('\n'),
      contains('Tier 3 needs at least 1 rival bill'),
    );
    expect(
      validateContent(without(3, 'rival')).join('\n'),
      isNot(contains('Tier 1 needs')),
    );
  });

  test('validator requires an event per tier', () {
    final p = _pack();
    final bad = p.copyWith(
      events: [
        for (final e in p.events)
          if (!e.tiers.contains(2)) e,
      ],
    );
    final problems = validateContent(bad).join('\n');
    expect(problems, contains('Tier 2 needs at least 1 event'));
    expect(problems, isNot(contains('Tier 3 needs at least 1 event')));
  });

  test('validator requires a tier-3 moderator', () {
    final p = _pack();
    final bad = p.copyWith(
      archetypes: [
        for (final a in p.archetypes)
          if (a.role != 'moderator') a,
      ],
    );
    expect(
      validateContent(bad).join('\n'),
      contains('Tier 3 needs at least 1 moderator'),
    );
  });

  test('loader rejects an old-shape or out-of-range world.json', () {
    Matcher namesWorld = throwsA(
      isA<FormatException>().having(
        (e) => e.message,
        'message',
        contains('world.json'),
      ),
    );
    final files = _load();
    final world = jsonDecode(files['world.json']!) as Map<String, dynamic>;
    final tiers = world['tiers'] as Map<String, dynamic>;

    files['world.json'] = jsonEncode({
      'tier1Start': tiers['1']['start'],
      'tier1Target': tiers['1']['target'],
    });
    expect(() => parseContent(files), namesWorld);

    files['world.json'] = jsonEncode({
      'tiers': {...tiers, '4': tiers['1']},
    });
    expect(() => parseContent(files), namesWorld);

    files['world.json'] = jsonEncode({
      'tiers': {...tiers, 'x': tiers['1']},
    });
    expect(() => parseContent(files), namesWorld);
  });
}

void _backgroundTests() {
  test('EndingTitle names match endingTitleNames', () {
    expect(EndingTitle.values.map((e) => e.name).toList(), endingTitleNames);
  });

  test('parses the fixture backgrounds', () {
    final p = _pack();
    expect(p.backgrounds.map((b) => b.id), [
      'activist',
      'lawyer',
      'businessHeir',
      'journalist',
    ]);
    expect(p.background('lawyer').unlock.tier, 2);
    expect(p.background('businessHeir').unlock.titles, ['fixer', 'kingmaker']);
    expect(p.background('lawyer').effects.digChance, 0.1);
  });

  test('validator rejects an unknown background effect key', () {
    final files = _load();
    final list = jsonDecode(files['backgrounds.json']!) as List;
    ((list.first as Map)['effects'] as Map)['startMony'] = 3;
    files['backgrounds.json'] = jsonEncode(list);
    expect(
      validateContent(parseContent(files)),
      contains('Background "activist" has unknown effect "startMony"'),
    );
  });

  test('validator needs exactly one start background', () {
    final p = _pack();
    BackgroundDef start(BackgroundDef b) =>
        b.copyWith(unlock: const BackgroundUnlock(kind: 'start'));
    final two = p.copyWith(
      backgrounds: [
        for (final b in p.backgrounds) b.id == 'lawyer' ? start(b) : b,
      ],
    );
    expect(
      validateContent(two),
      contains('Exactly one background must unlock at the start (found 2)'),
    );
    final none = p.copyWith(backgrounds: p.backgrounds.skip(1).toList());
    expect(
      validateContent(none),
      contains('Exactly one background must unlock at the start (found 0)'),
    );
  });

  test('validator needs the start background to be the activist', () {
    final p = _pack();
    final bad = p.copyWith(
      backgrounds: [
        for (final b in p.backgrounds)
          b.copyWith(
            unlock: b.id == 'lawyer'
                ? const BackgroundUnlock(kind: 'start')
                : b.id == 'activist'
                ? const BackgroundUnlock(kind: 'tier', tier: 2)
                : b.unlock,
          ),
      ],
    );
    expect(
      validateContent(bad),
      contains('The start background must be "activist", not "lawyer"'),
    );
  });

  test('validator needs a background unlock title to be an ending title', () {
    final p = _pack();
    final bad = p.copyWith(
      backgrounds: [
        for (final b in p.backgrounds)
          b.id == 'businessHeir'
              ? b.copyWith(
                  unlock: const BackgroundUnlock(
                    kind: 'title',
                    titles: ['fixer', 'tycoon'],
                  ),
                )
              : b,
      ],
    );
    expect(
      validateContent(bad),
      contains(
        'Background "businessHeir" unlock title "tycoon" is not an ending '
        'title',
      ),
    );
  });

  test('validator needs a background unlock tier of 2 or 3', () {
    final p = _pack();
    String check(int? tier) => validateContent(
      p.copyWith(
        backgrounds: [
          for (final b in p.backgrounds)
            b.id == 'lawyer'
                ? b.copyWith(
                    unlock: BackgroundUnlock(kind: 'tier', tier: tier),
                  )
                : b,
        ],
      ),
    ).join('\n');
    for (final tier in [null, 1, 4]) {
      expect(
        check(tier),
        contains('Background "lawyer" unlock tier $tier must be 2 or 3'),
      );
    }
    for (final tier in [2, 3]) {
      expect(check(tier), isNot(contains('unlock tier')));
    }
  });
}

/// The fixture pack with four well-formed places in each of tiers 1 and 2.
ContentPack _placed() {
  PlaceDef place(int tier, String id, int voters, int clout, int burden) =>
      PlaceDef(
        id: id,
        tier: tier,
        name: id,
        blurb: id,
        voters: voters,
        clout: clout,
        burden: burden,
      );
  return _pack().copyWith(
    places: [
      place(1, 'p1a', 30, 1, 3),
      place(1, 'p1b', 30, 1, 1),
      place(1, 'p1c', 25, 3, 1),
      place(1, 'p1d', 15, 3, 0),
      place(2, 'p2a', 20, 1, 4),
      place(2, 'p2b', 20, 1, 2),
      place(2, 'p2c', 45, 3, 1),
      place(2, 'p2d', 15, 2, 0),
    ],
  );
}

void _placeTests() {
  List<PlaceDef> edited(
    ContentPack p,
    String id,
    PlaceDef Function(PlaceDef) f,
  ) => [for (final x in p.places) x.id == id ? f(x) : x];

  test('a pack with no places is valid, and one with places too', () {
    expect(_pack().places, isEmpty);
    expect(validateContent(_pack()), isEmpty);
    expect(validateContent(_placed()), isEmpty);
  });

  test('validator needs exactly four places in a tier that has any', () {
    final p = _placed();
    final three = p.copyWith(places: p.places.skip(1).toList());
    expect(
      validateContent(three),
      contains('Tier 1 needs exactly 4 places (found 3)'),
    );
  });

  test('validator needs a tier\'s place voters to total 100', () {
    final p = _placed();
    final bad = p.copyWith(
      places: edited(p, 'p2a', (x) => x.copyWith(voters: 21)),
    );
    expect(
      validateContent(bad),
      contains('Tier 2 place voters total 101; must be 100'),
    );
  });

  test('validator keeps clout in 1..3 and burden in 0..5', () {
    final p = _placed();
    for (final clout in [0, 4]) {
      final bad = p.copyWith(
        places: edited(p, 'p1a', (x) => x.copyWith(clout: clout)),
      );
      expect(
        validateContent(bad),
        contains('Place "p1a" clout $clout is outside 1..3'),
      );
    }
    for (final burden in [-1, 6]) {
      final bad = p.copyWith(
        places: edited(p, 'p1a', (x) => x.copyWith(burden: burden)),
      );
      expect(
        validateContent(bad),
        contains('Place "p1a" burden $burden is outside 0..5'),
      );
    }
  });

  test('validator checks a clause site', () {
    final p = _pack();
    final plain = p.clauses.firstWhere((c) => !c.isRider);
    final rider = p.clauses.firstWhere((c) => c.isRider);
    ContentPack sited(ClauseDef c, SiteDef site) => p.copyWith(
      clauses: [
        for (final x in p.clauses) x.id == c.id ? c.copyWith(site: site) : x,
      ],
    );
    const ok = SiteDef(kind: SiteKind.pollution, size: 2, noun: 'incinerator');
    expect(validateContent(sited(plain, ok)), isEmpty);
    for (final size in [0, 4]) {
      expect(
        validateContent(sited(plain, ok.copyWith(size: size))),
        contains('Clause "${plain.id}" site size $size is outside 1..3'),
      );
    }
    expect(
      validateContent(sited(plain, ok.copyWith(noun: ' '))),
      contains('Clause "${plain.id}" site has an empty noun'),
    );
    expect(
      validateContent(sited(rider, ok)),
      contains('Clause "${rider.id}" is a rider and has a site'),
    );
  });

  test('validator rejects an archetype place that does not exist', () {
    final p = _placed();
    final bad = p.copyWith(
      archetypes: [
        p.archetypes.first.copyWith(places: const ['nowhere']),
        ...p.archetypes.skip(1),
      ],
    );
    expect(
      validateContent(bad),
      contains(
        'Archetype "${p.archetypes.first.id}" lists unknown place "nowhere"',
      ),
    );
  });

  test('a site and a place survive a round trip through json', () {
    const site = SiteDef(kind: SiteKind.eyesore, size: 3, noun: 'pylon');
    expect(SiteDef.fromJson(site.toJson()), site);
    expect(
      PlaceDef.fromJson(_placed().places.first.toJson()),
      _placed().places.first,
    );
  });
}

/// The fixture pack with places and the four funders of the design.
ContentPack _funded() => _placed().copyWith(
  funders: const [
    FunderDef(
      id: 'wealthy',
      title: 'Tax the wealthy',
      raises: 4,
      effects: {Stat.jobs: -1},
      tags: {'tax': 1, 'business': -1},
      mood: {Wealth.wealthy: -20},
      cutsDonors: true,
    ),
    FunderDef(
      id: 'fuel',
      title: 'Tax fuel',
      raises: 6,
      effects: {Stat.emissions: -2, Stat.costOfLiving: 2},
      tags: {'tax': 1, 'emissions': 1, 'cost_of_living': -1},
      mood: {Wealth.poor: -15, Wealth.middling: -8},
    ),
    FunderDef(
      id: 'fuel_rebate',
      title: 'Tax fuel, with a rebate',
      raises: 4,
      effects: {Stat.emissions: -2},
      tags: {'tax': 1, 'emissions': 1},
      mood: {Wealth.poor: -5, Wealth.middling: -8},
      rebateOf: 'fuel',
    ),
  ],
);

void _funderTests() {
  List<FunderDef> edited(
    ContentPack p,
    String id,
    FunderDef Function(FunderDef) f,
  ) => [for (final x in p.funders) x.id == id ? f(x) : x];

  ContentPack withClause(ContentPack p, ClauseDef c) =>
      p.copyWith(clauses: [for (final x in p.clauses) x.id == c.id ? c : x]);

  test('a pack with no funders is valid, and one with funders too', () {
    expect(_pack().funders, isEmpty);
    expect(_funded().funders, hasLength(3));
    expect(validateContent(_funded()), isEmpty);
    expect(
      unknownTags(_funded()).where((x) => x.startsWith('Funder')),
      isEmpty,
    );
  });

  test('a funder and a place wealth survive a round trip through json', () {
    final f = _funded().funders.last;
    expect(FunderDef.fromJson(f.toJson()), f);
    expect(
      PlaceDef.fromJson(_funded().places.first.toJson()).wealth,
      Wealth.middling,
    );
    final rich = _funded().places.first.copyWith(wealth: Wealth.wealthy);
    expect(PlaceDef.fromJson(rich.toJson()).wealth, Wealth.wealthy);
  });

  test('validator rejects duplicate funder ids', () {
    final p = _funded();
    final bad = p.copyWith(funders: [...p.funders, p.funders.first]);
    expect(validateContent(bad), contains('Duplicate funder id "wealthy"'));
  });

  test('validator needs a funder to raise at least 1', () {
    final p = _funded();
    for (final raises in [0, -2]) {
      final bad = p.copyWith(
        funders: edited(p, 'fuel', (f) => f.copyWith(raises: raises)),
      );
      expect(
        validateContent(bad),
        contains('Funder "fuel" raises $raises; must be at least 1'),
      );
    }
  });

  test('validator rejects a funder tag outside the vocabulary', () {
    final p = _funded();
    final bad = p.copyWith(
      funders: edited(
        p,
        'fuel',
        (f) => f.copyWith(tags: {'tax': 1, 'nope': 1}),
      ),
    );
    expect(
      unknownTags(
        bad,
        known: {'tax', 'business', 'emissions', 'cost_of_living'},
      ),
      contains('Funder "fuel" uses unknown tag "nope"'),
    );
  });

  test('validator rejects a funder that raises public opinion', () {
    final p = _funded();
    final bad = p.copyWith(
      funders: edited(p, 'fuel', (f) => f.copyWith(opinion: 1)),
    );
    expect(
      validateContent(bad),
      contains('Funder "fuel" opinion 1 must not be above 0'),
    );
  });

  test('validator rejects a rebate of a funder that does not exist', () {
    final p = _funded();
    final bad = p.copyWith(
      funders: edited(p, 'fuel_rebate', (f) => f.copyWith(rebateOf: 'petrol')),
    );
    expect(
      validateContent(bad),
      contains('Funder "fuel_rebate" is a rebate of unknown funder "petrol"'),
    );
  });

  test('validator needs places wherever there are funders', () {
    final bad = _pack().copyWith(funders: _funded().funders);
    expect(
      validateContent(bad),
      contains('Funders need places: this pack has none'),
    );
  });

  test('validator keeps a non-rider clause cost within -3..5', () {
    final p = _pack();
    final plain = p.clauses.firstWhere((c) => !c.isRider);
    for (final cost in [-3, 0, 5]) {
      expect(
        validateContent(withClause(p, plain.copyWith(budgetCost: cost))),
        isEmpty,
      );
    }
    for (final cost in [6, -4]) {
      expect(
        validateContent(withClause(p, plain.copyWith(budgetCost: cost))),
        contains('Clause "${plain.id}" cost $cost is outside -3..5'),
      );
    }
  });

  test('validator keeps a rider cost at 0 or more', () {
    final p = _pack();
    final rider = p.clauses.firstWhere((c) => c.isRider);
    expect(
      validateContent(withClause(p, rider.copyWith(budgetCost: -1))),
      contains('Rider "${rider.id}" cost -1 must not be negative'),
    );
  });
}
