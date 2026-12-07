import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/rng.dart';
import 'package:sustainaville/sim/rules/lines.dart';
import 'package:sustainaville/sim/rules/money.dart';

void main() {
  test('formatMoney shows thousands as \$Nk', () {
    expect(formatMoney(15), '\$15k');
    expect(formatMoney(0), '\$0k');
  });

  test('shipped donor and money lines render the amount as \$15k', () {
    final pack = parseContent({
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
    });
    final bank = pack.lines;
    var checked = 0;
    for (final key in const [
      'money_accepted',
      'money_refused',
      'donation_taken',
    ]) {
      final pools = [
        bank.lines[key] ?? const <String>[],
        for (final o in bank.archetypeOverrides.values) o[key] ?? const [],
      ];
      for (final pool in pools) {
        for (final template in pool.where((t) => t.contains('{amount}'))) {
          final line = renderLine(
            bank.copyWith(
              lines: {
                key: [template],
              },
              archetypeOverrides: {},
            ),
            '',
            key,
            {'name': 'Ann', 'amount': formatMoney(15)},
            SimRng(1),
          );
          expect(line, contains('\$15k'), reason: template);
          expect(line, isNot(matches(RegExp(r'(?<!\$)\b15\b'))));
          checked++;
        }
      }
    }
    expect(checked, greaterThan(0));
  });
}
