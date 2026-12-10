// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StartWeek _$StartWeekFromJson(Map<String, dynamic> json) =>
    StartWeek($type: json['type'] as String?);

Map<String, dynamic> _$StartWeekToJson(StartWeek instance) => <String, dynamic>{
  'type': instance.$type,
};

Meet _$MeetFromJson(Map<String, dynamic> json) =>
    Meet(json['characterId'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$MeetToJson(Meet instance) => <String, dynamic>{
  'characterId': instance.characterId,
  'type': instance.$type,
};

MakeMove _$MakeMoveFromJson(Map<String, dynamic> json) => MakeMove(
  Move.fromJson(json['move'] as Map<String, dynamic>),
  $type: json['type'] as String?,
);

Map<String, dynamic> _$MakeMoveToJson(MakeMove instance) => <String, dynamic>{
  'move': instance.move.toJson(),
  'type': instance.$type,
};

Fundraise _$FundraiseFromJson(Map<String, dynamic> json) =>
    Fundraise(json['donorId'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$FundraiseToJson(Fundraise instance) => <String, dynamic>{
  'donorId': instance.donorId,
  'type': instance.$type,
};

GoPublic _$GoPublicFromJson(Map<String, dynamic> json) =>
    GoPublic(json['campaignId'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$GoPublicToJson(GoPublic instance) => <String, dynamic>{
  'campaignId': instance.campaignId,
  'type': instance.$type,
};

Dig _$DigFromJson(Map<String, dynamic> json) => Dig(
  json['characterId'] as String,
  (json['spend'] as num).toInt(),
  $type: json['type'] as String?,
);

Map<String, dynamic> _$DigToJson(Dig instance) => <String, dynamic>{
  'characterId': instance.characterId,
  'spend': instance.spend,
  'type': instance.$type,
};

Leak _$LeakFromJson(Map<String, dynamic> json) =>
    Leak(json['characterId'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$LeakToJson(Leak instance) => <String, dynamic>{
  'characterId': instance.characterId,
  'type': instance.$type,
};

Draft _$DraftFromJson(Map<String, dynamic> json) => Draft(
  (json['clauseIds'] as List<dynamic>).map((e) => e as String).toList(),
  $type: json['type'] as String?,
);

Map<String, dynamic> _$DraftToJson(Draft instance) => <String, dynamic>{
  'clauseIds': instance.clauseIds,
  'type': instance.$type,
};

ChooseSite _$ChooseSiteFromJson(Map<String, dynamic> json) =>
    ChooseSite(json['placeId'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$ChooseSiteToJson(ChooseSite instance) =>
    <String, dynamic>{'placeId': instance.placeId, 'type': instance.$type};

ChooseFunder _$ChooseFunderFromJson(Map<String, dynamic> json) =>
    ChooseFunder(json['funderId'] as String?, $type: json['type'] as String?);

Map<String, dynamic> _$ChooseFunderToJson(ChooseFunder instance) =>
    <String, dynamic>{'funderId': instance.funderId, 'type': instance.$type};

DropClause _$DropClauseFromJson(Map<String, dynamic> json) =>
    DropClause(json['clauseId'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$DropClauseToJson(DropClause instance) =>
    <String, dynamic>{'clauseId': instance.clauseId, 'type': instance.$type};

ToVote _$ToVoteFromJson(Map<String, dynamic> json) =>
    ToVote($type: json['type'] as String?);

Map<String, dynamic> _$ToVoteToJson(ToVote instance) => <String, dynamic>{
  'type': instance.$type,
};

CastVote _$CastVoteFromJson(Map<String, dynamic> json) =>
    CastVote(json['yes'] as bool, $type: json['type'] as String?);

Map<String, dynamic> _$CastVoteToJson(CastVote instance) => <String, dynamic>{
  'yes': instance.yes,
  'type': instance.$type,
};

NextWeek _$NextWeekFromJson(Map<String, dynamic> json) =>
    NextWeek($type: json['type'] as String?);

Map<String, dynamic> _$NextWeekToJson(NextWeek instance) => <String, dynamic>{
  'type': instance.$type,
};

HoldElection _$HoldElectionFromJson(Map<String, dynamic> json) =>
    HoldElection($type: json['type'] as String?);

Map<String, dynamic> _$HoldElectionToJson(HoldElection instance) =>
    <String, dynamic>{'type': instance.$type};

Promote _$PromoteFromJson(Map<String, dynamic> json) =>
    Promote($type: json['type'] as String?);

Map<String, dynamic> _$PromoteToJson(Promote instance) => <String, dynamic>{
  'type': instance.$type,
};

DebateAnswer _$DebateAnswerFromJson(Map<String, dynamic> json) => DebateAnswer(
  $enumDecode(_$DebateMoveEnumMap, json['move']),
  $type: json['type'] as String?,
);

Map<String, dynamic> _$DebateAnswerToJson(DebateAnswer instance) =>
    <String, dynamic>{
      'move': _$DebateMoveEnumMap[instance.move]!,
      'type': instance.$type,
    };

const _$DebateMoveEnumMap = {
  DebateMove.attack: 'attack',
  DebateMove.defendRecord: 'defendRecord',
  DebateMove.promise: 'promise',
  DebateMove.evade: 'evade',
  DebateMove.appeal: 'appeal',
};
