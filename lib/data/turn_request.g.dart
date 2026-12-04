// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'turn_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TurnChatRequest _$TurnChatRequestFromJson(Map<String, dynamic> json) =>
    _TurnChatRequest(
      representativeId: json['representativeId'] as String,
      message: json['message'] as String,
    );

Map<String, dynamic> _$TurnChatRequestToJson(_TurnChatRequest instance) =>
    <String, dynamic>{
      'representativeId': instance.representativeId,
      'message': instance.message,
    };

_TurnIncidentRequest _$TurnIncidentRequestFromJson(Map<String, dynamic> json) =>
    _TurnIncidentRequest(
      representativeId: json['representativeId'] as String,
      type: $enumDecode(_$IncidentTypeEnumMap, json['type']),
    );

Map<String, dynamic> _$TurnIncidentRequestToJson(
  _TurnIncidentRequest instance,
) => <String, dynamic>{
  'representativeId': instance.representativeId,
  'type': _$IncidentTypeEnumMap[instance.type]!,
};

const _$IncidentTypeEnumMap = {
  IncidentType.positive: 'positive',
  IncidentType.negative: 'negative',
};

_TurnRequest _$TurnRequestFromJson(Map<String, dynamic> json) => _TurnRequest(
  turnChatRequest: json['turnChatRequest'] == null
      ? null
      : TurnChatRequest.fromJson(
          json['turnChatRequest'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$TurnRequestToJson(_TurnRequest instance) =>
    <String, dynamic>{'turnChatRequest': instance.turnChatRequest?.toJson()};
