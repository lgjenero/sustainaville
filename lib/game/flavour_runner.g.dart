// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flavour_runner.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The model flavour runs on: the shared one (replaced in tests).

@ProviderFor(flavourLlm)
final flavourLlmProvider = FlavourLlmProvider._();

/// The model flavour runs on: the shared one (replaced in tests).

final class FlavourLlmProvider
    extends $FunctionalProvider<LlmClient, LlmClient, LlmClient>
    with $Provider<LlmClient> {
  /// The model flavour runs on: the shared one (replaced in tests).
  FlavourLlmProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'flavourLlmProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$flavourLlmHash();

  @$internal
  @override
  $ProviderElement<LlmClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LlmClient create(Ref ref) {
    return flavourLlm(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LlmClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LlmClient>(value),
    );
  }
}

String _$flavourLlmHash() => r'9a11f26f39413cb9a73a1c03fb2195f95e2d0b28';

/// The session's flavour runner, kept in step with the career and the
/// model. Started by the app beside the model's bootstrap.

@ProviderFor(flavourRunner)
final flavourRunnerProvider = FlavourRunnerProvider._();

/// The session's flavour runner, kept in step with the career and the
/// model. Started by the app beside the model's bootstrap.

final class FlavourRunnerProvider
    extends
        $FunctionalProvider<
          AsyncValue<FlavourRunner>,
          FlavourRunner,
          FutureOr<FlavourRunner>
        >
    with $FutureModifier<FlavourRunner>, $FutureProvider<FlavourRunner> {
  /// The session's flavour runner, kept in step with the career and the
  /// model. Started by the app beside the model's bootstrap.
  FlavourRunnerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'flavourRunnerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$flavourRunnerHash();

  @$internal
  @override
  $FutureProviderElement<FlavourRunner> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<FlavourRunner> create(Ref ref) {
    return flavourRunner(ref);
  }
}

String _$flavourRunnerHash() => r'dfeba84c66b25bc5bf17b30d43ef7010c8e8aaeb';
