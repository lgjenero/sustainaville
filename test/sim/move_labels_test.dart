import 'package:flutter_test/flutter_test.dart';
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
  });
}
