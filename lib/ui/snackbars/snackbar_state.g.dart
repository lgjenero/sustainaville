// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'snackbar_state.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GameSnackbarState)
final gameSnackbarStateProvider = GameSnackbarStateProvider._();

final class GameSnackbarStateProvider
    extends $NotifierProvider<GameSnackbarState, GameSnackbarData> {
  GameSnackbarStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gameSnackbarStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gameSnackbarStateHash();

  @$internal
  @override
  GameSnackbarState create() => GameSnackbarState();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GameSnackbarData value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GameSnackbarData>(value),
    );
  }
}

String _$gameSnackbarStateHash() => r'0cb189d61d348090ddffaf3a6b1d2b43612a2fd7';

abstract class _$GameSnackbarState extends $Notifier<GameSnackbarData> {
  GameSnackbarData build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<GameSnackbarData, GameSnackbarData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<GameSnackbarData, GameSnackbarData>,
              GameSnackbarData,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
