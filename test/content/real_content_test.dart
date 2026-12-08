import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/content/validate.dart';
import 'package:sustainaville/sim/model/world.dart';

ContentPack _shipped() => parseContent({
  for (final f in contentFileNames)
    '$f.json': File('assets/content/$f.json').readAsStringSync(),
});

void main() {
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
    expect(clauses.length, greaterThanOrEqualTo(20));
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
    expect(
      events
          .where(
            (e) => e.weightIfBelow.isNotEmpty || e.weightIfAbove.isNotEmpty,
          )
          .length,
      greaterThanOrEqualTo(8),
    );

    final factionIds = {'fossil_lobby', 'unions', 'developers', 'green_ngos'};
    expect(p.factions.map((f) => f.id), containsAll(factionIds));
    final donors = p.donorsFor(2);
    expect(donors.length, 6);
    expect(donors.where((d) => d.dirty).length, 3);
    for (final f in factionIds) {
      final mine = donors.where((d) => d.factionId == f).length;
      expect(mine, inInclusiveRange(1, 2), reason: f);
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

  test('tier 2 councillors have balanced voices and neutral bios', () {
    final gendered = RegExp(
      r'\b(he|she|him|her|his|hers|himself|herself)\b',
      caseSensitive: false,
    );
    final p = _shipped();
    final cast = [
      for (final a in p.archetypesFor(2))
        if (a.role == 'councillor' || a.role == 'donor') a,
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
      r'\b(he|she|him|her|his|hers|himself|herself)\b',
      caseSensitive: false,
    );
    for (final a in _shipped().archetypes) {
      for (final bio in a.bioPool) {
        expect(gendered.hasMatch(bio), isFalse, reason: '${a.id}: $bio');
      }
    }
  });
}
