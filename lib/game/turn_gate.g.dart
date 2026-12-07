// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'turn_gate.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The session's meeting turns, shared by the turn runner and flavour.

@ProviderFor(turnGate)
final turnGateProvider = TurnGateProvider._();

/// The session's meeting turns, shared by the turn runner and flavour.

final class TurnGateProvider
    extends $FunctionalProvider<TurnGate, TurnGate, TurnGate>
    with $Provider<TurnGate> {
  /// The session's meeting turns, shared by the turn runner and flavour.
  TurnGateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'turnGateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$turnGateHash();

  @$internal
  @override
  $ProviderElement<TurnGate> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TurnGate create(Ref ref) {
    return turnGate(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TurnGate value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TurnGate>(value),
    );
  }
}

String _$turnGateHash() => r'596e6879ba253cc8e871ad5efd530bd810d9f894';
