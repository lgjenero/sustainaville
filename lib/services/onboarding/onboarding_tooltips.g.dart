// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_tooltips.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(OnboardingTooltips)
final onboardingTooltipsProvider = OnboardingTooltipsProvider._();

final class OnboardingTooltipsProvider
    extends $NotifierProvider<OnboardingTooltips, OnboardingTooltipsData> {
  OnboardingTooltipsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'onboardingTooltipsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$onboardingTooltipsHash();

  @$internal
  @override
  OnboardingTooltips create() => OnboardingTooltips();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OnboardingTooltipsData value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OnboardingTooltipsData>(value),
    );
  }
}

String _$onboardingTooltipsHash() =>
    r'fc4cec1bab61d7c8f37085d1be027107718e10b3';

abstract class _$OnboardingTooltips extends $Notifier<OnboardingTooltipsData> {
  OnboardingTooltipsData build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<OnboardingTooltipsData, OnboardingTooltipsData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<OnboardingTooltipsData, OnboardingTooltipsData>,
              OnboardingTooltipsData,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
