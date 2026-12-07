// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'llm_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The on-device model, shared by the move classifier and character replies.

@ProviderFor(gemmaLlm)
final gemmaLlmProvider = GemmaLlmProvider._();

/// The on-device model, shared by the move classifier and character replies.

final class GemmaLlmProvider
    extends $FunctionalProvider<GemmaLlm, GemmaLlm, GemmaLlm>
    with $Provider<GemmaLlm> {
  /// The on-device model, shared by the move classifier and character replies.
  GemmaLlmProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gemmaLlmProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gemmaLlmHash();

  @$internal
  @override
  $ProviderElement<GemmaLlm> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GemmaLlm create(Ref ref) {
    return gemmaLlm(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GemmaLlm value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GemmaLlm>(value),
    );
  }
}

String _$gemmaLlmHash() => r'7ac4181d6b4ff0ea5a3e1a0f6b0b3a98d35bde81';
