import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/rules/move_labels.dart';

import 'fixture.dart';
import 'lean_helpers.dart';

void main() {
  final pack = loadFixturePack();
  final s = neutralState(pack);
  final t = pack.tunables;
  final clause = pack.clauses.first;
  final rider = pack.clauses.firstWhere((c) => c.isRider);

  test('move labels match chip text', () {
    String l(Move m) => moveLabel(m, s, pack);
    expect(l(const Move.appeal()), 'Make the case');
    expect(l(const Move.rapport()), 'Small talk');
    expect(l(const Move.probe()), 'What would it take?');
    expect(l(Move.cutClause(clause.id)), 'Drop: ${clause.title}');
    expect(l(Move.addClause(clause.id)), 'Add: ${clause.title}');
    expect(l(Move.offerRider(rider.id)), 'Attach ${rider.title} for them');
    expect(l(const Move.promiseFavour()), "I'll owe you one");
    expect(l(const Move.callInFavour('iou0')), 'You owe me');
    expect(
      l(const Move.offerMoney('small')),
      'Campaign help (\$${t.moneySmall}k)',
    );
    expect(
      l(const Move.offerMoney('large')),
      'Campaign help (\$${t.moneyLarge}k)',
    );
    expect(l(const Move.askSupport()), 'Will you endorse me?');
    expect(l(const Move.leave()), 'Leave');
    expect(l(const Move.outOfLine()), 'Say something out of line');
    expect(l(const Move.threaten()), 'Use what I know about them');
    expect(l(const Move.offerToBury()), 'I can keep this quiet');
    final target = s.characters.firstWhere((x) => x.id == s.rivalId);
    expect(
      l(Move.feedDirt(target.id)),
      "I've got a story for you: ${target.name}",
    );
    expect(
      l(const Move.payJournalist()),
      'Make the story go away (\$${t.payJournalistCost}k)',
    );
  });

  test('several favours owed by one character get distinct labels', () {
    final debtor = s.characters.first.id;
    final other = s.characters.last.id;
    Iou owed(String id, String by) =>
        Iou(id: id, creditorId: 'player', debtorId: by);
    final st = s.copyWith(
      ious: [owed('iou0', debtor), owed('iou1', other), owed('iou2', debtor)],
    );
    String l(String id) => moveLabel(Move.callInFavour(id), st, pack);
    expect(l('iou0'), isNot(l('iou2')));
    expect(l('iou0'), startsWith('You owe me'));
    expect(l('iou2'), startsWith('You owe me'));
    expect(l('iou1'), 'You owe me', reason: 'the only one they owe');

    // Once one is called in, the other is the only one left.
    final called = st.copyWith(
      ious: [
        for (final i in st.ious)
          i.id == 'iou0' ? i.copyWith(calledIn: true) : i,
      ],
    );
    expect(
      moveLabel(const Move.callInFavour('iou2'), called, pack),
      'You owe me',
    );
  });
}
