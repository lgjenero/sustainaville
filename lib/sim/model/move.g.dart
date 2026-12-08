// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'move.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MoveAppeal _$MoveAppealFromJson(Map<String, dynamic> json) =>
    MoveAppeal($type: json['type'] as String?);

Map<String, dynamic> _$MoveAppealToJson(MoveAppeal instance) =>
    <String, dynamic>{'type': instance.$type};

MoveRapport _$MoveRapportFromJson(Map<String, dynamic> json) =>
    MoveRapport($type: json['type'] as String?);

Map<String, dynamic> _$MoveRapportToJson(MoveRapport instance) =>
    <String, dynamic>{'type': instance.$type};

MoveProbe _$MoveProbeFromJson(Map<String, dynamic> json) =>
    MoveProbe($type: json['type'] as String?);

Map<String, dynamic> _$MoveProbeToJson(MoveProbe instance) => <String, dynamic>{
  'type': instance.$type,
};

MoveCutClause _$MoveCutClauseFromJson(Map<String, dynamic> json) =>
    MoveCutClause(json['clauseId'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$MoveCutClauseToJson(MoveCutClause instance) =>
    <String, dynamic>{'clauseId': instance.clauseId, 'type': instance.$type};

MoveAddClause _$MoveAddClauseFromJson(Map<String, dynamic> json) =>
    MoveAddClause(json['clauseId'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$MoveAddClauseToJson(MoveAddClause instance) =>
    <String, dynamic>{'clauseId': instance.clauseId, 'type': instance.$type};

MoveOfferRider _$MoveOfferRiderFromJson(Map<String, dynamic> json) =>
    MoveOfferRider(json['clauseId'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$MoveOfferRiderToJson(MoveOfferRider instance) =>
    <String, dynamic>{'clauseId': instance.clauseId, 'type': instance.$type};

MovePromiseFavour _$MovePromiseFavourFromJson(Map<String, dynamic> json) =>
    MovePromiseFavour($type: json['type'] as String?);

Map<String, dynamic> _$MovePromiseFavourToJson(MovePromiseFavour instance) =>
    <String, dynamic>{'type': instance.$type};

MoveCallInFavour _$MoveCallInFavourFromJson(Map<String, dynamic> json) =>
    MoveCallInFavour(json['iouId'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$MoveCallInFavourToJson(MoveCallInFavour instance) =>
    <String, dynamic>{'iouId': instance.iouId, 'type': instance.$type};

MoveOfferMoney _$MoveOfferMoneyFromJson(Map<String, dynamic> json) =>
    MoveOfferMoney(json['size'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$MoveOfferMoneyToJson(MoveOfferMoney instance) =>
    <String, dynamic>{'size': instance.size, 'type': instance.$type};

MoveAskSupport _$MoveAskSupportFromJson(Map<String, dynamic> json) =>
    MoveAskSupport($type: json['type'] as String?);

Map<String, dynamic> _$MoveAskSupportToJson(MoveAskSupport instance) =>
    <String, dynamic>{'type': instance.$type};

MoveLeave _$MoveLeaveFromJson(Map<String, dynamic> json) =>
    MoveLeave($type: json['type'] as String?);

Map<String, dynamic> _$MoveLeaveToJson(MoveLeave instance) => <String, dynamic>{
  'type': instance.$type,
};

MoveOutOfLine _$MoveOutOfLineFromJson(Map<String, dynamic> json) =>
    MoveOutOfLine($type: json['type'] as String?);

Map<String, dynamic> _$MoveOutOfLineToJson(MoveOutOfLine instance) =>
    <String, dynamic>{'type': instance.$type};

MoveThreaten _$MoveThreatenFromJson(Map<String, dynamic> json) =>
    MoveThreaten($type: json['type'] as String?);

Map<String, dynamic> _$MoveThreatenToJson(MoveThreaten instance) =>
    <String, dynamic>{'type': instance.$type};

MoveOfferToBury _$MoveOfferToBuryFromJson(Map<String, dynamic> json) =>
    MoveOfferToBury($type: json['type'] as String?);

Map<String, dynamic> _$MoveOfferToBuryToJson(MoveOfferToBury instance) =>
    <String, dynamic>{'type': instance.$type};

MoveFeedDirt _$MoveFeedDirtFromJson(Map<String, dynamic> json) =>
    MoveFeedDirt(json['targetId'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$MoveFeedDirtToJson(MoveFeedDirt instance) =>
    <String, dynamic>{'targetId': instance.targetId, 'type': instance.$type};

MovePayJournalist _$MovePayJournalistFromJson(Map<String, dynamic> json) =>
    MovePayJournalist($type: json['type'] as String?);

Map<String, dynamic> _$MovePayJournalistToJson(MovePayJournalist instance) =>
    <String, dynamic>{'type': instance.$type};
