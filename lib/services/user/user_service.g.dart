// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(UserService)
final userServiceProvider = UserServiceProvider._();

final class UserServiceProvider
    extends $NotifierProvider<UserService, UserServiceData> {
  UserServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userServiceHash();

  @$internal
  @override
  UserService create() => UserService();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserServiceData value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserServiceData>(value),
    );
  }
}

String _$userServiceHash() => r'c007819f9fcd5cb4f5b73d7bce84af88590a2b6d';

abstract class _$UserService extends $Notifier<UserServiceData> {
  UserServiceData build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<UserServiceData, UserServiceData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<UserServiceData, UserServiceData>,
              UserServiceData,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
