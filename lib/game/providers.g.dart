// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(contentPack)
final contentPackProvider = ContentPackProvider._();

final class ContentPackProvider
    extends
        $FunctionalProvider<
          AsyncValue<ContentPack>,
          ContentPack,
          FutureOr<ContentPack>
        >
    with $FutureModifier<ContentPack>, $FutureProvider<ContentPack> {
  ContentPackProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'contentPackProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$contentPackHash();

  @$internal
  @override
  $FutureProviderElement<ContentPack> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ContentPack> create(Ref ref) {
    return contentPack(ref);
  }
}

String _$contentPackHash() => r'5597087808218efb4ee2aa4c87a73b53a26c3767';

@ProviderFor(saveRepository)
final saveRepositoryProvider = SaveRepositoryProvider._();

final class SaveRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<SaveRepository>,
          SaveRepository,
          FutureOr<SaveRepository>
        >
    with $FutureModifier<SaveRepository>, $FutureProvider<SaveRepository> {
  SaveRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<SaveRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SaveRepository> create(Ref ref) {
    return saveRepository(ref);
  }
}

String _$saveRepositoryHash() => r'a96004650fb30a12d89331faded2985ab59d9075';

@ProviderFor(ProfileNotifier)
final profileProvider = ProfileNotifierProvider._();

final class ProfileNotifierProvider
    extends $AsyncNotifierProvider<ProfileNotifier, Profile> {
  ProfileNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileNotifierHash();

  @$internal
  @override
  ProfileNotifier create() => ProfileNotifier();
}

String _$profileNotifierHash() => r'601d110b11f083d662ae83a33b2bb94f628e576f';

abstract class _$ProfileNotifier extends $AsyncNotifier<Profile> {
  FutureOr<Profile> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Profile>, Profile>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Profile>, Profile>,
              AsyncValue<Profile>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(CareerNotifier)
final careerProvider = CareerNotifierProvider._();

final class CareerNotifierProvider
    extends $AsyncNotifierProvider<CareerNotifier, CareerState?> {
  CareerNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'careerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$careerNotifierHash();

  @$internal
  @override
  CareerNotifier create() => CareerNotifier();
}

String _$careerNotifierHash() => r'6244f5497c41f820782a8174e5d7681ac4da38c7';

abstract class _$CareerNotifier extends $AsyncNotifier<CareerState?> {
  FutureOr<CareerState?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<CareerState?>, CareerState?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CareerState?>, CareerState?>,
              AsyncValue<CareerState?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// AI-written lines of the current career, saved beside it in
/// `dialogue.json` and cleared with it.

@ProviderFor(DialogueNotifier)
final dialogueProvider = DialogueNotifierProvider._();

/// AI-written lines of the current career, saved beside it in
/// `dialogue.json` and cleared with it.
final class DialogueNotifierProvider
    extends $AsyncNotifierProvider<DialogueNotifier, DialogueStore> {
  /// AI-written lines of the current career, saved beside it in
  /// `dialogue.json` and cleared with it.
  DialogueNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dialogueProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dialogueNotifierHash();

  @$internal
  @override
  DialogueNotifier create() => DialogueNotifier();
}

String _$dialogueNotifierHash() => r'4374ebb6d1a35a6c48ed3ec6e8ba7e395ea8f81c';

/// AI-written lines of the current career, saved beside it in
/// `dialogue.json` and cleared with it.

abstract class _$DialogueNotifier extends $AsyncNotifier<DialogueStore> {
  FutureOr<DialogueStore> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<DialogueStore>, DialogueStore>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<DialogueStore>, DialogueStore>,
              AsyncValue<DialogueStore>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
