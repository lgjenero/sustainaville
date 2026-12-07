import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/listen/hotwords.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import '../sim/fixture.dart';

void main() {
  final pack = loadFixturePack();
  final s = reduce(
    generateCareer(content: pack, seed: 3),
    pack,
    const PlayerAction.startWeek(),
  );
  final bill = s.currentBill!;
  final template = pack.bills.firstWhere((b) => b.id == bill.templateId);
  final words = hotwordsFor(s, pack);

  String up(String t) => t
      .toUpperCase()
      .replaceAll(RegExp(r"[^A-Z' ]"), ' ')
      .replaceAll(RegExp(r' +'), ' ')
      .trim();

  test('hotwords include bill clause titles', () {
    expect(bill.clauseIds, isNotEmpty);
    for (final id in bill.clauseIds) {
      expect(words, contains(up(pack.clause(id).title)));
    }
    // The pool the player may add from, too.
    for (final id in template.clausePool) {
      expect(words, contains(up(pack.clause(id).title)));
    }
  });

  test("character names, whole and in parts, but not the player's", () {
    final player = s.characters.firstWhere((ch) => ch.id == s.playerId);
    expect(words, isNot(contains(up(player.name))));
    for (final ch in s.characters.where((ch) => ch.id != s.playerId)) {
      expect(words, contains(up(ch.name)));
      for (final part in ch.name.split(' ')) {
        if (up(part).isNotEmpty) expect(words, contains(up(part)));
      }
    }
  });

  test('the move words', () {
    expect(words, containsAll(['FAVOUR', 'ENDORSE', 'CAMPAIGN', 'RIDER']));
  });

  test(
    'only letters, apostrophes and single spaces, no repeats, no blanks',
    () {
      for (final w in words) {
        expect(w, matches(RegExp(r"^[A-Z']+( [A-Z']+)*$")), reason: w);
      }
      expect(words.toSet().length, words.length);
    },
  );

  test('accented letters become plain ones', () {
    final renamed = s.copyWith(
      characters: [
        for (final ch in s.characters)
          ch.id == s.playerId ? ch : ch.copyWith(name: 'Zoë Brontë-Señor'),
      ],
    );
    expect(
      hotwordsFor(renamed, pack),
      containsAll(['ZOE BRONTE SENOR', 'ZOE', 'BRONTE SENOR']),
    );
  });

  test('with no bill, names and move words only', () {
    final quiet = generateCareer(content: pack, seed: 3);
    expect(quiet.currentBill, isNull);
    expect(hotwordsFor(quiet, pack), contains('FAVOUR'));
  });
}
