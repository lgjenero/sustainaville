import 'dart:math' show max;

import '../content/content.dart';
import '../model/career.dart';

/// Stands in when a pack has no activist (hand-built test packs): no
/// effects at all.
const _neutral = BackgroundDef(
  id: defaultBackgroundId,
  title: 'Activist',
  blurb: '',
  perk: '',
  flaw: '',
  unlock: BackgroundUnlock(kind: 'start'),
);

/// The background [id], or the activist when [c] has no such background.
BackgroundDef backgroundOr(ContentPack c, String id) =>
    c.backgrounds.where((b) => b.id == id).firstOrNull ??
    c.backgrounds.where((b) => b.id == defaultBackgroundId).firstOrNull ??
    _neutral;

/// The effects of [s]'s background. Rules read background effects only
/// through this.
BackgroundEffects effectsOf(CareerState s, ContentPack c) =>
    backgroundOr(c, s.backgroundId).effects;

/// [ch] with [e]'s trust for their place in the career added, as they first
/// enter it: donors, the journalist, the rival, and the other councillors.
/// Anyone else is unchanged.
SimCharacter withEntryTrust(
  SimCharacter ch,
  BackgroundEffects e, {
  required String rivalId,
  required String journalistId,
}) {
  final by = ch.id == rivalId
      ? e.rivalTrust
      : ch.id == journalistId
      ? e.journalistTrust
      : ch.role == 'donor'
      ? e.donorTrust
      : ch.role == 'councillor'
      ? e.councillorTrust
      : 0;
  return by == 0 ? ch : ch.copyWith(trust: (ch.trust + by).clamp(-100, 100));
}

/// A freshly generated career [s] with [b]'s start effects: money, opinion
/// and everyone's entry trust. Pure; draws nothing.
CareerState applyBackground(CareerState s, BackgroundDef b) {
  final e = b.effects;
  return s.copyWith(
    backgroundId: b.id,
    resources: s.resources.copyWith(
      money: max(0, s.resources.money + e.startMoney),
      publicOpinion: (s.resources.publicOpinion + e.startOpinion).clamp(0, 100),
    ),
    characters: [
      for (final ch in s.characters)
        withEntryTrust(ch, e, rivalId: s.rivalId, journalistId: s.journalistId),
    ],
  );
}
