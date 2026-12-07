/// Deterministic splitmix64 PRNG. Targets the Dart VM (64-bit wrapping ints).
class SimRng {
  SimRng(int state) : _state = state;

  int _state;

  /// Full serialisable state (a signed 64-bit int).
  int get state => _state;

  int _next64() {
    _state += 0x9E3779B97F4A7C15;
    var z = _state;
    z = (z ^ (z >>> 30)) * 0xBF58476D1CE4E5B9;
    z = (z ^ (z >>> 27)) * 0x94D049BB133111EB;
    return z ^ (z >>> 31);
  }

  /// Uniform int in [0, maxExclusive).
  int nextInt(int maxExclusive) {
    if (maxExclusive <= 0) {
      throw ArgumentError.value(maxExclusive, 'maxExclusive', 'must be > 0');
    }
    return (_next64() >>> 1) % maxExclusive;
  }

  /// Uniform double in [0, 1).
  double nextDouble() => (_next64() >>> 11) / 9007199254740992.0;

  bool chance(double p) => nextDouble() < p;

  T pick<T>(List<T> items) {
    if (items.isEmpty) throw ArgumentError('items must not be empty');
    return items[nextInt(items.length)];
  }

  /// Up to [n] distinct items, in random order.
  List<T> sample<T>(List<T> items, int n) {
    final pool = List<T>.of(items);
    final out = <T>[];
    while (out.length < n && pool.isNotEmpty) {
      out.add(pool.removeAt(nextInt(pool.length)));
    }
    return out;
  }

  /// Picks an item with probability proportional to its weight.
  /// Items with weight <= 0 are never picked.
  T weighted<T>(List<T> items, double Function(T) weight) {
    final weights = [for (final i in items) weight(i)];
    final total = weights.fold<double>(0, (a, w) => w > 0 ? a + w : a);
    if (total <= 0) throw ArgumentError('no positive weights');
    var roll = nextDouble() * total;
    T? last;
    for (var i = 0; i < items.length; i++) {
      if (weights[i] <= 0) continue;
      last = items[i];
      roll -= weights[i];
      if (roll < 0) return items[i];
    }
    return last as T;
  }
}
