// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flavour_runner.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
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

String _$flavourRunnerHash() => r'731960e1048bafbdcecab9909f67d580a3f5857d';
