import '../model/world.dart';

/// World-fixed score, 0..100: mean progress of the sustainability stats
/// from [start] toward [target], each clamped to 0..1.
double worldFixed({
  required WorldStats start,
  required WorldStats now,
  required WorldStats target,
}) {
  var sum = 0.0;
  for (final s in sustainabilityStats) {
    final span = target[s] - start[s];
    final p = span == 0 ? 1.0 : ((now[s] - start[s]) / span).clamp(0.0, 1.0);
    sum += p;
  }
  return 100 * sum / sustainabilityStats.length;
}
