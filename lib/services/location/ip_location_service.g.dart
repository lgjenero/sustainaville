// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ip_location_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ipLocationService)
final ipLocationServiceProvider = IpLocationServiceProvider._();

final class IpLocationServiceProvider
    extends
        $FunctionalProvider<
          IpLocationService,
          IpLocationService,
          IpLocationService
        >
    with $Provider<IpLocationService> {
  IpLocationServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ipLocationServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ipLocationServiceHash();

  @$internal
  @override
  $ProviderElement<IpLocationService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  IpLocationService create(Ref ref) {
    return ipLocationService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IpLocationService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IpLocationService>(value),
    );
  }
}

String _$ipLocationServiceHash() => r'160c4a13d69744db9cdcd40268109b9eb98909e6';
