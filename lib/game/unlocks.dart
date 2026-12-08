/// Which backgrounds a profile has opened, read from its best tier and the
/// ending titles it has reached.
library;

import '../sim/content/content.dart';
import 'profile.dart';

/// Whether [p] may start a career as [b]: always for the start background,
/// once the best tier reaches `unlock.tier`, or once any of `unlock.titles`
/// has ended a career. A tier unlock without a tier stays locked.
bool backgroundUnlocked(BackgroundDef b, Profile p) {
  final u = b.unlock;
  return switch (u.kind) {
    'start' => true,
    'tier' => switch (u.tier) {
      final tier? => p.bestTier >= tier,
      null => false,
    },
    'title' => u.titles.any((t) => (p.titlesReached[t] ?? 0) > 0),
    _ => false,
  };
}

/// The backgrounds of [c] that [after] has unlocked and [before] had not.
List<BackgroundDef> newlyUnlocked(
  Profile before,
  Profile after,
  ContentPack c,
) => [
  for (final b in c.backgrounds)
    if (!backgroundUnlocked(b, before) && backgroundUnlocked(b, after)) b,
];
