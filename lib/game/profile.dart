import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../sim/content/content.dart';
import '../sim/model/career.dart';
import '../sim/rules/ending.dart';

part 'profile.freezed.dart';
part 'profile.g.dart';

/// Cross-career progress, persisted separately from the active career.
@freezed
abstract class Profile with _$Profile {
  const factory Profile({
    /// 2 since M4. JSON saved without it is version 1 (see [_savedVersion]),
    /// so an old profile never passes for a migrated one.
    @JsonKey(readValue: _savedVersion) @Default(2) int schemaVersion,
    @Default({}) Set<String> codexUnlocked,

    /// `Ending` names reached. Superseded by [titlesReached] and [bestTier];
    /// still written, so a pre-M4 build reading this profile keeps working.
    @Default({}) Set<String> endingsReached,
    @Default(0) int careersPlayed,

    /// How many careers ended with each `EndingTitle`, by name.
    @Default({}) Map<String, int> titlesReached,

    /// The highest tier any career reached, counted at promotion.
    @Default(1) int bestTier,

    /// Characters speak their lines aloud. Off, the voice is never loaded.
    @Default(true) bool voicesOn,

    /// The player may hold the mic to talk in meetings. Off, the recogniser
    /// is never loaded and the mic is never opened.
    @Default(true) bool micOn,

    /// The player refused the microphone: the mic stays hidden, across
    /// launches, until the mic is turned on again in settings.
    @Default(false) bool micDenied,

    /// Set while the model installs and loads, cleared when it is ready or
    /// fails cleanly. Found set at launch, the last load crashed the app:
    /// that session plays without the model (and clears it, so the next
    /// launch tries once more).
    @Default(false) bool modelLoadInProgress,

    /// Systems (`introSystems`) whose chief-of-staff intro card the player
    /// has seen: each card shows once, ever; a reminder line after that.
    @Default({}) Set<String> seenIntros,
  }) = _Profile;

  factory Profile.fromJson(Map<String, dynamic> json) =>
      _$ProfileFromJson(json);
}

/// The saved schema version, 1 when a pre-M4 save left it out.
Object? _savedVersion(Map<dynamic, dynamic> json, String key) => json[key] ?? 1;

/// [p] brought up to schema 2. Its legacy `endingsReached` give
/// [Profile.bestTier] (completed: 3, promoted: 2) and, for votedOut and
/// disgraced, a count of 1 in [Profile.titlesReached]. The career
/// [inProgress], if any, counts toward [Profile.bestTier] too: M3 counted
/// tiers only when a career ended, so its promotions were never recorded. A
/// schema-2 profile is returned unchanged.
Profile migrateProfile(Profile p, {CareerState? inProgress}) {
  if (p.schemaVersion >= 2) return p;
  final ends = p.endingsReached;
  final tier = ends.contains(Ending.completed.name)
      ? 3
      : ends.contains(Ending.promoted.name)
      ? 2
      : 1;
  return p.copyWith(
    schemaVersion: 2,
    bestTier: max(max(p.bestTier, tier), inProgress?.tier ?? 1),
    titlesReached: {
      ...p.titlesReached,
      for (final e in [Ending.votedOut, Ending.disgraced])
        if (ends.contains(e.name)) e.name: max(p.titlesReached[e.name] ?? 0, 1),
    },
  );
}

/// [p] once a career reached [next]'s tier.
Profile recordPromotion(Profile p, CareerState next) =>
    p.copyWith(bestTier: max(p.bestTier, next.tier));

/// [p] once the career [ended] is over: its title counted, its codex merged,
/// one more career played.
Profile recordEnding(Profile p, CareerState ended, ContentPack c) {
  final title = careerEndingTitle(ended, c);
  return p.copyWith(
    codexUnlocked: {...p.codexUnlocked, ...ended.codexUnlocked},
    endingsReached: {...p.endingsReached, ?ended.ending?.name},
    titlesReached: {
      ...p.titlesReached,
      if (title != null) title.name: (p.titlesReached[title.name] ?? 0) + 1,
    },
    careersPlayed: p.careersPlayed + 1,
    bestTier: max(p.bestTier, ended.tier),
  );
}

/// [p] with every bit of progress forgotten: titles, tiers, the Codex and
/// the intros seen. The device settings (voices, mic, the mic refusal and
/// the model-load guard) are kept.
Profile resetProgress(Profile p) => Profile(
  voicesOn: p.voicesOn,
  micOn: p.micOn,
  micDenied: p.micDenied,
  modelLoadInProgress: p.modelLoadInProgress,
);

/// The systems of [s]'s tier whose intro card [p] has not seen yet.
List<String> introsDue(CareerState s, Profile p) => [
  for (final x in introsUnlocked(s.tier))
    if (!p.seenIntros.contains(x)) x,
];
