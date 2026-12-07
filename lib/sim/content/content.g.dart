// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PriceDef _$PriceDefFromJson(Map<String, dynamic> json) => _PriceDef(
  kind: json['kind'] as String,
  tag: json['tag'] as String?,
  riderClauseId: json['riderClauseId'] as String?,
  amount: (json['amount'] as num?)?.toInt(),
  threshold: (json['threshold'] as num?)?.toInt(),
);

Map<String, dynamic> _$PriceDefToJson(_PriceDef instance) => <String, dynamic>{
  'kind': instance.kind,
  'tag': instance.tag,
  'riderClauseId': instance.riderClauseId,
  'amount': instance.amount,
  'threshold': instance.threshold,
};

_NameEntry _$NameEntryFromJson(Map<String, dynamic> json) =>
    _NameEntry(name: json['name'] as String, voice: json['voice'] as String);

Map<String, dynamic> _$NameEntryToJson(_NameEntry instance) =>
    <String, dynamic>{'name': instance.name, 'voice': instance.voice};

_VoiceCast _$VoiceCastFromJson(Map<String, dynamic> json) => _VoiceCast(
  f:
      (json['f'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  m:
      (json['m'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$VoiceCastToJson(_VoiceCast instance) =>
    <String, dynamic>{'f': instance.f, 'm': instance.m};

_Archetype _$ArchetypeFromJson(Map<String, dynamic> json) => _Archetype(
  id: json['id'] as String,
  title: json['title'] as String,
  role: json['role'] as String,
  agenda:
      (json['agenda'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const {},
  prices:
      (json['prices'] as List<dynamic>?)
          ?.map((e) => PriceDef.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  fears:
      (json['fears'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  incorruptible: json['incorruptible'] as bool? ?? false,
  patience: (json['patience'] as num?)?.toInt() ?? 3,
  namePool:
      (json['namePool'] as List<dynamic>?)
          ?.map((e) => NameEntry.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  bioPool:
      (json['bioPool'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  voiceStyle: json['voiceStyle'] as String?,
);

Map<String, dynamic> _$ArchetypeToJson(_Archetype instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'role': instance.role,
      'agenda': instance.agenda,
      'prices': instance.prices.map((e) => e.toJson()).toList(),
      'fears': instance.fears,
      'incorruptible': instance.incorruptible,
      'patience': instance.patience,
      'namePool': instance.namePool.map((e) => e.toJson()).toList(),
      'bioPool': instance.bioPool,
      'voiceStyle': instance.voiceStyle,
    };

_ClauseDef _$ClauseDefFromJson(Map<String, dynamic> json) => _ClauseDef(
  id: json['id'] as String,
  title: json['title'] as String,
  text: json['text'] as String,
  effects:
      (json['effects'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry($enumDecode(_$StatEnumMap, k), (e as num).toDouble()),
      ) ??
      const {},
  tags:
      (json['tags'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const {},
  budgetCost: (json['budgetCost'] as num?)?.toInt() ?? 0,
  isRider: json['isRider'] as bool? ?? false,
  crisisTag: json['crisisTag'] as String?,
);

Map<String, dynamic> _$ClauseDefToJson(_ClauseDef instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'text': instance.text,
      'effects': instance.effects.map((k, e) => MapEntry(_$StatEnumMap[k]!, e)),
      'tags': instance.tags,
      'budgetCost': instance.budgetCost,
      'isRider': instance.isRider,
      'crisisTag': instance.crisisTag,
    };

const _$StatEnumMap = {
  Stat.emissions: 'emissions',
  Stat.airWater: 'airWater',
  Stat.nature: 'nature',
  Stat.jobs: 'jobs',
  Stat.costOfLiving: 'costOfLiving',
};

_BillTemplate _$BillTemplateFromJson(Map<String, dynamic> json) =>
    _BillTemplate(
      id: json['id'] as String,
      title: json['title'] as String,
      sponsor: json['sponsor'] as String,
      clausePool: (json['clausePool'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      minClauses: (json['minClauses'] as num?)?.toInt() ?? 1,
      maxClauses: (json['maxClauses'] as num?)?.toInt() ?? 5,
      publicSupport: (json['publicSupport'] as num?)?.toInt() ?? 50,
      requiresEventTag: json['requiresEventTag'] as String?,
    );

Map<String, dynamic> _$BillTemplateToJson(_BillTemplate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'sponsor': instance.sponsor,
      'clausePool': instance.clausePool,
      'minClauses': instance.minClauses,
      'maxClauses': instance.maxClauses,
      'publicSupport': instance.publicSupport,
      'requiresEventTag': instance.requiresEventTag,
    };

_EventDef _$EventDefFromJson(Map<String, dynamic> json) => _EventDef(
  id: json['id'] as String,
  title: json['title'] as String,
  text: json['text'] as String,
  baseWeight: (json['baseWeight'] as num?)?.toDouble() ?? 1.0,
  weightIfBelow:
      (json['weightIfBelow'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry($enumDecode(_$StatEnumMap, k), (e as num).toDouble()),
      ) ??
      const {},
  weightIfAbove:
      (json['weightIfAbove'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry($enumDecode(_$StatEnumMap, k), (e as num).toDouble()),
      ) ??
      const {},
  statEffects:
      (json['statEffects'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry($enumDecode(_$StatEnumMap, k), (e as num).toDouble()),
      ) ??
      const {},
  opinionDelta: (json['opinionDelta'] as num?)?.toInt() ?? 0,
  crisisTag: json['crisisTag'] as String?,
  spawnsBillTemplateId: json['spawnsBillTemplateId'] as String?,
);

Map<String, dynamic> _$EventDefToJson(_EventDef instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'text': instance.text,
  'baseWeight': instance.baseWeight,
  'weightIfBelow': instance.weightIfBelow.map(
    (k, e) => MapEntry(_$StatEnumMap[k]!, e),
  ),
  'weightIfAbove': instance.weightIfAbove.map(
    (k, e) => MapEntry(_$StatEnumMap[k]!, e),
  ),
  'statEffects': instance.statEffects.map(
    (k, e) => MapEntry(_$StatEnumMap[k]!, e),
  ),
  'opinionDelta': instance.opinionDelta,
  'crisisTag': instance.crisisTag,
  'spawnsBillTemplateId': instance.spawnsBillTemplateId,
};

_DonorDef _$DonorDefFromJson(Map<String, dynamic> json) => _DonorDef(
  id: json['id'] as String,
  archetypeId: json['archetypeId'] as String,
  amount: (json['amount'] as num).toInt(),
  strings: json['strings'] as bool? ?? false,
  dirty: json['dirty'] as bool? ?? false,
  demandTag: json['demandTag'] as String?,
);

Map<String, dynamic> _$DonorDefToJson(_DonorDef instance) => <String, dynamic>{
  'id': instance.id,
  'archetypeId': instance.archetypeId,
  'amount': instance.amount,
  'strings': instance.strings,
  'dirty': instance.dirty,
  'demandTag': instance.demandTag,
};

_CampaignDef _$CampaignDefFromJson(Map<String, dynamic> json) => _CampaignDef(
  id: json['id'] as String,
  title: json['title'] as String,
  cost: (json['cost'] as num).toInt(),
  opinionDelta: (json['opinionDelta'] as num?)?.toInt() ?? 0,
  billSupportDelta: (json['billSupportDelta'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$CampaignDefToJson(_CampaignDef instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'cost': instance.cost,
      'opinionDelta': instance.opinionDelta,
      'billSupportDelta': instance.billSupportDelta,
    };

_CodexEntry _$CodexEntryFromJson(Map<String, dynamic> json) => _CodexEntry(
  id: json['id'] as String,
  title: json['title'] as String,
  body: json['body'] as String,
  sources: (json['sources'] as List<dynamic>).map((e) => e as String).toList(),
  trigger: json['trigger'] as String,
  reviewed: json['reviewed'] as bool? ?? false,
);

Map<String, dynamic> _$CodexEntryToJson(_CodexEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
      'sources': instance.sources,
      'trigger': instance.trigger,
      'reviewed': instance.reviewed,
    };

_LineBank _$LineBankFromJson(Map<String, dynamic> json) => _LineBank(
  lines: (json['lines'] as Map<String, dynamic>).map(
    (k, e) =>
        MapEntry(k, (e as List<dynamic>).map((e) => e as String).toList()),
  ),
  archetypeOverrides:
      (json['archetypeOverrides'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(
          k,
          (e as Map<String, dynamic>).map(
            (k, e) => MapEntry(
              k,
              (e as List<dynamic>).map((e) => e as String).toList(),
            ),
          ),
        ),
      ) ??
      const {},
);

Map<String, dynamic> _$LineBankToJson(_LineBank instance) => <String, dynamic>{
  'lines': instance.lines,
  'archetypeOverrides': instance.archetypeOverrides,
};
