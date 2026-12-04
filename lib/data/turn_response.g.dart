// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'turn_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TurnRepresentativeResponse _$TurnRepresentativeResponseFromJson(
  Map<String, dynamic> json,
) => _TurnRepresentativeResponse(
  representativeId: json['representativeId'] as String,
  support: json['support'] as num?,
  response: json['response'] as String,
);

Map<String, dynamic> _$TurnRepresentativeResponseToJson(
  _TurnRepresentativeResponse instance,
) => <String, dynamic>{
  'representativeId': instance.representativeId,
  'support': instance.support,
  'response': instance.response,
};

_TurnBillResponse _$TurnBillResponseFromJson(Map<String, dynamic> json) =>
    _TurnBillResponse(
      billId: json['billId'] as String,
      constituency: json['constituency'] as num?,
      publicOpinion: json['publicOpinion'] as num?,
      sustainabiliyScore: json['sustainabiliyScore'] as num?,
      greenScore: json['greenScore'] as num?,
      votedFor: json['votedFor'] == null
          ? const []
          : const StringListConverter().fromJson(json['votedFor'] as Object),
      votedAgainst: json['votedAgainst'] == null
          ? const []
          : const StringListConverter().fromJson(
              json['votedAgainst'] as Object,
            ),
    );

Map<String, dynamic> _$TurnBillResponseToJson(_TurnBillResponse instance) =>
    <String, dynamic>{
      'billId': instance.billId,
      'constituency': instance.constituency,
      'publicOpinion': instance.publicOpinion,
      'sustainabiliyScore': instance.sustainabiliyScore,
      'greenScore': instance.greenScore,
      'votedFor': const StringListConverter().toJson(instance.votedFor),
      'votedAgainst': const StringListConverter().toJson(instance.votedAgainst),
    };

_TurnIncidentResponse _$TurnIncidentResponseFromJson(
  Map<String, dynamic> json,
) => _TurnIncidentResponse(
  incidentId: json['incidentId'] as String,
  description: json['description'] as String,
  constituency: json['constituency'] as num?,
  publicOpinion: json['publicOpinion'] as num?,
);

Map<String, dynamic> _$TurnIncidentResponseToJson(
  _TurnIncidentResponse instance,
) => <String, dynamic>{
  'incidentId': instance.incidentId,
  'description': instance.description,
  'constituency': instance.constituency,
  'publicOpinion': instance.publicOpinion,
};

_TurnFundingResponse _$TurnFundingResponseFromJson(Map<String, dynamic> json) =>
    _TurnFundingResponse(
      amount: json['amount'] as num?,
      constituency: json['constituency'] as num?,
      publicOpinion: json['publicOpinion'] as num?,
    );

Map<String, dynamic> _$TurnFundingResponseToJson(
  _TurnFundingResponse instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'constituency': instance.constituency,
  'publicOpinion': instance.publicOpinion,
};

_TurnCampaignResponse _$TurnCampaignResponseFromJson(
  Map<String, dynamic> json,
) => _TurnCampaignResponse(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  result: json['result'] as String,
  amount: json['amount'] as num?,
  constituency: json['constituency'] as num?,
  publicOpinion: json['publicOpinion'] as num?,
);

Map<String, dynamic> _$TurnCampaignResponseToJson(
  _TurnCampaignResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'result': instance.result,
  'amount': instance.amount,
  'constituency': instance.constituency,
  'publicOpinion': instance.publicOpinion,
};

_TurnFeedbackResponse _$TurnFeedbackResponseFromJson(
  Map<String, dynamic> json,
) => _TurnFeedbackResponse(
  partyId: json['partyId'] as String?,
  lobbyingGroupId: json['lobbyingGroupId'] as String?,
  response: json['response'] as String,
);

Map<String, dynamic> _$TurnFeedbackResponseToJson(
  _TurnFeedbackResponse instance,
) => <String, dynamic>{
  'partyId': instance.partyId,
  'lobbyingGroupId': instance.lobbyingGroupId,
  'response': instance.response,
};

_TurnBillAmendmentResponse _$TurnBillAmendmentResponseFromJson(
  Map<String, dynamic> json,
) => _TurnBillAmendmentResponse(
  billId: json['billId'] as String?,
  amendments: json['amendments'] == null
      ? const []
      : const StringListConverter().fromJson(json['amendments'] as Object),
);

Map<String, dynamic> _$TurnBillAmendmentResponseToJson(
  _TurnBillAmendmentResponse instance,
) => <String, dynamic>{
  'billId': instance.billId,
  'amendments': const StringListConverter().toJson(instance.amendments),
};

_TurnResponse _$TurnResponseFromJson(
  Map<String, dynamic> json,
) => _TurnResponse(
  representatives:
      (json['representatives'] as List<dynamic>?)
          ?.map(
            (e) =>
                TurnRepresentativeResponse.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  bill: json['bill'] == null
      ? null
      : TurnBillResponse.fromJson(json['bill'] as Map<String, dynamic>),
  funding: json['funding'] == null
      ? null
      : TurnFundingResponse.fromJson(json['funding'] as Map<String, dynamic>),
  campaign: json['campaign'] == null
      ? null
      : TurnCampaignResponse.fromJson(json['campaign'] as Map<String, dynamic>),
  feedback: json['feedback'] == null
      ? null
      : TurnFeedbackResponse.fromJson(json['feedback'] as Map<String, dynamic>),
  incident: json['incident'] == null
      ? null
      : TurnIncidentResponse.fromJson(json['incident'] as Map<String, dynamic>),
  billAmendments:
      (json['billAmendments'] as List<dynamic>?)
          ?.map(
            (e) =>
                TurnBillAmendmentResponse.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
);

Map<String, dynamic> _$TurnResponseToJson(
  _TurnResponse instance,
) => <String, dynamic>{
  'representatives': instance.representatives.map((e) => e.toJson()).toList(),
  'bill': instance.bill?.toJson(),
  'funding': instance.funding?.toJson(),
  'campaign': instance.campaign?.toJson(),
  'feedback': instance.feedback?.toJson(),
  'incident': instance.incident?.toJson(),
  'billAmendments': instance.billAmendments.map((e) => e.toJson()).toList(),
};
