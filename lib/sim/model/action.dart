import 'package:freezed_annotation/freezed_annotation.dart';

import 'career.dart';
import 'move.dart';

part 'action.freezed.dart';
part 'action.g.dart';

/// Everything the player can do to a career; fed to `reduce`.
@Freezed(unionKey: 'type')
sealed class PlayerAction with _$PlayerAction {
  /// briefing -> actions: draws the event and builds the week's bill.
  const factory PlayerAction.startWeek() = StartWeek;

  /// Opens a meeting with a council member. Costs 1 action.
  const factory PlayerAction.meet(String characterId) = Meet;

  /// A move in the open meeting.
  const factory PlayerAction.move(Move move) = MakeMove;

  /// Takes a donor's money. Costs 1 action.
  const factory PlayerAction.fundraise(String donorId) = Fundraise;

  /// Runs a campaign. Costs 1 action.
  const factory PlayerAction.goPublic(String campaignId) = GoPublic;

  /// Looks for dirt on a character. Costs 1 action and [spend] money
  /// (0, 5 or 10); tier 2 and up.
  const factory PlayerAction.dig(String characterId, int spend) = Dig;

  /// Publishes a character's known secret. Costs 1 action; tier 2 and up.
  const factory PlayerAction.leak(String characterId) = Leak;

  /// Rewrites the player's own bill to exactly [clauseIds] (non-rider pool
  /// clauses); riders stay. Costs `draftActionCost` actions; tier 2 and up.
  /// The empty list is the legal-actions sentinel for "draft is available"
  /// and is never accepted by `reduce`.
  const factory PlayerAction.draft(List<String> clauseIds) = Draft;

  /// Picks the place the bill's sited clause goes to. Free, and changeable
  /// until the vote.
  const factory PlayerAction.chooseSite(String placeId) = ChooseSite;

  /// Picks who pays for the player's own bill: a tax's id, `deal:` and a
  /// donor's id, or null for nobody. Free, and changeable until the vote.
  const factory PlayerAction.chooseFunder(String? funderId) = ChooseFunder;

  /// Drops a clause from the player's own bill, down to one. Free.
  const factory PlayerAction.dropClause(String clauseId) = DropClause;

  /// actions -> vote, allowed with actions left, once the bill is paid for.
  const factory PlayerAction.toVote() = ToVote;

  /// vote -> recap.
  const factory PlayerAction.castVote(bool yes) = CastVote;

  /// recap -> next briefing, or election after the last week.
  const factory PlayerAction.nextWeek() = NextWeek;

  /// election -> promotion (a win at tier 1 or 2) or ended.
  const factory PlayerAction.holdElection() = HoldElection;

  /// promotion -> briefing of the next tier.
  const factory PlayerAction.promote() = Promote;

  /// Answers the current debate question; after the last one, the election.
  const factory PlayerAction.debate(DebateMove move) = DebateAnswer;

  factory PlayerAction.fromJson(Map<String, dynamic> json) =>
      _$PlayerActionFromJson(json);
}
