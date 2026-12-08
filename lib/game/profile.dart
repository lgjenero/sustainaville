import 'package:freezed_annotation/freezed_annotation.dart';

import '../sim/content/content.dart';
import '../sim/model/career.dart';

part 'profile.freezed.dart';
part 'profile.g.dart';

/// Cross-career progress, persisted separately from the active career.
@freezed
abstract class Profile with _$Profile {
  const factory Profile({
    @Default(1) int schemaVersion,
    @Default({}) Set<String> codexUnlocked,
    @Default({}) Set<String> endingsReached,
    @Default(0) int careersPlayed,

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

/// The systems of [s]'s tier whose intro card [p] has not seen yet.
List<String> introsDue(CareerState s, Profile p) => [
  for (final x in introsUnlocked(s.tier))
    if (!p.seenIntros.contains(x)) x,
];
