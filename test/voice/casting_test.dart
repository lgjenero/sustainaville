import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/voice/character_voice.dart';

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

ContentPack _shipped() => parseContent({
  for (final f in _files)
    '$f.json': File('assets/content/$f.json').readAsStringSync(),
});

void main() {
  final pack = _shipped();

  test('same character always gets the same voice', () {
    for (final seed in [1, 2, 3, 40, 512]) {
      final a = generateCareer(content: pack, seed: seed);
      final b = generateCareer(content: _shipped(), seed: seed);
      for (final (i, ch) in a.characters.indexed) {
        if (ch.id == a.playerId) continue;
        final voice = voiceFor(ch, pack);
        expect(voiceFor(ch, pack), voice, reason: ch.name);
        expect(voiceFor(b.characters[i], pack), voice, reason: ch.name);
        // A save round-trip keeps the voice too.
        expect(
          voiceFor(ch.copyWith(trust: ch.trust + 1), pack),
          voice,
          reason: 'trust does not move the voice',
        );
      }
    }
  });

  test("voices match the name's voice tag", () {
    final tagOf = {
      for (final a in pack.archetypes)
        for (final n in a.namePool) n.name: n.voice,
    };
    var checked = 0;
    for (var seed = 0; seed < 200; seed++) {
      final s = generateCareer(content: pack, seed: seed);
      for (final ch in s.characters) {
        if (ch.id == s.playerId) continue;
        expect(ch.voice, tagOf[ch.name], reason: ch.name);
        final speaker = voiceFor(ch, pack).speaker;
        final pool = ch.voice == 'f' ? pack.voices.f : pack.voices.m;
        expect(pool, contains(speaker), reason: '${ch.name} (${ch.voice})');
        checked++;
      }
    }
    expect(checked, greaterThan(1000));
  });

  test('an old-save character takes the voice tag of its name', () {
    for (final seed in [9, 10, 11]) {
      final s = generateCareer(content: pack, seed: seed);
      for (final ch in s.characters) {
        if (ch.id == s.playerId) continue;
        expect(
          voiceFor(ch.copyWith(voice: null), pack),
          voiceFor(ch, pack),
          reason: ch.name,
        );
      }
    }
  });

  test('a name no pool knows, with no tag, picks from every speaker', () {
    final s = generateCareer(content: pack, seed: 9);
    final old = s.characters[1].copyWith(voice: null, name: 'Zed Unknown');
    final voice = voiceFor(old, pack);
    expect([...pack.voices.f, ...pack.voices.m], contains(voice.speaker));
    expect(voiceFor(old, pack), voice);
    expect(voice.speed, 1.0);
  });

  test('the same slot gets different speakers across careers', () {
    final speakers = <String>{};
    for (var seed = 0; seed < 60; seed++) {
      final s = generateCareer(content: pack, seed: seed);
      final c1 = s.characters.firstWhere((c) => c.id == 'c1');
      speakers.add(voiceFor(c1, pack).speaker);
    }
    expect(speakers.length, greaterThan(5));
  });

  test('a character keeps its speaker through a save round-trip', () {
    final s = generateCareer(content: pack, seed: 21);
    final loaded = CareerState.fromJson(
      jsonDecode(jsonEncode(s.toJson())) as Map<String, dynamic>,
    );
    for (final (i, ch) in s.characters.indexed) {
      if (ch.id == s.playerId) continue;
      expect(voiceFor(loaded.characters[i], pack), voiceFor(ch, pack));
    }
  });

  test('characters spread across the speakers', () {
    final speakers = <String>{};
    for (var seed = 0; seed < 50; seed++) {
      final s = generateCareer(content: pack, seed: seed);
      for (final ch in s.characters) {
        if (ch.id != s.playerId) speakers.add(voiceFor(ch, pack).speaker);
      }
    }
    expect(speakers.length, greaterThan(10));
  });
}
