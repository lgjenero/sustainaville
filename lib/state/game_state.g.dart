// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_state.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GameState)
final gameStateProvider = GameStateProvider._();

final class GameStateProvider
    extends $NotifierProvider<GameState, GameSatateData> {
  GameStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gameStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gameStateHash();

  @$internal
  @override
  GameState create() => GameState();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GameSatateData value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GameSatateData>(value),
    );
  }
}

String _$gameStateHash() => r'038de0a4b35197047427e39a4df7801a149d1503';

abstract class _$GameState extends $Notifier<GameSatateData> {
  GameSatateData build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<GameSatateData, GameSatateData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<GameSatateData, GameSatateData>,
              GameSatateData,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
