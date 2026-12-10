// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SiteDef _$SiteDefFromJson(Map<String, dynamic> json) => _SiteDef(
  kind: $enumDecode(_$SiteKindEnumMap, json['kind']),
  size: (json['size'] as num).toInt(),
  noun: json['noun'] as String,
);

Map<String, dynamic> _$SiteDefToJson(_SiteDef instance) => <String, dynamic>{
  'kind': _$SiteKindEnumMap[instance.kind]!,
  'size': instance.size,
  'noun': instance.noun,
};

const _$SiteKindEnumMap = {
  SiteKind.pollution: 'pollution',
  SiteKind.eyesore: 'eyesore',
  SiteKind.benefit: 'benefit',
};

_PlaceDef _$PlaceDefFromJson(Map<String, dynamic> json) => _PlaceDef(
  id: json['id'] as String,
  tier: (json['tier'] as num).toInt(),
  name: json['name'] as String,
  blurb: json['blurb'] as String,
  voters: (json['voters'] as num).toInt(),
  clout: (json['clout'] as num).toInt(),
  burden: (json['burden'] as num).toInt(),
  wealth:
      $enumDecodeNullable(_$WealthEnumMap, json['wealth']) ?? Wealth.middling,
);

Map<String, dynamic> _$PlaceDefToJson(_PlaceDef instance) => <String, dynamic>{
  'id': instance.id,
  'tier': instance.tier,
  'name': instance.name,
  'blurb': instance.blurb,
  'voters': instance.voters,
  'clout': instance.clout,
  'burden': instance.burden,
  'wealth': _$WealthEnumMap[instance.wealth]!,
};

const _$WealthEnumMap = {
  Wealth.poor: 'poor',
  Wealth.middling: 'middling',
  Wealth.wealthy: 'wealthy',
};

