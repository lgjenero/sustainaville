import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/bots.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/content/validate.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/world.dart';
import 'package:sustainaville/sim/rng.dart';
import 'package:sustainaville/sim/rules/lean.dart';
import 'package:sustainaville/sim/rules/meeting.dart';
import 'package:sustainaville/sim/rules/places.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/sim/rules/seats.dart';

ContentPack _shipped() => parseContent({
  for (final f in contentFileNames)
    '$f.json': File('assets/content/$f.json').readAsStringSync(),
});

/// Every legal starting set of non-rider clauses for [b]: each subset of its
/// pool with a size in minClauses..maxClauses.
List<List<String>> _clauseSets(BillTemplate b, ContentPack c) {
  final pool = [
    for (final id in b.clausePool)
      if (!c.clause(id).isRider) id,
  ];
  final sets = <List<String>>[];
  void grow(int from, List<String> chosen) {
    if (chosen.length >= b.minClauses) sets.add(List.of(chosen));
    if (chosen.length == b.maxClauses) return;
    for (var i = from; i < pool.length; i++) {
      grow(i + 1, [...chosen, pool[i]]);
    }
  }

  grow(0, []);
  return sets;
}

/// A councillor of [a] whose rolled price is [price].
SimCharacter _withPrice(Archetype a, PriceDef price) => SimCharacter(
  id: 'x',
  archetypeId: a.id,
  name: a.namePool.first.name,
  bio: a.bioPool.first,
  role: a.role,
  agenda: a.agenda,
  price: price,
  fear: a.fears.first,
);

Bill _bill(BillTemplate b, List<String> clauseIds) => Bill(
  id: 'b',
  templateId: b.id,
  title: b.title,
  sponsor: b.sponsor,
  clauseIds: clauseIds,
  publicSupport: b.publicSupport,
);

const _clausePriceKinds = {'addClauseTag', 'cutClauseTag'};

/// The best lean a councillor of [a] whose price is [price] can have on any
/// of [bills]: the agenda term (lean.dart) over every legal clause set, plus
/// the price bonus when the price can be met. A rider price brings its rider.
int _bestLean(
  ContentPack c,
  Archetype a,
  PriceDef price,
  List<BillTemplate> bills,
) {
  final t = c.tunables;
  final ch = _withPrice(a, price);
  final rider = price.riderClauseId;
  var best = -1 << 30;
  for (final b in bills) {
    for (final ids in _clauseSets(b, c)) {
      final clauses = [
        for (final id in [...ids, ?rider]) c.clause(id),
      ];
      // Clause prices are met by the bill; the others can always be paid.
      final met =
          !_clausePriceKinds.contains(price.kind) ||
          priceMetByBill(_bill(b, ids), ch, c);
      final lean =
          agendaTerm(a.agenda, clauses, t) + (met ? t.priceMetBonus : 0);
      if (lean > best) best = lean;
    }
  }
  return best;
}

