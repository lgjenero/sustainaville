import 'package:freezed_annotation/freezed_annotation.dart';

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
  }) = _Profile;

  factory Profile.fromJson(Map<String, dynamic> json) =>
      _$ProfileFromJson(json);
}
