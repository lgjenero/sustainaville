// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listen_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// How the recogniser is started (overridden in tests).

@ProviderFor(listenEngineFactory)
final listenEngineFactoryProvider = ListenEngineFactoryProvider._();

/// How the recogniser is started (overridden in tests).

final class ListenEngineFactoryProvider
    extends
        $FunctionalProvider<
          Future<ListenEngine> Function(),
          Future<ListenEngine> Function(),
          Future<ListenEngine> Function()
        >
    with $Provider<Future<ListenEngine> Function()> {
  /// How the recogniser is started (overridden in tests).
  ListenEngineFactoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'listenEngineFactoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$listenEngineFactoryHash();

  @$internal
  @override
  $ProviderElement<Future<ListenEngine> Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Future<ListenEngine> Function() create(Ref ref) {
    return listenEngineFactory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Future<ListenEngine> Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Future<ListenEngine> Function()>(
        value,
      ),
    );
  }
}

String _$listenEngineFactoryHash() =>
    r'2ce8f7b99a93f607e27df6cb922e28676bd718fb';

/// Where audio comes from (overridden in tests).

@ProviderFor(microphoneFactory)
final microphoneFactoryProvider = MicrophoneFactoryProvider._();

/// Where audio comes from (overridden in tests).

final class MicrophoneFactoryProvider
    extends
        $FunctionalProvider<
          Microphone Function(),
          Microphone Function(),
          Microphone Function()
        >
    with $Provider<Microphone Function()> {
  /// Where audio comes from (overridden in tests).
  MicrophoneFactoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'microphoneFactoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$microphoneFactoryHash();

  @$internal
  @override
  $ProviderElement<Microphone Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Microphone Function() create(Ref ref) {
    return microphoneFactory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Microphone Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Microphone Function()>(value),
    );
  }
}

String _$microphoneFactoryHash() => r'9da382e93d09d247cd1ff2d7aeb20921dd6eca85';

/// The longest single listen (shortened in tests).

@ProviderFor(listenLimit)
final listenLimitProvider = ListenLimitProvider._();

/// The longest single listen (shortened in tests).

final class ListenLimitProvider
    extends $FunctionalProvider<Duration, Duration, Duration>
    with $Provider<Duration> {
  /// The longest single listen (shortened in tests).
  ListenLimitProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'listenLimitProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$listenLimitHash();

  @$internal
  @override
  $ProviderElement<Duration> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Duration create(Ref ref) {
    return listenLimit(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Duration value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Duration>(value),
    );
  }
}

String _$listenLimitHash() => r'48478dd77664c10ecedf9a5e493ad2dc41990552';

/// The recogniser and the mic, for push-to-talk.
///
/// The recogniser loads only with the profile's mic on and the microphone
/// allowed: in the background ([prepare]) when it already is, else on the
/// first [listen]. Turning the mic off releases it (memory beside the model
/// and the voice). Going to the background drops any listen and closes the
/// mic.

@ProviderFor(Listen)
final listenProvider = ListenProvider._();

/// The recogniser and the mic, for push-to-talk.
///
/// The recogniser loads only with the profile's mic on and the microphone
/// allowed: in the background ([prepare]) when it already is, else on the
/// first [listen]. Turning the mic off releases it (memory beside the model
/// and the voice). Going to the background drops any listen and closes the
/// mic.
final class ListenProvider extends $NotifierProvider<Listen, ListenState> {
  /// The recogniser and the mic, for push-to-talk.
  ///
  /// The recogniser loads only with the profile's mic on and the microphone
  /// allowed: in the background ([prepare]) when it already is, else on the
  /// first [listen]. Turning the mic off releases it (memory beside the model
  /// and the voice). Going to the background drops any listen and closes the
  /// mic.
  ListenProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'listenProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$listenHash();

  @$internal
  @override
  Listen create() => Listen();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ListenState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ListenState>(value),
    );
  }
}

String _$listenHash() => r'3519f683610111df356c74906d122714a1380e4e';

/// The recogniser and the mic, for push-to-talk.
///
/// The recogniser loads only with the profile's mic on and the microphone
/// allowed: in the background ([prepare]) when it already is, else on the
/// first [listen]. Turning the mic off releases it (memory beside the model
/// and the voice). Going to the background drops any listen and closes the
/// mic.

abstract class _$Listen extends $Notifier<ListenState> {
  ListenState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ListenState, ListenState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ListenState, ListenState>,
              ListenState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
