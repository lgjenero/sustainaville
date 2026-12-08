import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/content/validate.dart';
import 'package:sustainaville/sim/model/world.dart';

/// The one tag vocabulary shared by agendas, clauses and donor demands.
const _tagVocabulary = {
  'nature',
  'air',
  'transit',
  'jobs',
  'tax',
  'business',
  'housing',
  'farming',
  'growth',
  'health',
};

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

    for (final a in p.archetypes) {
      expect(_tagVocabulary, containsAll(a.agenda.keys), reason: a.id);
    }
    for (final c in p.clauses) {
      expect(_tagVocabulary, containsAll(c.tags.keys), reason: c.id);
    }
    for (final d in p.donors) {
      if (d.demandTag != null) {
        expect(_tagVocabulary, contains(d.demandTag), reason: d.id);
      }
    }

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
