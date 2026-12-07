import 'package:freezed_annotation/freezed_annotation.dart';

part 'move.freezed.dart';
part 'move.g.dart';

/// A player move in a meeting (closed set; chips and free speech map onto it).
@Freezed(unionKey: 'type')
sealed class Move with _$Move {
  const factory Move.appeal() = MoveAppeal;
  const factory Move.rapport() = MoveRapport;
  const factory Move.probe() = MoveProbe;
  const factory Move.cutClause(String clauseId) = MoveCutClause;
  const factory Move.addClause(String clauseId) = MoveAddClause;
  const factory Move.offerRider(String clauseId) = MoveOfferRider;
  const factory Move.promiseFavour() = MovePromiseFavour;
  const factory Move.callInFavour(String iouId) = MoveCallInFavour;

  /// [size]: 'small' | 'large'.
  const factory Move.offerMoney(String size) = MoveOfferMoney;
  const factory Move.askSupport() = MoveAskSupport;
  const factory Move.leave() = MoveLeave;
  const factory Move.outOfLine() = MoveOutOfLine;

  /// Use their known secret against them.
  const factory Move.threaten() = MoveThreaten;

  /// Offer to keep their known secret quiet; they owe the player for it.
  const factory Move.offerToBury() = MoveOfferToBury;

  /// Journalist meetings: hand over [targetId]'s known secret.
  const factory Move.feedDirt(String targetId) = MoveFeedDirt;

  /// Journalist meetings: pay to kill the worst story on the player.
  const factory Move.payJournalist() = MovePayJournalist;

  factory Move.fromJson(Map<String, dynamic> json) => _$MoveFromJson(json);
}
