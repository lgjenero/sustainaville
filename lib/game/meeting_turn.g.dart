// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meeting_turn.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The meeting turn runner of the session, on the shared model.

@ProviderFor(meetingTurn)
final meetingTurnProvider = MeetingTurnProvider._();

/// The meeting turn runner of the session, on the shared model.

final class MeetingTurnProvider
    extends
        $FunctionalProvider<
          AsyncValue<MeetingTurn>,
          MeetingTurn,
          FutureOr<MeetingTurn>
        >
    with $FutureModifier<MeetingTurn>, $FutureProvider<MeetingTurn> {
  /// The meeting turn runner of the session, on the shared model.
  MeetingTurnProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'meetingTurnProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$meetingTurnHash();

  @$internal
  @override
  $FutureProviderElement<MeetingTurn> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<MeetingTurn> create(Ref ref) {
    return meetingTurn(ref);
  }
}

String _$meetingTurnHash() => r'8dc9f1d6ba2b9a9d4ef5e6558571f5e00305cd2f';
