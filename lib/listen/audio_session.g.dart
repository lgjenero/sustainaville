// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_session.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The game's session, for the mic (overridden in tests).

@ProviderFor(audioSession)
final audioSessionProvider = AudioSessionProvider._();

/// The game's session, for the mic (overridden in tests).

final class AudioSessionProvider
    extends
        $FunctionalProvider<
          GameAudioSession,
          GameAudioSession,
          GameAudioSession
        >
    with $Provider<GameAudioSession> {
  /// The game's session, for the mic (overridden in tests).
  AudioSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audioSessionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audioSessionHash();

  @$internal
  @override
  $ProviderElement<GameAudioSession> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GameAudioSession create(Ref ref) {
    return audioSession(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GameAudioSession value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GameAudioSession>(value),
    );
  }
}

String _$audioSessionHash() => r'abab604fbe3de778b5649e425016885e600a785a';
