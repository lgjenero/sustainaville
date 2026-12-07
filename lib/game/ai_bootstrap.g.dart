// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_bootstrap.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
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
/// [aiStatusProvider]; any failure, or a load or warm-up past its timeout,
/// leaves it [AiStatus.failed]. Never
/// throws. Started by the app after the menu shows; tests override it or
/// never read it, so they stay [AiStatus.off].

@ProviderFor(aiBootstrap)
final aiBootstrapProvider = AiBootstrapProvider._();

/// Installs, loads and warms up the model once a session, driving
/// [aiStatusProvider]; any failure, or a load or warm-up past its timeout,
/// leaves it [AiStatus.failed]. Never
/// throws. Started by the app after the menu shows; tests override it or
/// never read it, so they stay [AiStatus.off].

final class AiBootstrapProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  /// Installs, loads and warms up the model once a session, driving
  /// [aiStatusProvider]; any failure, or a load or warm-up past its timeout,
  /// leaves it [AiStatus.failed]. Never
  /// throws. Started by the app after the menu shows; tests override it or
  /// never read it, so they stay [AiStatus.off].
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

String _$aiBootstrapHash() => r'5595a3744483fe8b53abb9b23601f052124bf6ab';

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
