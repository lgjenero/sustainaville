import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/vote.dart';

import 'fixture.dart';
import 'lean_helpers.dart';

void main() {
  final pack = packWith(loadFixturePack());

  /// Neutral state where the first [yes] voters lean yes (shift +20).
  CareerState withYes(int yes) {
    final s = neutralState(pack);
    final ids = voterIds(s);
    return s.copyWith(
      currentBill: s.currentBill!.copyWith(
        leanShift: {for (var i = 0; i < yes; i++) ids[i]: 20},
      ),
    );
  }

  test('council is the four others plus the player', () {
    final s = withYes(0);
    expect(voterIds(s).length, 4);
    final r = tallyVote(s, pack, playerYes: true);
    expect(r.votes.keys.toSet(), {s.playerId, ...voterIds(s)});
  });

  test('zero lean votes no', () {
    final s = withYes(0);
    final r = tallyVote(s, pack, playerYes: false);
    expect(r.votes.values.every((v) => !v), isTrue);
    expect(r.passed, isFalse);
  });

  test('3 of 5 passes, 2 of 5 fails', () {
    // Player yes + 2 councillors = 3.
    expect(tallyVote(withYes(2), pack, playerYes: true).passed, isTrue);
    // Player yes + 1 councillor = 2.
    expect(tallyVote(withYes(1), pack, playerYes: true).passed, isFalse);
    // Player no + 3 councillors = 3.
    expect(tallyVote(withYes(3), pack, playerYes: false).passed, isTrue);
    // Player no + 2 councillors = 2.
    expect(tallyVote(withYes(2), pack, playerYes: false).passed, isFalse);
  });
}
