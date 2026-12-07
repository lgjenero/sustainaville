import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/rng.dart';

void main() {
  test('same seed gives same sequence', () {
    final a = SimRng(42);
    final b = SimRng(42);
    expect(
      [for (var i = 0; i < 100; i++) a.nextInt(1000)],
      [for (var i = 0; i < 100; i++) b.nextInt(1000)],
    );
  });

  test('state round-trips', () {
    final r = SimRng(7)..nextInt(10);
    final c = SimRng(r.state);
    expect(
      [for (var i = 0; i < 50; i++) r.nextInt(1000)],
      [for (var i = 0; i < 50; i++) c.nextInt(1000)],
    );
  });

  test('weighted never picks zero-weight items', () {
    final r = SimRng(1);
    for (var i = 0; i < 10000; i++) {
      expect(r.weighted([0, 1, 0, 3], (x) => x.toDouble()), isNot(0));
    }
  });

  test('nextDouble in [0,1) and sample returns distinct items', () {
    final r = SimRng(3);
    for (var i = 0; i < 1000; i++) {
      final d = r.nextDouble();
      expect(d, inInclusiveRange(0, 1));
      expect(d, lessThan(1));
    }
    final s = r.sample([1, 2, 3, 4, 5], 3);
    expect(s.toSet().length, 3);
  });
}
