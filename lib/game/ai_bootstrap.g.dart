// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_bootstrap.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Why talking is unavailable this session, when there is more to say than
/// that it failed; null otherwise.

@ProviderFor(AiFailureReason)
final aiFailureReasonProvider = AiFailureReasonProvider._();

/// Why talking is unavailable this session, when there is more to say than
/// that it failed; null otherwise.
final class AiFailureReasonProvider
    extends $NotifierProvider<AiFailureReason, String?> {
  /// Why talking is unavailable this session, when there is more to say than
  /// that it failed; null otherwise.
  AiFailureReasonProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'aiFailureReasonProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$aiFailureReasonHash();

  @$internal
  @override
  AiFailureReason create() => AiFailureReason();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$aiFailureReasonHash() => r'a5e3df95fcb968ef15247f4586e00c43903a42a9';

/// Why talking is unavailable this session, when there is more to say than
/// that it failed; null otherwise.

abstract class _$AiFailureReason extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The player chose "Play without talking" this session: the preparing
/// screen is not shown again (Continue goes straight in); talking still
/// appears once the model is ready.

@ProviderFor(PlayWithoutTalking)
final playWithoutTalkingProvider = PlayWithoutTalkingProvider._();

/// The player chose "Play without talking" this session: the preparing
/// screen is not shown again (Continue goes straight in); talking still
/// appears once the model is ready.
final class PlayWithoutTalkingProvider
    extends $NotifierProvider<PlayWithoutTalking, bool> {
  /// The player chose "Play without talking" this session: the preparing
  /// screen is not shown again (Continue goes straight in); talking still
  /// appears once the model is ready.
  PlayWithoutTalkingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playWithoutTalkingProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$playWithoutTalkingHash();

  @$internal
  @override
  PlayWithoutTalking create() => PlayWithoutTalking();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$playWithoutTalkingHash() =>
    r'527bd75d8bdfbbe9c9174ec2b161ca7103ca7fcd';

/// The player chose "Play without talking" this session: the preparing
/// screen is not shown again (Continue goes straight in); talking still
/// appears once the model is ready.

abstract class _$PlayWithoutTalking extends $Notifier<bool> {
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

/// How far the model's install has got, 0.0–1.0.

@ProviderFor(AiInstallProgress)
final aiInstallProgressProvider = AiInstallProgressProvider._();

/// How far the model's install has got, 0.0–1.0.
final class AiInstallProgressProvider
    extends $NotifierProvider<AiInstallProgress, double> {
  /// How far the model's install has got, 0.0–1.0.
  AiInstallProgressProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'aiInstallProgressProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$aiInstallProgressHash();

  @$internal
  @override
  AiInstallProgress create() => AiInstallProgress();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(double value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<double>(value),
    );
  }
}

String _$aiInstallProgressHash() => r'eac2901b74dca6d7a6db0f76a2fc7c1986a73368';

/// How far the model's install has got, 0.0–1.0.

abstract class _$AiInstallProgress extends $Notifier<double> {
  double build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<double, double>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<double, double>,
              double,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Installs, loads and warms up the model once a session, driving
/// [aiStatusProvider]; any failure, or an install, load or warm-up past its
/// timeout, leaves it [AiStatus.failed] and the model closed (as does
/// giving it up later in the session), so a load that finishes late does
/// not stay in memory. Never throws. Started by the app after the menu
/// shows; tests override it or never read it, so they stay [AiStatus.off].
///
/// Crash-loop guard: [Profile.modelLoadInProgress] is saved before install
/// and cleared on ready or on a caught failure. Found set at launch, the
/// last load took the app down (out of memory, a native crash): this
/// session skips the model and clears the flag, so the next launch tries
/// once more.

@ProviderFor(aiBootstrap)
final aiBootstrapProvider = AiBootstrapProvider._();

/// Installs, loads and warms up the model once a session, driving
/// [aiStatusProvider]; any failure, or an install, load or warm-up past its
/// timeout, leaves it [AiStatus.failed] and the model closed (as does
/// giving it up later in the session), so a load that finishes late does
/// not stay in memory. Never throws. Started by the app after the menu
/// shows; tests override it or never read it, so they stay [AiStatus.off].
///
/// Crash-loop guard: [Profile.modelLoadInProgress] is saved before install
/// and cleared on ready or on a caught failure. Found set at launch, the
/// last load took the app down (out of memory, a native crash): this
/// session skips the model and clears the flag, so the next launch tries
/// once more.

final class AiBootstrapProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  /// Installs, loads and warms up the model once a session, driving
  /// [aiStatusProvider]; any failure, or an install, load or warm-up past its
  /// timeout, leaves it [AiStatus.failed] and the model closed (as does
  /// giving it up later in the session), so a load that finishes late does
  /// not stay in memory. Never throws. Started by the app after the menu
  /// shows; tests override it or never read it, so they stay [AiStatus.off].
  ///
  /// Crash-loop guard: [Profile.modelLoadInProgress] is saved before install
  /// and cleared on ready or on a caught failure. Found set at launch, the
  /// last load took the app down (out of memory, a native crash): this
  /// session skips the model and clears the flag, so the next launch tries
  /// once more.
  AiBootstrapProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'aiBootstrapProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$aiBootstrapHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return aiBootstrap(ref);
  }
}

String _$aiBootstrapHash() => r'27ab98f70351683256610b1cd0bb552d17c4b76e';

/// Whether the player has been told this session that talking is
/// unavailable (told once).

@ProviderFor(AiFailureNoticed)
final aiFailureNoticedProvider = AiFailureNoticedProvider._();

/// Whether the player has been told this session that talking is
/// unavailable (told once).
final class AiFailureNoticedProvider
    extends $NotifierProvider<AiFailureNoticed, bool> {
  /// Whether the player has been told this session that talking is
  /// unavailable (told once).
  AiFailureNoticedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'aiFailureNoticedProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$aiFailureNoticedHash();

  @$internal
  @override
  AiFailureNoticed create() => AiFailureNoticed();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$aiFailureNoticedHash() => r'e7ff61f93312f32185f5692b3bb4648fed0726e1';

/// Whether the player has been told this session that talking is
/// unavailable (told once).

abstract class _$AiFailureNoticed extends $Notifier<bool> {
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