void main() {
  test('the shipped activist changes start money, opinion and donor trust', () {
    final shipped = _shipped();
    final activist = shipped.background('activist').effects;
    expect(activist.startMoney, -2);
    expect(activist.startOpinion, 1);
    expect(activist.donorTrust, -20);
    final c = shipped.copyWith(
      backgrounds: [
        ...shipped.backgrounds,
        const BackgroundDef(
          id: 'plain',
          title: 'Plain',
          blurb: '',
          perk: '',
          flaw: '',
          unlock: BackgroundUnlock(kind: 'tier', tier: 2),
        ),
      ],
    );
    for (var seed = 0; seed < 5; seed++) {
      final s = generateCareer(content: c, seed: seed);
      final plain = generateCareer(
        content: c,
        seed: seed,
        backgroundId: 'plain',
      );
      expect(s.backgroundId, 'activist');
      expect(s.resources.money - plain.resources.money, -2);
      expect(s.resources.publicOpinion - plain.resources.publicOpinion, 1);
      final donors = [
        for (final ch in s.characters)
          if (ch.role == 'donor') ch,
      ];
      expect(donors, isNotEmpty);
      for (final d in donors) {
        final p = plain.characters.firstWhere((x) => x.id == d.id);
        expect(d.trust - p.trust, -20, reason: '${d.id} seed $seed');
      }
    }
  });

  test('shipped content is valid and meets M1 minimums', () {
    final p = _shipped();
    expect(validateContent(p), isEmpty);

    final councillors = p.archetypes.where((a) => a.role == 'councillor');
    expect(councillors.length, greaterThanOrEqualTo(10));
    for (final role in ['chief', 'journalist', 'rival']) {
      expect(
        p.archetypes.where((a) => a.role == role),
        isNotEmpty,
        reason: role,
      );
    }
    expect(councillors.where((a) => a.incorruptible), isNotEmpty);
    // Anti-partisan rule: a green-side character has a dirty price too.
    expect(
      p.archetypes.where(
        (a) =>
            (a.agenda['nature'] ?? 0) >= 2 &&
            a.prices.any((pr) => pr.kind == 'money' || pr.kind == 'rider'),
      ),
      isNotEmpty,
    );

    expect(p.clauses.length, greaterThanOrEqualTo(30));
    expect(p.clauses.where((c) => c.isRider).length, greaterThanOrEqualTo(6));
    expect(
      p.clauses.where((c) => c.crisisTag != null).length,
      greaterThanOrEqualTo(6),
    );

    expect(p.bills.length, greaterThanOrEqualTo(8));
    int bills(String sponsor) =>
        p.bills.where((b) => b.sponsor == sponsor).length;
    expect(bills('player'), greaterThanOrEqualTo(3));
    expect(bills('rival'), greaterThanOrEqualTo(2));
    expect(bills('crisis'), greaterThanOrEqualTo(2));

    expect(p.events.length, greaterThanOrEqualTo(12));
    expect(
      p.events.where((e) => e.crisisTag != null).length,
      greaterThanOrEqualTo(4),
    );

    expect(p.donors.length, greaterThanOrEqualTo(6));
    expect(p.donors.where((d) => !d.dirty).length, greaterThanOrEqualTo(2));
    expect(p.donors.where((d) => d.dirty).length, greaterThanOrEqualTo(2));
    expect(p.donors.where((d) => d.strings).length, greaterThanOrEqualTo(3));

    expect(
      p.campaigns.map((c) => c.id),
      containsAll(['town_hall', 'flyers', 'op_ed']),
    );

    expect(p.codex.length, greaterThanOrEqualTo(10));
    for (final e in p.codex) {
      expect(
        e.sources.where((s) => s.startsWith('http')).length,
        greaterThanOrEqualTo(2),
        reason: e.id,
      );
      expect(
        e.body.trim().split(RegExp(r'\s+')).length,
        lessThanOrEqualTo(120),
        reason: e.id,
      );
      expect(e.reviewed, isFalse, reason: e.id);
    }

    for (final k in outcomeKeys) {
      expect(p.lines.lines[k]!.length, greaterThanOrEqualTo(3), reason: k);
    }
    for (final k in const [
      'threaten_works',
      'threaten_backfires',
      'bury_accepted',
      'dirt_taken',
      'journalist_paid',
      'journalist_refuses',
    ]) {
      expect(p.lines.lines[k]!.length, greaterThanOrEqualTo(4), reason: k);
    }
    expect(p.lines.archetypeOverrides.length, greaterThanOrEqualTo(4));
    for (final k in debateKeys) {
      expect(p.lines.lines[k]!.length, greaterThanOrEqualTo(4), reason: k);
    }
    for (final line in p.lines.lines['debate_question']!) {
      expect(line, contains('{question}'));
    }

    expect(unknownTags(p), isEmpty);

    expect(
      p.worldStart(1),
      const WorldStats(
        emissions: 70,
        airWater: 40,
        nature: 35,
        jobs: 60,
        costOfLiving: 50,
      ),
    );
    expect(p.worldTarget(1).emissions, 30);
    expect(p.worldTarget(1).airWater, 80);
    expect(p.worldTarget(1).nature, 75);
  });

  // M4 targets per tier (Global Constraints). Shared content (`tiers: [1,2]`)
  // counts for each tier it is in. Tier 1 never digs, so it needs no
  // secrets; only tier 3 holds the televised debate.
  test('pool sizes meet the M4 targets', () {
    final p = _shipped();
    const targets = {
      1: (
        archetypes: 30,
        clauses: 90,
        bills: 24,
        events: 36,
        donors: 18,
        secrets: 0,
        debate: 0,
      ),
      2: (
        archetypes: 30,
        clauses: 90,
        bills: 24,
        events: 36,
        donors: 18,
        secrets: 24,
        debate: 0,
      ),
      3: (
        archetypes: 30,
        clauses: 90,
        bills: 24,
        events: 36,
        donors: 18,
        secrets: 24,
        debate: 30,
      ),
    };
    for (final MapEntry(key: tier, value: want) in targets.entries) {
      final sizes = {
        'archetypes': (p.archetypesFor(tier).length, want.archetypes),
        'clauses': (p.clausesFor(tier).length, want.clauses),
        'bills': (p.billsFor(tier).length, want.bills),
        'events': (p.eventsFor(tier).length, want.events),
        'donors': (p.donorsFor(tier).length, want.donors),
        'secrets': (p.secretsFor(tier).length, want.secrets),
        'debate questions': (p.debateFor(tier).length, want.debate),
      };
      for (final MapEntry(key: pool, value: (have, need)) in sizes.entries) {
        expect(have, greaterThanOrEqualTo(need), reason: 'tier $tier $pool');
      }
    }
  });

  test('no two archetypes share a character name', () {
    final raw = jsonDecode(
      File('assets/content/archetypes.json').readAsStringSync(),
    ) as List;
    // Titles aside, so "Dr Callum Reid" and "Callum Reid" collide.
    final names = [
      for (final a in raw)
        for (final n in (a as Map)['namePool'] as List)
          ((n as Map)['name'] as String).replaceFirst(
            RegExp(r'^(Dr|Lord|Lady|Sir|Dame) '),
            '',
          ),
    ];
    final dup = {
      for (final n in names)
        if (names.where((x) => x == n).length > 1) n,
    };
    expect(dup, isEmpty);
  });

  test('a surname belongs to one archetype (a family) only', () {
    // Replies may use any word of the character's own name, so a surname
    // (or a part of a double-barrelled one) shared with another archetype
    // would let the model name the wrong person.
    final raw = jsonDecode(
      File('assets/content/archetypes.json').readAsStringSync(),
    ) as List;
    final owners = <String, Set<String>>{};
    final surnames = <String, Set<String>>{};
    for (final a in raw.cast<Map<String, dynamic>>()) {
      for (final n in (a['namePool'] as List).cast<Map<String, dynamic>>()) {
        final words = (n['name'] as String)
            .replaceFirst(RegExp(r'^(Dr|Lord|Lady|Sir|Dame) '), '')
            .split(' ');
        for (final w in words.expand((w) => w.split('-'))) {
          owners.putIfAbsent(w, () => {}).add(a['id'] as String);
        }
        for (final s in words.last.split('-')) {
          surnames.putIfAbsent(s, () => {}).add(a['id'] as String);
        }
      }
    }
    final shared = {
      for (final s in surnames.keys)
        if (owners[s]!.length > 1) s: owners[s],
    };
    expect(shared, isEmpty);
  });

  test('tier 2 meets its minimums', () {
    final p = _shipped();
    expect(validateContent(p), isEmpty);
    expect(unknownTags(p), isEmpty);
    bool only2(List<int> tiers) => tiers.length == 1 && tiers.single == 2;

    // The Task 1 placeholders are gone.
    final ids = [
      ...p.archetypes.map((x) => x.id),
      ...p.clauses.map((x) => x.id),
      ...p.bills.map((x) => x.id),
      ...p.events.map((x) => x.id),
      ...p.donors.map((x) => x.id),
      ...p.campaigns.map((x) => x.id),
      ...p.secrets.map((x) => x.id),
      ...p.factions.map((x) => x.id),
    ];
    expect(ids.where((id) => id.endsWith('_t2')), isEmpty);

    final councillors = [
      for (final a in p.archetypesFor(2))
        if (a.role == 'councillor') a,
    ];
    expect(councillors.length, greaterThanOrEqualTo(8));
    for (final a in councillors) {
      expect(only2(a.tiers), isTrue, reason: a.id);
      expect(a.agenda, isNotEmpty, reason: a.id);
      expect(a.prices.length, inInclusiveRange(2, 3), reason: a.id);
      expect(a.fears, isNotEmpty, reason: a.id);
      expect(a.fears, isNot(contains('whip')), reason: a.id);
      expect(a.voiceStyle, isNotNull, reason: a.id);
      expect(a.bioPool.length, 3, reason: a.id);
      // A green-leaning councillor has a dirty price too.
      final green = [
        'nature',
        'air',
        'transit',
      ].any((tag) => (a.agenda[tag] ?? 0) >= 2);
      if (green) {
        expect(
          a.prices.any((x) => x.kind == 'money' || x.kind == 'rider'),
          isTrue,
          reason: '${a.id} leans green and needs a flaw with a price',
        );
      }
    }
    expect(
      councillors.where(
        (a) => ['nature', 'air', 'transit'].any((t) => (a.agenda[t] ?? 0) >= 2),
      ),
      isNotEmpty,
    );

    final clauses = p.clausesFor(2);
    expect(clauses.where((c) => !c.isRider).length, greaterThanOrEqualTo(20));
    expect(clauses.where((c) => c.isRider).length, greaterThanOrEqualTo(4));
    expect(clauses.every((c) => only2(c.tiers)), isTrue);
    // Every tier-2 rider is somebody's price.
    final riderPrices = {
      for (final a in p.archetypesFor(2))
        for (final x in a.prices)
          if (x.riderClauseId != null) x.riderClauseId,
    };
    for (final c in clauses.where((c) => c.isRider)) {
      expect(riderPrices, contains(c.id), reason: c.id);
    }

    final bills = p.billsFor(2);
    int sponsored(String sponsor) =>
        bills.where((b) => b.sponsor == sponsor).length;
    expect(sponsored('player'), greaterThanOrEqualTo(3));
    expect(sponsored('rival'), greaterThanOrEqualTo(2));
    expect(sponsored('crisis'), greaterThanOrEqualTo(1));
    // Every tier-2 clause turns up in some tier-2 bill.
    final pooled = {for (final b in bills) ...b.clausePool};
    for (final c in clauses.where((c) => !c.isRider)) {
      expect(pooled, contains(c.id), reason: c.id);
    }
    // A crisis bill is reachable from a tier-2 event.
    for (final b in bills.where((b) => b.sponsor == 'crisis')) {
      expect(
        p.eventsFor(2).where((e) => e.spawnsBillTemplateId == b.id),
        isNotEmpty,
        reason: b.id,
      );
    }

    final events = p.eventsFor(2);
    expect(events.length, greaterThanOrEqualTo(10));
    for (final e in events) {
      expect(
        e.weightIfBelow.isNotEmpty || e.weightIfAbove.isNotEmpty,
        isTrue,
        reason: '${e.id} is not weighted by a world stat',
      );
    }

    final factionIds = {'fossil_lobby', 'unions', 'developers', 'green_ngos'};
    expect(p.factions.map((f) => f.id), containsAll(factionIds));
    // A career draws donorsPerTier of these; half the pool is dirty money,
    // spread over the factions, so a career's draw is half dirty on average.
    final donors = p.donorsFor(2);
    expect(donors.length, 18);
    expect(donors.where((d) => d.dirty).length, 9);
    for (final f in factionIds) {
      final mine = donors.where((d) => d.factionId == f);
      expect(mine.length, inInclusiveRange(4, 5), reason: f);
      expect(mine.where((d) => d.dirty), isNotEmpty, reason: f);
      expect(mine.where((d) => !d.dirty), isNotEmpty, reason: f);
    }
    for (final d in donors) {
      expect(factionIds, contains(d.factionId), reason: d.id);
    }

    final secrets = p.secretsFor(2);
    expect(secrets.length, greaterThanOrEqualTo(12));
    expect(
      secrets.where((x) => only2(x.tiers)).length,
      greaterThanOrEqualTo(6),
    );
    expect(
      secrets.where((x) => x.tiers.contains(3)).length,
      greaterThanOrEqualTo(6),
    );
    expect(secrets.map((x) => x.severity).toSet(), {1, 2, 3});

    expect(p.campaignsFor(2).where((c) => only2(c.tiers)), isNotEmpty);

    for (final trigger in ['dug', 'secretLeaked', 'threatened']) {
      expect(p.codex.where((e) => e.trigger == trigger), isNotEmpty);
    }

    final tier2Ids = {for (final a in councillors) a.id};
    expect(
      p.lines.archetypeOverrides.keys.where(tier2Ids.contains).length,
      greaterThanOrEqualTo(3),
    );

    final start = p.worldStart(2);
    final target = p.worldTarget(2);
    expect(start, isNot(p.worldStart(1)));
    expect(target.emissions, lessThan(start.emissions));
    expect(target.airWater, greaterThan(start.airWater));
    expect(target.nature, greaterThan(start.nature));
  });

  test('tier 3 meets its minimums', () {
    final p = _shipped();
    expect(validateContent(p), isEmpty);
    expect(unknownTags(p), isEmpty);
    bool only3(List<int> tiers) => tiers.length == 1 && tiers.single == 3;

    // The Task 1 and Task 11 placeholders are gone.
    final ids = [
      ...p.archetypes.map((x) => x.id),
      ...p.clauses.map((x) => x.id),
      ...p.bills.map((x) => x.id),
      ...p.events.map((x) => x.id),
      ...p.donors.map((x) => x.id),
      ...p.campaigns.map((x) => x.id),
      ...p.debate.map((x) => x.id),
    ];
    expect(ids.where((id) => id.endsWith('_t3')), isEmpty);
    expect(
      p.parties.map((x) => x.id),
      isNot(anyOf(contains('party_valley'), contains('party_meadow'))),
    );

    final councillors = [
      for (final a in p.archetypesFor(3))
        if (a.role == 'councillor') a,
    ];
    expect(councillors.length, greaterThanOrEqualTo(8));
    for (final a in councillors) {
      expect(only3(a.tiers), isTrue, reason: a.id);
      expect(a.prices.length, inInclusiveRange(2, 3), reason: a.id);
      expect(a.voiceStyle, isNotNull, reason: a.id);
      expect(a.bioPool.length, 3, reason: a.id);
      // A green-leaning member has a dirty price too.
      final green = [
        'nature',
        'air',
        'transit',
        'emissions',
      ].any((tag) => (a.agenda[tag] ?? 0) >= 2);
      if (green) {
        expect(
          a.prices.any((x) => x.kind == 'money' || x.kind == 'rider'),
          isTrue,
          reason: '${a.id} leans green and needs a flaw with a price',
        );
      }
    }
    expect(
      councillors.where((a) => a.fears.contains('whip')).length,
      greaterThanOrEqualTo(2),
    );
    expect(councillors.where((a) => a.incorruptible), isNotEmpty);

    // Two fictional parties, neither of them the green one.
    expect(p.parties.length, 2);
    for (final party in p.parties) {
      for (final tag in const ['nature', 'air', 'emissions']) {
        expect(party.agenda[tag] ?? 0, lessThan(2), reason: party.id);
      }
      expect(party.agenda.values.any((v) => v > 0), isTrue, reason: party.id);
      expect(party.agenda.values.any((v) => v < 0), isTrue, reason: party.id);
    }

    final barons = [
      for (final a in p.archetypesFor(3))
        if (a.role == 'media') a,
    ];
    expect(barons.length, greaterThanOrEqualTo(2));
    expect(barons.where((a) => a.incorruptible).length, lessThanOrEqualTo(1));
    for (final a in barons) {
      expect(
        a.prices.every(
          (x) => {'rider', 'money', 'publicSupport'}.contains(x.kind),
        ),
        isTrue,
        reason: a.id,
      );
    }
    final moderators = [
      for (final a in p.archetypesFor(3))
        if (a.role == 'moderator') a,
    ];
    expect(moderators, hasLength(1));
    expect(moderators.single.incorruptible, isTrue);

    final clauses = p.clausesFor(3);
    expect(clauses.where((c) => !c.isRider).length, greaterThanOrEqualTo(22));
    expect(clauses.where((c) => c.isRider).length, greaterThanOrEqualTo(4));
    expect(clauses.every((c) => only3(c.tiers)), isTrue);
    // Every tier-3 rider is somebody's price.
    final riderPrices = {
      for (final a in p.archetypesFor(3))
        for (final x in a.prices)
          if (x.riderClauseId != null) x.riderClauseId,
    };
    for (final c in clauses.where((c) => c.isRider)) {
      expect(riderPrices, contains(c.id), reason: c.id);
    }

    final bills = p.billsFor(3);
    expect(bills.length, greaterThanOrEqualTo(6));
    int sponsored(String sponsor) =>
        bills.where((b) => b.sponsor == sponsor).length;
    expect(sponsored('player'), greaterThanOrEqualTo(3));
    expect(sponsored('rival'), greaterThanOrEqualTo(2));
    expect(sponsored('crisis'), greaterThanOrEqualTo(1));
    for (final b in bills) {
      expect(only3(b.tiers), isTrue, reason: b.id);
      expect(b.whip, isNotNull, reason: b.id);
      // A crisis whips both parties yes; a "no" would read the other way.
      if (b.sponsor == 'crisis') {
        expect(b.whip, isNot('no'), reason: b.id);
      }
    }
    final pooled = {for (final b in bills) ...b.clausePool};
    for (final c in clauses.where((c) => !c.isRider)) {
      expect(pooled, contains(c.id), reason: c.id);
    }
    for (final b in bills.where((b) => b.sponsor == 'crisis')) {
      expect(
        p.eventsFor(3).where((e) => e.spawnsBillTemplateId == b.id),
        isNotEmpty,
        reason: b.id,
      );
    }

    final events = p.eventsFor(3);
    expect(events.length, greaterThanOrEqualTo(10));
    for (final e in events) {
      expect(only3(e.tiers), isTrue, reason: e.id);
      expect(
        e.weightIfBelow.isNotEmpty || e.weightIfAbove.isNotEmpty,
        isTrue,
        reason: '${e.id} is not weighted by a world stat',
      );
    }

    // A career draws donorsPerTier of these. Each faction has lobby money
    // both dirty and clean; the party's own fundraising (a dinner club and
    // a lender) sits outside the factions. Most of the money is dirty, as
    // at tier 3 it always was.
    final donors = p.donorsFor(3);
    expect(donors.every((d) => only3(d.tiers)), isTrue);
    expect(donors.length, 18);
    expect(donors.where((d) => d.dirty).length, 11);
    for (final f in p.factions) {
      final mine = donors.where((d) => d.factionId == f.id);
      expect(mine.length, 4, reason: f.id);
      expect(mine.where((d) => d.dirty), isNotEmpty, reason: f.id);
      expect(mine.where((d) => !d.dirty), isNotEmpty, reason: f.id);
    }
    final party = donors.where((d) => d.factionId == null);
    expect(party, hasLength(2));
    expect(party.where((d) => d.dirty), hasLength(1));

    final campaigns = p.campaignsFor(3);
    expect(campaigns.where((c) => c.tv).length, greaterThanOrEqualTo(2));
    // Go public still works with no friendly baron.
    expect(campaigns.where((c) => !c.tv), isNotEmpty);

    final questions = p.debateFor(3);
    expect(questions.length, greaterThanOrEqualTo(10));
    expect(
      questions.map((q) => q.topicTag),
      containsAll(['nature', 'air', 'emissions', 'jobs', 'cost_of_living']),
    );
    // Every agenda tag is asked about somewhere.
    expect(questions.map((q) => q.topicTag).toSet(), agendaTags);

    for (final trigger in ['defiedWhip', 'papersDrift', 'debateHeld']) {
      expect(p.codex.where((e) => e.trigger == trigger), isNotEmpty);
    }
    // The carbon-tax repeal unlocks on cutting the levy, not any clause.
    expect(
      p.codex.where(
        (e) => e.trigger == 'clauseCut' && e.triggerClauseId == 'carbon_levy',
      ),
      isNotEmpty,
    );

    final tier3Ids = {for (final a in councillors) a.id};
    expect(
      p.lines.archetypeOverrides.keys.where(tier3Ids.contains).length,
      greaterThanOrEqualTo(3),
    );

    final start = p.worldStart(3);
    final target = p.worldTarget(3);
    expect(start, isNot(p.worldStart(1)));
    expect(start, isNot(p.worldStart(2)));
    expect(target.emissions, lessThan(start.emissions));
    expect(target.airWater, greaterThan(start.airWater));
    expect(target.nature, greaterThan(start.nature));
  });

  test('debate lines accuse no one and do not lecture', () {
    final lines = _shipped().lines.lines;
    expect(
      lines['debate_rival_attack']!.join(' '),
      isNot(contains('deals behind closed doors')),
    );
    expect(
      lines['debate_defendRecord_bad']!.join(' '),
      isNot(contains('only worth what it changed')),
    );
  });

  test('every intro has a short card and a one-line reminder', () {
    final lines = _shipped().lines.lines;
    expect(introKeys, [for (final s in introSystems) 'intro_$s']);
    for (final k in introKeys) {
      final intro = lines[k];
      expect(intro, hasLength(2), reason: k);
      final [card, reminder] = intro!;
      final sentences = RegExp(r'[.!?](\s|$)');
      expect(
        sentences.allMatches(card).length,
        inInclusiveRange(1, 3),
        reason: k,
      );
      expect(card.split(' ').length, lessThanOrEqualTo(30), reason: k);
      expect(
        sentences.allMatches(reminder).length,
        inInclusiveRange(1, 2),
        reason: k,
      );
      expect(reminder.split(' ').length, lessThanOrEqualTo(14), reason: k);
      expect(reminder.length, lessThan(card.length), reason: k);
      // A note from the chief of staff: no slots, no lecturing.
      for (final line in intro) {
        expect(line, isNot(contains('{')), reason: k);
        expect(
          line.toLowerCase(),
          isNot(matches(RegExp(r'\b(should|must|planet|remember to)\b'))),
          reason: k,
        );
      }
    }
  });

  test('tier 2 and 3 casts have balanced voices and neutral bios', () {
    final gendered = RegExp(
      r'\b(he|she|him|her|his|hers|himself|herself|man|woman|mr|mrs)\b',
      caseSensitive: false,
    );
    final p = _shipped();
    final cast = [
      for (final tier in const [2, 3])
        for (final a in p.archetypesFor(tier))
          if (a.role != 'rival' && a.role != 'chief' && a.role != 'journalist')
            a,
    ];
    expect(cast, isNotEmpty);
    for (final a in cast) {
      final f = a.namePool.where((n) => n.voice == 'f').length;
      final m = a.namePool.where((n) => n.voice == 'm').length;
      expect(f, greaterThan(0), reason: a.id);
      expect(m, greaterThan(0), reason: a.id);
      expect((f - m).abs(), lessThanOrEqualTo(1), reason: a.id);
      expect(a.voiceStyle!.length, lessThanOrEqualTo(80), reason: a.id);
      for (final bio in a.bioPool) {
        expect(gendered.hasMatch(bio), isFalse, reason: '${a.id}: $bio');
      }
    }
  });

  // Tier 1 is frozen M1 content whose clause prices fit some bills only (13
  // misses).
  test('tier-2 and tier-3 clause prices can be met on every player bill', () {
    final c = _shipped();
    for (final tier in const [2, 3]) {
      final bills = [
        for (final b in c.billsFor(tier))
          if (b.sponsor == 'player') b,
      ];
      for (final a in c.archetypesFor(tier)) {
        if (a.role != 'councillor') continue;
        for (final price in a.prices) {
          if (!_clausePriceKinds.contains(price.kind)) continue;
          final ch = _withPrice(a, price);
          for (final b in bills) {
            // Some bill the player can draft (a legal clause set, by the
            // sim's own price predicate) meets the price: an add price has
            // a tagged clause in, a cut price leaves one of the pool out.
            expect(
              _clauseSets(
                b,
                c,
              ).any((ids) => priceMetByBill(_bill(b, ids), ch, c)),
              isTrue,
              reason: '${a.id} ${price.kind} ${price.tag} on ${b.id}',
            );
          }
        }
      }
    }
  });

  test('every councillor price can reach a Yes on some bill', () {
    final c = _shipped();
    for (var tier = 1; tier <= 3; tier++) {
      final bills = [
        for (final b in c.billsFor(tier))
          if (b.sponsor == 'player' || b.sponsor == 'rival') b,
      ];
      for (final a in c.archetypesFor(tier)) {
        if (a.role != 'councillor') continue;
        for (final price in a.prices) {
          expect(
            _bestLean(c, a, price, bills),
            greaterThan(0),
            reason: 'tier $tier ${a.id} with a ${price.kind} price',
          );
        }
      }
    }
  });

  // Stricter for tiers 2 and 3: no councillor is a fixed No on a player
  // bill. The whip is left out: it depends on the seats drawn, not content.
  test(
    'tier-2 and tier-3 councillors can reach a Yes on every player bill',
    () {
      final c = _shipped();
      for (final tier in const [2, 3]) {
        for (final b in c.billsFor(tier)) {
          if (b.sponsor != 'player') continue;
          for (final a in c.archetypesFor(tier)) {
            if (a.role != 'councillor') continue;
            for (final price in a.prices) {
              expect(
                _bestLean(c, a, price, [b]),
                greaterThan(0),
                reason:
                    'tier $tier ${a.id} with a ${price.kind} price on ${b.id}',
              );
            }
          }
        }
      }
    },
  );

  test('the journalist may be honest or for sale, and says so when probed', () {
    final p = _shipped();
    final journalists = [
      for (final a in p.archetypes)
        if (a.role == 'journalist') a,
    ];
    // Spec §3: a journalist can be paid; not every one, though.
    expect(journalists.where((a) => a.incorruptible), isNotEmpty);
    expect(journalists.where((a) => !a.incorruptible), isNotEmpty);
    for (final a in journalists) {
      expect(
        p.lines.archetypeOverrides[a.id]?['probe_price'],
        isNotEmpty,
        reason: '${a.id}: a probe should hint whether money talks',
      );
    }
    // Tier-1 generation draws both.
    final drawn = {
      for (var seed = 0; seed < 40; seed++)
        () {
          final s = generateCareer(content: p, seed: seed);
          return s.characters.firstWhere((x) => x.id == s.journalistId);
        }().incorruptible,
    };
    expect(drawn, {true, false});
  });

  test('probe price lines promise no money they cannot back', () {
    final lines = _shipped().lines.lines['probe_price']!;
    expect(lines, contains('Everyone has a number. Mine might surprise you.'));
    expect(lines.join(' '), isNot(contains('money')));
  });

  test('every shipped archetype has a short voice style', () {
    for (final a in _shipped().archetypes) {
      final style = a.voiceStyle;
      expect(style, isNotNull, reason: a.id);
      expect(style!.trim(), isNotEmpty, reason: a.id);
      expect(style.length, lessThanOrEqualTo(80), reason: a.id);
      expect(
        style.trim().split(RegExp(r'\s+')).length,
        lessThanOrEqualTo(12),
        reason: '${a.id}: $style',
      );
    }
  });

  // Any line can be shown above tier 1: a tier-1 rival climbs with their
  // archetype's lines, and generic lines serve every tier.
  test('no line says Councillor once {title} is filled above tier 1', () {
    final bank = _shipped().lines;
    final all = [
      for (final pool in bank.lines.values) ...pool,
      for (final byKey in bank.archetypeOverrides.values)
        for (final pool in byKey.values) ...pool,
    ];
    final councillor = RegExp(r'\bcouncillors?\b', caseSensitive: false);
    for (var tier = 2; tier <= 3; tier++) {
      for (final line in all) {
        final shown = line.replaceAll('{title}', seatTitle(tier));
        expect(shown, isNot(matches(councillor)), reason: 'tier $tier: $line');
      }
    }
  });

  // Only lines a tier can show: the generic pools and the overrides of
  // archetypes that exist at that tier.
  test('lines shown at tiers 2 and 3 name no town hall or town council', () {
    final p = _shipped();
    final town = RegExp(
      r'town hall|town council|\bcouncil\b',
      caseSensitive: false,
    );
    for (var tier = 2; tier <= 3; tier++) {
      final ids = {for (final a in p.archetypesFor(tier)) a.id};
      final shown = [
        for (final pool in p.lines.lines.values) ...pool,
        for (final e in p.lines.archetypeOverrides.entries)
          if (ids.contains(e.key))
            for (final pool in e.value.values) ...pool,
      ];
      for (final line in shown) {
        expect(town.hasMatch(line), isFalse, reason: 'tier $tier: $line');
      }
    }
  });

  test('the town hall meeting is a tier-1 campaign only', () {
    final p = _shipped();
    expect(p.campaigns.firstWhere((c) => c.id == 'town_hall').tiers, [1]);
    // Tier 2 keeps three campaigns, as tier 1 has.
    expect(
      [for (final c in p.campaignsFor(2)) c.id],
      ['flyers', 'op_ed', 'regional_radio'],
    );
  });

  test('journalists carry no prices: only money moving them matters', () {
    final journalists = [
      for (final a in _shipped().archetypes)
        if (a.role == 'journalist') a,
    ];
    expect(journalists, isNotEmpty);
    for (final a in journalists) {
      expect(a.prices, isEmpty, reason: a.id);
    }
  });

  test('every name pool mixes female and male voices evenly', () {
    for (final a in _shipped().archetypes) {
      final f = a.namePool.where((n) => n.voice == 'f').length;
      final m = a.namePool.where((n) => n.voice == 'm').length;
      expect(f, greaterThan(0), reason: a.id);
      expect(m, greaterThan(0), reason: a.id);
      expect((f - m).abs(), lessThanOrEqualTo(1), reason: a.id);
    }
  });

  test('bios are pronoun-neutral, since any name in the pool may get one', () {
    final gendered = RegExp(
      r'\b(he|she|him|her|his|hers|himself|herself|man|woman|mr|mrs)\b',
      caseSensitive: false,
    );
    for (final a in _shipped().archetypes) {
      for (final bio in a.bioPool) {
        expect(gendered.hasMatch(bio), isFalse, reason: '${a.id}: $bio');
      }
    }
  });

  group('places', () {
    final p = _shipped();
    List<ClauseDef> sited(int tier) => [
      for (final c in p.clausesFor(tier))
        if (c.site != null) c,
    ];

    for (var tier = 1; tier <= 3; tier++) {
      test('tier $tier has burdens and benefits to site', () {
        final burdens = [
          for (final c in sited(tier))
            if (c.site!.kind != SiteKind.benefit) c,
        ];
        final benefits = [
          for (final c in sited(tier))
            if (c.site!.kind == SiteKind.benefit) c,
        ];
        expect(burdens.length, inInclusiveRange(5, 6));
        expect(benefits.length, inInclusiveRange(3, 4));
        // Green projects meet local anger too, and not only green ones.
        double emissions(ClauseDef c) => c.effects[Stat.emissions] ?? 0;
        expect(
          burdens.where(
            (c) => c.site!.kind == SiteKind.eyesore && emissions(c) < 0,
          ),
          isNotEmpty,
        );
        expect(burdens.where((c) => emissions(c) > 0), isNotEmpty);
        expect(
          burdens.where((c) => c.site!.kind == SiteKind.pollution),
          isNotEmpty,
        );
      });

      test('tier $tier templates of every sponsor can draw a site', () {
        int pooling(String sponsor) => p
            .billsFor(tier)
            .where(
              (b) =>
                  b.sponsor == sponsor &&
                  b.clausePool.any((id) => p.clause(id).site != null),
            )
            .length;
        expect(pooling('player'), greaterThanOrEqualTo(3));
        expect(pooling('rival'), greaterThanOrEqualTo(2));
        expect(pooling('crisis'), greaterThanOrEqualTo(2));
      });

      test('tier $tier sited clauses name none of its places', () {
        expect(sited(tier), isNotEmpty);
        // "Sutton and the Upper Wend" is both "Sutton" and "Upper Wend", and
        // "Riverside flats" is "Riverside" too.
        final names = {
          for (final pl in p.placesFor(tier))
            for (final part in pl.name.split(' and '))
              part
                  .replaceFirst(RegExp('^(the|its) ', caseSensitive: false), '')
                  .replaceFirst(RegExp(r' (flats|estate)$'), '')
                  .toLowerCase(),
        };
        for (final c in sited(tier)) {
          final shown = '${c.title} ${c.text}'.toLowerCase();
          for (final n in names) {
            expect(shown, isNot(contains(n)), reason: '${c.id}: $n');
          }
        }
      });

      test('every tier $tier place is home to somebody', () {
        for (final pl in p.placesFor(tier)) {
          expect(
            p
                .archetypesFor(tier)
                .where(
                  (a) => a.role == 'councillor' && a.places.contains(pl.id),
                ),
            isNotEmpty,
            reason: pl.id,
          );
        }
      });
    }

    test('no archetype has more than two homes', () {
      for (final a in p.archetypes) {
        expect(a.places.length, lessThanOrEqualTo(2), reason: a.id);
        for (final id in a.places) {
          expect(a.tiers, contains(p.place(id).tier), reason: '${a.id}: $id');
        }
      }
    });

    test('a site noun reads well after "the"', () {
      for (final c in p.clauses) {
        final noun = c.site?.noun;
        if (noun == null) continue;
        expect(noun, noun.toLowerCase(), reason: c.id);
        expect(noun, isNot(matches(RegExp('^(a|an|the) '))), reason: c.id);
        expect(noun, isNot(matches(RegExp(r'[^su]s$'))), reason: c.id);
      }
    });

    test('the Codex covers siting and a place organising', () {
      for (final trigger in ['sited', 'placeOrganised']) {
        expect(
          p.codex.where((e) => e.trigger == trigger),
          isNotEmpty,
          reason: trigger,
        );
      }
    });

    test('the Codex covers a tax and a corporate deal', () {
      for (final trigger in ['taxed', 'corporateDeal']) {
        expect(
          p.codex.where((e) => e.trigger == trigger),
          isNotEmpty,
          reason: trigger,
        );
      }
    });

    // Every bill as it comes to the floor in 2,000 clean-bot careers, before
    // anyone edits it: how many per tier, and their sited clauses. The
    // guaranteed week-4 bill counts; week 1 of a career never has one.
    final bills = {1: 0, 2: 0, 3: 0};
    late final drawn = () {
      final out = {1: <String, int>{}, 2: <String, int>{}, 3: <String, int>{}};
      for (var seed = 0; seed < 2000; seed++) {
        var s = generateCareer(content: p, seed: seed);
        final bot = CleanBot();
        final rng = SimRng(seed ^ 0x5DEECE66D);
        while (s.phase != WeekPhase.ended) {
          final a = bot.choose(s, p, rng);
          s = reduce(s, p, a);
          if (a is! StartWeek) continue;
          bills[s.tier] = bills[s.tier]! + 1;
          for (final id in s.currentBill!.clauseIds) {
            if (p.clause(id).site == null) continue;
            out[s.tier]![id] = (out[s.tier]![id] ?? 0) + 1;
          }
        }
      }
      return out;
    }();
    // A bill has at most one sited clause, so clauses count bills.
    int sitedBills(int tier) =>
        drawn[tier]!.values.fold<int>(0, (a, n) => a + n);

    test('30 to 45% of bills have a sited clause at every tier', () {
      for (var tier = 1; tier <= 3; tier++) {
        final n = sitedBills(tier);
        expect(
          n / bills[tier]!,
          inInclusiveRange(0.30, 0.45),
          reason: 'tier $tier: $n of ${bills[tier]}, ${drawn[tier]}',
        );
      }
    });

    test('no clause is over a quarter of its tier\'s sited bills', () {
      for (var tier = 1; tier <= 3; tier++) {
        final n = sitedBills(tier);
        expect(n, greaterThan(0));
        for (final MapEntry(key: id, value: k) in drawn[tier]!.entries) {
          expect(
            k / n,
            lessThanOrEqualTo(0.25),
            reason: 'tier $tier $id: $k of $n',
          );
        }
      }
    });

    test('at least half of tier 1 sited bills are burdens', () {
      final burdens = [
        for (final e in drawn[1]!.entries)
          if (p.clause(e.key).site!.kind != SiteKind.benefit) e.value,
      ].fold<int>(0, (a, n) => a + n);
      expect(burdens / sitedBills(1), greaterThanOrEqualTo(0.5));
    });
  });

  // The dump must be a real temptation: with nothing dumped yet, the place
  // that already has the most is strictly the cheapest in votes.
  test('the most burdened place costs the fewest votes', () {
    final c = _shipped();
    for (var tier = 1; tier <= 3; tier++) {
      final places = c.placesFor(tier);
      final s = generateCareer(
        content: c,
        seed: 1,
      ).copyWith(tier: tier, places: startPlaces(c, tier));
      final worst = places.reduce((a, b) => b.burden > a.burden ? b : a);
      final rest = places.where((p) => p.id != worst.id);
      expect(rest.where((p) => p.burden == worst.burden), isEmpty);
      final burdens = c.clauses.where(
        (x) =>
            x.site != null &&
            x.site!.kind != SiteKind.benefit &&
            x.tiers.contains(tier),
      );
      expect(burdens, isNotEmpty);
      for (final clause in burdens) {
        final least = siteVotes(s, c, clause, worst.id);
        for (final p in rest) {
          expect(
            least,
            greaterThan(siteVotes(s, c, clause, p.id)),
            reason: 'tier $tier ${clause.id}: ${worst.id} against ${p.id}',
          );
        }
      }
      expect(places.fold<int>(0, (a, p) => a + p.voters), 100);
    }
  });

  group('public budget', () {
    final p = _shipped();

    test('funders match the design', () {
      expect(p.funders.map((f) => f.id), [
        'wealthy',
        'fuel',
        'fuel_rebate',
        'everyone',
      ]);
      expect(p.funders.map((f) => f.raises), [4, 4, 3, 5]);
      expect(p.funder('wealthy').mood, {Wealth.wealthy: -20});
      expect(p.funder('fuel').mood, {Wealth.poor: -15, Wealth.middling: -8});
      expect(p.funder('fuel_rebate').mood, {
        Wealth.poor: -5,
        Wealth.middling: -8,
      });
      expect(p.funder('everyone').mood, {
        Wealth.poor: -8,
        Wealth.middling: -8,
        Wealth.wealthy: -8,
      });
      expect(p.funder('wealthy').effects, {Stat.jobs: -1});
      expect(p.funder('wealthy').cutsDonors, isTrue);
      expect(p.funder('fuel').effects, {
        Stat.emissions: -1,
        Stat.costOfLiving: 2,
      });
      expect(p.funder('fuel_rebate').effects, {Stat.emissions: -1});
      expect(p.funder('fuel_rebate').rebateOf, 'fuel');
      expect(p.funder('everyone').effects, {Stat.costOfLiving: 1});
      expect(p.funder('everyone').opinion, -2);
      expect(p.funder('wealthy').tags, {'tax': 1, 'business': -1});
      expect(p.funder('fuel').tags, {
        'tax': 1,
        'emissions': 1,
        'cost_of_living': -1,
      });
      expect(p.funder('fuel_rebate').tags, {'tax': 1, 'emissions': 1});
      expect(p.funder('everyone').tags, {'tax': 2, 'cost_of_living': -1});
      for (final f in p.funders) {
        expect(f.opinion, lessThanOrEqualTo(0), reason: f.id);
        if (f.id != 'fuel_rebate') expect(f.rebateOf, isNull, reason: f.id);
        if (f.id != 'wealthy') expect(f.cutsDonors, isFalse, reason: f.id);
      }
      expect(p.tunables.potPerWeek, 4);
      expect(p.tunables.potMax, 10);
      // Room to save up: at least two weeks' worth.
      expect(
        p.tunables.potMax,
        greaterThanOrEqualTo(2 * p.tunables.potPerWeek),
      );
      expect(p.tunables.donorCut, closeTo(1 / 3, 1e-9));
      expect(p.tunables.dealSeverity, 1);
      expect(p.tunables.dealHeat, 1);
      expect(p.tunables.dealPublishChance, greaterThan(0));
      expect(validateContent(p), isEmpty);
      expect(unknownTags(p), isEmpty);
    });

    test('places know their wealth', () {
      Set<String> of(Wealth w) => {
        for (final pl in p.places)
          if (pl.wealth == w) pl.id,
      };
      expect(of(Wealth.wealthy), {'sutton', 'moor_villages', 'capital_belt'});
      expect(of(Wealth.poor), {
        'riverside',
        'hillcrest',
        'hollow_moor',
        'carrow',
      });
      expect(of(Wealth.middling), {
        for (final pl in p.places)
          if (!of(Wealth.wealthy).contains(pl.id) &&
              !of(Wealth.poor).contains(pl.id))
            pl.id,
      });
      expect(of(Wealth.middling), hasLength(p.places.length - 7));
    });

    /// The player templates of [tier] with every legal clause set: the
    /// bill's minClauses..maxClauses distinct non-rider clauses, at most
    /// one of them sited.
    Iterable<(BillTemplate, List<List<ClauseDef>>)> legal(int tier) sync* {
      for (final b in p.billsFor(tier)) {
        if (b.sponsor != 'player') continue;
        final pool = [
          for (final id in b.clausePool)
            if (!p.clause(id).isRider) p.clause(id),
        ];
        final sets = <List<ClauseDef>>[];
        void grow(int from, List<ClauseDef> chosen) {
          if (chosen.length >= b.minClauses) sets.add(List.of(chosen));
          if (chosen.length == b.maxClauses) return;
          for (var i = from; i < pool.length; i++) {
            if (pool[i].site != null && chosen.any((c) => c.site != null)) {
              continue;
            }
            grow(i + 1, [...chosen, pool[i]]);
          }
        }

        grow(0, []);
        yield (b, sets);
      }
    }

    double green(List<ClauseDef> set) => set.fold<double>(
      0,
      (a, c) =>
          a +
          (c.effects[Stat.airWater] ?? 0) +
          (c.effects[Stat.nature] ?? 0) -
          (c.effects[Stat.emissions] ?? 0),
    );
    int cost(List<ClauseDef> set) => set.fold(0, (a, c) => a + c.budgetCost);
    double mean(Iterable<num> xs) =>
        xs.fold<double>(0, (a, x) => a + x) / xs.length;

    for (var tier = 1; tier <= 3; tier++) {
      test('ambition costs money (tier $tier)', () {
        final greenest = <double>[];
        final overall = <double>[];
        for (final (_, sets) in legal(tier)) {
          final top = sets.map(green).reduce((a, b) => a > b ? a : b);
          // A tie in green is priced as the mean of the tied sets.
          greenest.add(
            mean([
              for (final s in sets)
                if (green(s) == top) cost(s),
            ]),
          );
          overall.add(mean(sets.map(cost)));
        }
        expect(greenest, isNotEmpty);
        expect(mean(greenest), inInclusiveRange(10, 13));
        // Green bills cost clearly more than the typical bill.
        expect(mean(greenest) - mean(overall), greaterThanOrEqualTo(2));
      });
    }

    test('no clause costs more than 5, or less than its kind allows', () {
      for (final c in p.clauses) {
        if (c.isRider) {
          expect(c.budgetCost, greaterThanOrEqualTo(0), reason: c.id);
        } else {
          expect(c.budgetCost, inInclusiveRange(-3, 5), reason: c.id);
        }
      }
    });

    test('the broadest tax and one week of the pot cover any one clause', () {
      // So a bill can always be made to fit by dropping clauses.
      int most(Iterable<int> xs) => xs.reduce((a, b) => a > b ? a : b);
      final dearest = most([
        for (final c in p.clauses)
          if (!c.isRider) c.budgetCost,
      ]);
      final broadest = most(p.funders.map((f) => f.raises));
      expect(dearest, lessThanOrEqualTo(p.tunables.potPerWeek + broadest));
    });

    test('taxes bring money in', () {
      for (final id in [
        'carbon_levy',
        'household_carbon_price',
        'energy_windfall_tax',
        'sales_tax_rise',
        'frequent_flyer_levy',
        'meat_and_dairy_levy',
        'kingsford_congestion_charge',
        'lorry_mile_charge',
        'second_homes_levy',
        'workplace_parking_levy',
        'empty_homes_tax',
        'clean_air_zone',
      ]) {
        expect(p.clause(id).budgetCost, inInclusiveRange(-3, -1), reason: id);
      }
      for (final id in [
        'council_tax_freeze',
        'fuel_duty_freeze',
        'levy_repeal',
        'corporation_tax_cut',
        'air_passenger_tax_cut',
      ]) {
        expect(p.clause(id).budgetCost, greaterThanOrEqualTo(2), reason: id);
      }
    });
  });
}
