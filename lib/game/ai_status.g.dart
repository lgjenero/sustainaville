// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_status.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The model's status. Starts [AiStatus.off] (chips and hand-written lines);
/// the app drives it through install and loading.

@ProviderFor(AiStatusNotifier)
final aiStatusProvider = AiStatusNotifierProvider._();

/// The model's status. Starts [AiStatus.off] (chips and hand-written lines);
/// the app drives it through install and loading.
final class AiStatusNotifierProvider
    extends $NotifierProvider<AiStatusNotifier, AiStatus> {
  /// The model's status. Starts [AiStatus.off] (chips and hand-written lines);
  /// the app drives it through install and loading.
  AiStatusNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'aiStatusProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$aiStatusNotifierHash();

  @$internal
  @override
  AiStatusNotifier create() => AiStatusNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AiStatus value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AiStatus>(value),
    );
  }
}

String _$aiStatusNotifierHash() => r'aed220223d46e55894602eaf3b32e9cfd965f168';

/// The model's status. Starts [AiStatus.off] (chips and hand-written lines);
/// the app drives it through install and loading.

abstract class _$AiStatusNotifier extends $Notifier<AiStatus> {
  AiStatus build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AiStatus, AiStatus>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AiStatus, AiStatus>,
              AiStatus,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