_FunderDef _$FunderDefFromJson(Map<String, dynamic> json) => _FunderDef(
  id: json['id'] as String,
  title: json['title'] as String,
  raises: (json['raises'] as num).toInt(),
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
  mood:
      (json['mood'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry($enumDecode(_$WealthEnumMap, k), (e as num).toInt()),
      ) ??
      const {},
  opinion: (json['opinion'] as num?)?.toInt() ?? 0,
  cutsDonors: json['cutsDonors'] as bool? ?? false,
  rebateOf: json['rebateOf'] as String?,
);

Map<String, dynamic> _$FunderDefToJson(_FunderDef instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'raises': instance.raises,
      'effects': instance.effects.map((k, e) => MapEntry(_$StatEnumMap[k]!, e)),
      'tags': instance.tags,
      'mood': instance.mood.map((k, e) => MapEntry(_$WealthEnumMap[k]!, e)),
      'opinion': instance.opinion,
      'cutsDonors': instance.cutsDonors,
      'rebateOf': instance.rebateOf,
    };

const _$StatEnumMap = {
  Stat.emissions: 'emissions',
  Stat.airWater: 'airWater',
  Stat.nature: 'nature',
  Stat.jobs: 'jobs',
  Stat.costOfLiving: 'costOfLiving',
};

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
  tiers:
      (json['tiers'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [1],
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
  secretChance: (json['secretChance'] as num?)?.toDouble() ?? 0.5,
  partyId: json['partyId'] as String?,
  places:
      (json['places'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$ArchetypeToJson(_Archetype instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'role': instance.role,
      'tiers': instance.tiers,
      'agenda': instance.agenda,
      'prices': instance.prices.map((e) => e.toJson()).toList(),
      'fears': instance.fears,
      'incorruptible': instance.incorruptible,
      'patience': instance.patience,
      'namePool': instance.namePool.map((e) => e.toJson()).toList(),
      'bioPool': instance.bioPool,
      'voiceStyle': instance.voiceStyle,
      'secretChance': instance.secretChance,
      'partyId': instance.partyId,
      'places': instance.places,
    };

_ClauseDef _$ClauseDefFromJson(Map<String, dynamic> json) => _ClauseDef(
  id: json['id'] as String,
  title: json['title'] as String,
  text: json['text'] as String,
  tiers:
      (json['tiers'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [1],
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
  site: json['site'] == null
      ? null
      : SiteDef.fromJson(json['site'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ClauseDefToJson(_ClauseDef instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'text': instance.text,
      'tiers': instance.tiers,
      'effects': instance.effects.map((k, e) => MapEntry(_$StatEnumMap[k]!, e)),
      'tags': instance.tags,
      'budgetCost': instance.budgetCost,
      'isRider': instance.isRider,
      'crisisTag': instance.crisisTag,
      'site': instance.site?.toJson(),
    };

_BillTemplate _$BillTemplateFromJson(Map<String, dynamic> json) =>
    _BillTemplate(
      id: json['id'] as String,
      title: json['title'] as String,
      sponsor: json['sponsor'] as String,
      tiers:
          (json['tiers'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [1],
      clausePool: (json['clausePool'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      minClauses: (json['minClauses'] as num?)?.toInt() ?? 1,
      maxClauses: (json['maxClauses'] as num?)?.toInt() ?? 5,
      publicSupport: (json['publicSupport'] as num?)?.toInt() ?? 50,
      requiresEventTag: json['requiresEventTag'] as String?,
      whip: json['whip'] as String?,
    );

Map<String, dynamic> _$BillTemplateToJson(_BillTemplate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'sponsor': instance.sponsor,
      'tiers': instance.tiers,
      'clausePool': instance.clausePool,
      'minClauses': instance.minClauses,
      'maxClauses': instance.maxClauses,
      'publicSupport': instance.publicSupport,
      'requiresEventTag': instance.requiresEventTag,
      'whip': instance.whip,
    };

_EventDef _$EventDefFromJson(Map<String, dynamic> json) => _EventDef(
  id: json['id'] as String,
  title: json['title'] as String,
  text: json['text'] as String,
  tiers:
      (json['tiers'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [1],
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
  'tiers': instance.tiers,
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
  tiers:
      (json['tiers'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [1],
  amount: (json['amount'] as num).toInt(),
  strings: json['strings'] as bool? ?? false,
  dirty: json['dirty'] as bool? ?? false,
  demandTag: json['demandTag'] as String?,
  factionId: json['factionId'] as String?,
);

Map<String, dynamic> _$DonorDefToJson(_DonorDef instance) => <String, dynamic>{
  'id': instance.id,
  'archetypeId': instance.archetypeId,
  'tiers': instance.tiers,
  'amount': instance.amount,
  'strings': instance.strings,
  'dirty': instance.dirty,
  'demandTag': instance.demandTag,
  'factionId': instance.factionId,
};

_CampaignDef _$CampaignDefFromJson(Map<String, dynamic> json) => _CampaignDef(
  id: json['id'] as String,
  title: json['title'] as String,
  cost: (json['cost'] as num).toInt(),
  tiers:
      (json['tiers'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [1],
  opinionDelta: (json['opinionDelta'] as num?)?.toInt() ?? 0,
  billSupportDelta: (json['billSupportDelta'] as num?)?.toInt() ?? 0,
  tv: json['tv'] as bool? ?? false,
);

Map<String, dynamic> _$CampaignDefToJson(_CampaignDef instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'cost': instance.cost,
      'tiers': instance.tiers,
      'opinionDelta': instance.opinionDelta,
      'billSupportDelta': instance.billSupportDelta,
      'tv': instance.tv,
    };

_SecretDef _$SecretDefFromJson(Map<String, dynamic> json) => _SecretDef(
  id: json['id'] as String,
  text: json['text'] as String,
  severity: (json['severity'] as num).toInt(),
  tiers:
      (json['tiers'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [1],
);

Map<String, dynamic> _$SecretDefToJson(_SecretDef instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'severity': instance.severity,
      'tiers': instance.tiers,
    };

_FactionDef _$FactionDefFromJson(Map<String, dynamic> json) => _FactionDef(
  id: json['id'] as String,
  title: json['title'] as String,
  agenda:
      (json['agenda'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const {},
  donorIds:
      (json['donorIds'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$FactionDefToJson(_FactionDef instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'agenda': instance.agenda,
      'donorIds': instance.donorIds,
    };

_PartyDef _$PartyDefFromJson(Map<String, dynamic> json) => _PartyDef(
  id: json['id'] as String,
  title: json['title'] as String,
  agenda:
      (json['agenda'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const {},
);

Map<String, dynamic> _$PartyDefToJson(_PartyDef instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'agenda': instance.agenda,
};

_DebateQuestion _$DebateQuestionFromJson(Map<String, dynamic> json) =>
    _DebateQuestion(
      id: json['id'] as String,
      text: json['text'] as String,
      topicTag: json['topicTag'] as String,
      tiers:
          (json['tiers'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [1],
    );

Map<String, dynamic> _$DebateQuestionToJson(_DebateQuestion instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'topicTag': instance.topicTag,
      'tiers': instance.tiers,
    };

_CodexEntry _$CodexEntryFromJson(Map<String, dynamic> json) => _CodexEntry(
  id: json['id'] as String,
  title: json['title'] as String,
  body: json['body'] as String,
  sources: (json['sources'] as List<dynamic>).map((e) => e as String).toList(),
  trigger: json['trigger'] as String,
  triggerClauseId: json['triggerClauseId'] as String?,
  triggerTier: (json['triggerTier'] as num?)?.toInt(),
  reviewed: json['reviewed'] as bool? ?? false,
);

Map<String, dynamic> _$CodexEntryToJson(_CodexEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
      'sources': instance.sources,
      'trigger': instance.trigger,
      'triggerClauseId': instance.triggerClauseId,
      'triggerTier': instance.triggerTier,
      'reviewed': instance.reviewed,
    };

_BackgroundUnlock _$BackgroundUnlockFromJson(Map<String, dynamic> json) =>
    _BackgroundUnlock(
      kind: json['kind'] as String,
      tier: (json['tier'] as num?)?.toInt(),
      titles:
          (json['titles'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$BackgroundUnlockToJson(_BackgroundUnlock instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'tier': instance.tier,
      'titles': instance.titles,
    };

_BackgroundDef _$BackgroundDefFromJson(Map<String, dynamic> json) =>
    _BackgroundDef(
      id: json['id'] as String,
      title: json['title'] as String,
      blurb: json['blurb'] as String,
      perk: json['perk'] as String,
      flaw: json['flaw'] as String,
      unlock: BackgroundUnlock.fromJson(json['unlock'] as Map<String, dynamic>),
      effects: json['effects'] == null
          ? const BackgroundEffects()
          : BackgroundEffects.fromJson(json['effects'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BackgroundDefToJson(_BackgroundDef instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'blurb': instance.blurb,
      'perk': instance.perk,
      'flaw': instance.flaw,
      'unlock': instance.unlock.toJson(),
      'effects': instance.effects.toJson(),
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
