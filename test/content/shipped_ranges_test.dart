import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/bots.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rng.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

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

void _expectInRange(CareerState s, String where) {
  final r = s.resources;
  expect(r.money, greaterThanOrEqualTo(0), reason: '$where money');
  expect(r.publicOpinion, inInclusiveRange(0, 100), reason: '$where opinion');
  expect(r.heat, inInclusiveRange(0, 100), reason: '$where heat');
  for (final ch in s.characters) {
    expect(
      ch.trust,
      inInclusiveRange(-100, 100),
      reason: '$where trust of ${ch.id}',
    );
  }
}

void main() {
  final c = _shipped();
  final bots = <String, Bot Function()>{
    'random': RandomBot.new,
    'dirty': DirtyBot.new,
  };
  for (final MapEntry(key: name, value: bot) in bots.entries) {
    test('300 $name careers on shipped content keep resources in range', () {
      for (var seed = 0; seed < 300; seed++) {
        var s = generateCareer(content: c, seed: seed);
        final b = bot();
        final rng = SimRng(seed ^ 0x2545F491);
        _expectInRange(s, '$name seed $seed start');
        var step = 0;
        while (s.phase != WeekPhase.ended) {
          s = reduce(s, c, b.choose(s, c, rng));
          step++;
          _expectInRange(s, '$name seed $seed step $step');
        }
      }
    });
  }
}
