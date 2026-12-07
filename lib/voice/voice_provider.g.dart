// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// How the voice engine is started (overridden in tests).

@ProviderFor(voiceEngineFactory)
final voiceEngineFactoryProvider = VoiceEngineFactoryProvider._();

/// How the voice engine is started (overridden in tests).

final class VoiceEngineFactoryProvider
    extends
        $FunctionalProvider<
          Future<VoiceEngine> Function(),
          Future<VoiceEngine> Function(),
          Future<VoiceEngine> Function()
        >
    with $Provider<Future<VoiceEngine> Function()> {
  /// How the voice engine is started (overridden in tests).
  VoiceEngineFactoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'voiceEngineFactoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$voiceEngineFactoryHash();

  @$internal
  @override
  $ProviderElement<Future<VoiceEngine> Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Future<VoiceEngine> Function() create(Ref ref) {
    return voiceEngineFactory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Future<VoiceEngine> Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Future<VoiceEngine> Function()>(
        value,
      ),
    );
  }
}

String _$voiceEngineFactoryHash() =>
    r'0f7e31aee8a8d900f82a90fca505f2771e19d318';

/// Where speech is played (overridden in tests).

@ProviderFor(audioSinkFactory)
final audioSinkFactoryProvider = AudioSinkFactoryProvider._();

/// Where speech is played (overridden in tests).

final class AudioSinkFactoryProvider
    extends
        $FunctionalProvider<
          AudioSink Function(),
          AudioSink Function(),
          AudioSink Function()
        >
    with $Provider<AudioSink Function()> {
  /// Where speech is played (overridden in tests).
  AudioSinkFactoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audioSinkFactoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audioSinkFactoryHash();

  @$internal
  @override
  $ProviderElement<AudioSink Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AudioSink Function() create(Ref ref) {
    return audioSinkFactory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AudioSink Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AudioSink Function()>(value),
    );
  }
}

String _$audioSinkFactoryHash() => r'68f701166c045b58d39001b9da683ab9d71187a5';

/// State: whether the voice is ready to speak.
///
/// The engine is loaded only while the profile has voices on: turning them
/// off releases it (memory beside Gemma), turning them back on loads it
/// again once the game has asked for voices. Speech stops when the app is
/// hidden.

@ProviderFor(Voice)
final voiceProvider = VoiceProvider._();

/// State: whether the voice is ready to speak.
///
/// The engine is loaded only while the profile has voices on: turning them
/// off releases it (memory beside Gemma), turning them back on loads it
/// again once the game has asked for voices. Speech stops when the app is
/// hidden.
final class VoiceProvider extends $NotifierProvider<Voice, bool> {
  /// State: whether the voice is ready to speak.
  ///
  /// The engine is loaded only while the profile has voices on: turning them
  /// off releases it (memory beside Gemma), turning them back on loads it
  /// again once the game has asked for voices. Speech stops when the app is
  /// hidden.
  VoiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'voiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$voiceHash();

  @$internal
  @override
  Voice create() => Voice();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$voiceHash() => r'00def70dc5bfd97bd6f8b3649b448420e0d695b9';

/// State: whether the voice is ready to speak.
///
/// The engine is loaded only while the profile has voices on: turning them
/// off releases it (memory beside Gemma), turning them back on loads it
/// again once the game has asked for voices. Speech stops when the app is
/// hidden.

abstract class _$Voice extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
