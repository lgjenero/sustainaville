// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'career.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SimCharacter _$SimCharacterFromJson(Map<String, dynamic> json) =>
    _SimCharacter(
      id: json['id'] as String,
      archetypeId: json['archetypeId'] as String,
      name: json['name'] as String,
      bio: json['bio'] as String,
      role: json['role'] as String,
      agenda:
          (json['agenda'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const {},
      price: PriceDef.fromJson(json['price'] as Map<String, dynamic>),
      fear: json['fear'] as String,
      incorruptible: json['incorruptible'] as bool? ?? false,
      trust: (json['trust'] as num?)?.toInt() ?? 0,
      patienceMax: (json['patienceMax'] as num?)?.toInt() ?? 3,
      donorId: json['donorId'] as String?,
      voice: json['voice'] as String?,
      secretId: json['secretId'] as String?,
      partyId: json['partyId'] as String?,
      factionId: json['factionId'] as String?,
      placeId: json['placeId'] as String?,
    );

Map<String, dynamic> _$SimCharacterToJson(_SimCharacter instance) =>
    <String, dynamic>{
      'id': instance.id,
      'archetypeId': instance.archetypeId,
      'name': instance.name,
      'bio': instance.bio,
      'role': instance.role,
      'agenda': instance.agenda,
      'price': instance.price.toJson(),
      'fear': instance.fear,
      'incorruptible': instance.incorruptible,
      'trust': instance.trust,
      'patienceMax': instance.patienceMax,
      'donorId': instance.donorId,
      'voice': instance.voice,
      'secretId': instance.secretId,
      'partyId': instance.partyId,
      'factionId': instance.factionId,
      'placeId': instance.placeId,
    };

_Bill _$BillFromJson(Map<String, dynamic> json) => _Bill(
  id: json['id'] as String,
  templateId: json['templateId'] as String,
  title: json['title'] as String,
  sponsor: json['sponsor'] as String,
  clauseIds: (json['clauseIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  riderClauseIds:
      (json['riderClauseIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  publicSupport: (json['publicSupport'] as num).toInt(),
  leanShift:
      (json['leanShift'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const {},
  priceMetFor:
      (json['priceMetFor'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toSet() ??
      const {},
  whip: json['whip'] as String?,
  sitePlaceId: json['sitePlaceId'] as String?,
  funderId: json['funderId'] as String?,
);

Map<String, dynamic> _$BillToJson(_Bill instance) => <String, dynamic>{
  'id': instance.id,
  'templateId': instance.templateId,
  'title': instance.title,
  'sponsor': instance.sponsor,
  'clauseIds': instance.clauseIds,
  'riderClauseIds': instance.riderClauseIds,
  'publicSupport': instance.publicSupport,
  'leanShift': instance.leanShift,
  'priceMetFor': instance.priceMetFor.toList(),
  'whip': instance.whip,
  'sitePlaceId': instance.sitePlaceId,
  'funderId': instance.funderId,
};

_Iou _$IouFromJson(Map<String, dynamic> json) => _Iou(
  id: json['id'] as String,
  creditorId: json['creditorId'] as String,
  debtorId: json['debtorId'] as String,
  demandTag: json['demandTag'] as String?,
  calledIn: json['calledIn'] as bool? ?? false,
);

Map<String, dynamic> _$IouToJson(_Iou instance) => <String, dynamic>{
  'id': instance.id,
  'creditorId': instance.creditorId,
  'debtorId': instance.debtorId,
  'demandTag': instance.demandTag,
  'calledIn': instance.calledIn,
};

_Evidence _$EvidenceFromJson(Map<String, dynamic> json) => _Evidence(
  id: json['id'] as String,
  kind: json['kind'] as String,
  characterId: json['characterId'] as String?,
  severity: (json['severity'] as num).toInt(),
  week: (json['week'] as num).toInt(),
  published: json['published'] as bool? ?? false,
  tier: (json['tier'] as num?)?.toInt() ?? 1,
  leaked: json['leaked'] as bool? ?? false,
  buried: json['buried'] as bool? ?? false,
);

Map<String, dynamic> _$EvidenceToJson(_Evidence instance) => <String, dynamic>{
  'id': instance.id,
  'kind': instance.kind,
  'characterId': instance.characterId,
  'severity': instance.severity,
  'week': instance.week,
  'published': instance.published,
  'tier': instance.tier,
  'leaked': instance.leaked,
  'buried': instance.buried,
};

_Scandal _$ScandalFromJson(Map<String, dynamic> json) => _Scandal(
  evidenceId: json['evidenceId'] as String,
  severity: (json['severity'] as num).toInt(),
  week: (json['week'] as num).toInt(),
  tier: (json['tier'] as num?)?.toInt() ?? 1,
  subjectId: json['subjectId'] as String?,
);

Map<String, dynamic> _$ScandalToJson(_Scandal instance) => <String, dynamic>{
  'evidenceId': instance.evidenceId,
  'severity': instance.severity,
  'week': instance.week,
  'tier': instance.tier,
  'subjectId': instance.subjectId,
};

_Resources _$ResourcesFromJson(Map<String, dynamic> json) => _Resources(
  money: (json['money'] as num).toInt(),
  publicOpinion: (json['publicOpinion'] as num).toInt(),
  heat: (json['heat'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$ResourcesToJson(_Resources instance) =>
    <String, dynamic>{
      'money': instance.money,
      'publicOpinion': instance.publicOpinion,
      'heat': instance.heat,
    };

_PlaceState _$PlaceStateFromJson(Map<String, dynamic> json) => _PlaceState(
  burden: (json['burden'] as num?)?.toInt() ?? 0,
  mood: (json['mood'] as num?)?.toInt() ?? 0,
  organised: json['organised'] as bool? ?? false,
  burdened: json['burdened'] as bool? ?? false,
);

Map<String, dynamic> _$PlaceStateToJson(_PlaceState instance) =>
    <String, dynamic>{
      'burden': instance.burden,
      'mood': instance.mood,
      'organised': instance.organised,
      'burdened': instance.burdened,
    };

_Knowledge _$KnowledgeFromJson(Map<String, dynamic> json) => _Knowledge(
  priceKnown: json['priceKnown'] as bool? ?? false,
  fearKnown: json['fearKnown'] as bool? ?? false,
  leanKnownWeek: (json['leanKnownWeek'] as num?)?.toInt() ?? -1,
  secretKnown: json['secretKnown'] as bool? ?? false,
  secretBuried: json['secretBuried'] as bool? ?? false,
);

Map<String, dynamic> _$KnowledgeToJson(_Knowledge instance) =>
    <String, dynamic>{
      'priceKnown': instance.priceKnown,
      'fearKnown': instance.fearKnown,
      'leanKnownWeek': instance.leanKnownWeek,
      'secretKnown': instance.secretKnown,
      'secretBuried': instance.secretBuried,
    };

_Exchange _$ExchangeFromJson(Map<String, dynamic> json) => _Exchange(
  move: Move.fromJson(json['move'] as Map<String, dynamic>),
  outcomeKey: json['outcomeKey'] as String,
  line: json['line'] as String,
  deltas:
      (json['deltas'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const {},
);

Map<String, dynamic> _$ExchangeToJson(_Exchange instance) => <String, dynamic>{
  'move': instance.move.toJson(),
  'outcomeKey': instance.outcomeKey,
  'line': instance.line,
  'deltas': instance.deltas,
};

_MeetingState _$MeetingStateFromJson(Map<String, dynamic> json) =>
    _MeetingState(
      characterId: json['characterId'] as String,
      ordinal: (json['ordinal'] as num?)?.toInt() ?? 0,
      exchanges: (json['exchanges'] as num?)?.toInt() ?? 0,
      patience: (json['patience'] as num).toInt(),
      transcript:
          (json['transcript'] as List<dynamic>?)
              ?.map((e) => Exchange.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      probedOnce: json['probedOnce'] as bool? ?? false,
      movesUsed:
          (json['movesUsed'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toSet() ??
          const {},
    );

Map<String, dynamic> _$MeetingStateToJson(_MeetingState instance) =>
    <String, dynamic>{
      'characterId': instance.characterId,
      'ordinal': instance.ordinal,
      'exchanges': instance.exchanges,
      'patience': instance.patience,
      'transcript': instance.transcript.map((e) => e.toJson()).toList(),
      'probedOnce': instance.probedOnce,
      'movesUsed': instance.movesUsed.toList(),
    };

_LogEntry _$LogEntryFromJson(Map<String, dynamic> json) => _LogEntry(
  kind: $enumDecode(_$LogKindEnumMap, json['kind']),
  week: (json['week'] as num).toInt(),
  characterId: json['characterId'] as String?,
  billId: json['billId'] as String?,
  data: json['data'] as Map<String, dynamic>? ?? const {},
  tier: (json['tier'] as num?)?.toInt() ?? 1,
);

Map<String, dynamic> _$LogEntryToJson(_LogEntry instance) => <String, dynamic>{
  'kind': _$LogKindEnumMap[instance.kind]!,
  'week': instance.week,
  'characterId': instance.characterId,
  'billId': instance.billId,
  'data': instance.data,
  'tier': instance.tier,
};

const _$LogKindEnumMap = {
  LogKind.billPassed: 'billPassed',
  LogKind.billFailed: 'billFailed',
  LogKind.riderAdded: 'riderAdded',
  LogKind.clauseCut: 'clauseCut',
  LogKind.favourPromised: 'favourPromised',
  LogKind.favourCalledIn: 'favourCalledIn',
  LogKind.favourBroken: 'favourBroken',
  LogKind.moneyOffered: 'moneyOffered',
  LogKind.moneyRefused: 'moneyRefused',
  LogKind.donorStrings: 'donorStrings',
  LogKind.dirtyDonation: 'dirtyDonation',
  LogKind.wentPublic: 'wentPublic',
  LogKind.scandalPublished: 'scandalPublished',
  LogKind.crisis: 'crisis',
  LogKind.electionWon: 'electionWon',
  LogKind.electionLost: 'electionLost',
  LogKind.disgraced: 'disgraced',
  LogKind.dug: 'dug',
  LogKind.digFailed: 'digFailed',
  LogKind.secretLeaked: 'secretLeaked',
  LogKind.rivalDestroyed: 'rivalDestroyed',
  LogKind.threatened: 'threatened',
  LogKind.secretBuried: 'secretBuried',
  LogKind.dirtFed: 'dirtFed',
  LogKind.paidJournalist: 'paidJournalist',
  LogKind.rivalDug: 'rivalDug',
  LogKind.drafted: 'drafted',
  LogKind.defiedWhip: 'defiedWhip',
  LogKind.papersDrift: 'papersDrift',
  LogKind.debateHeld: 'debateHeld',
  LogKind.sited: 'sited',
  LogKind.placeOrganised: 'placeOrganised',
  LogKind.taxed: 'taxed',
  LogKind.corporateDeal: 'corporateDeal',
};

_DebateTurn _$DebateTurnFromJson(Map<String, dynamic> json) => _DebateTurn(
  questionId: json['questionId'] as String,
  move: $enumDecode(_$DebateMoveEnumMap, json['move']),
  outcomeKey: json['outcomeKey'] as String,
  delta: (json['delta'] as num).toInt(),
);

Map<String, dynamic> _$DebateTurnToJson(_DebateTurn instance) =>
    <String, dynamic>{
      'questionId': instance.questionId,
      'move': _$DebateMoveEnumMap[instance.move]!,
      'outcomeKey': instance.outcomeKey,
      'delta': instance.delta,
    };

const _$DebateMoveEnumMap = {
  DebateMove.attack: 'attack',
  DebateMove.defendRecord: 'defendRecord',
  DebateMove.promise: 'promise',
  DebateMove.evade: 'evade',
  DebateMove.appeal: 'appeal',
};

_DebateState _$DebateStateFromJson(Map<String, dynamic> json) => _DebateState(
  questionIds: (json['questionIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  index: (json['index'] as num?)?.toInt() ?? 0,
  meter: (json['meter'] as num?)?.toInt() ?? 0,
  turns:
      (json['turns'] as List<dynamic>?)
          ?.map((e) => DebateTurn.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$DebateStateToJson(_DebateState instance) =>
    <String, dynamic>{
      'questionIds': instance.questionIds,
      'index': instance.index,
      'meter': instance.meter,
      'turns': instance.turns.map((e) => e.toJson()).toList(),
    };

_BackgroundEffects _$BackgroundEffectsFromJson(Map<String, dynamic> json) =>
    _BackgroundEffects(
      startMoney: (json['startMoney'] as num?)?.toInt() ?? 0,
      startOpinion: (json['startOpinion'] as num?)?.toInt() ?? 0,
      donorTrust: (json['donorTrust'] as num?)?.toInt() ?? 0,
      journalistTrust: (json['journalistTrust'] as num?)?.toInt() ?? 0,
      rivalTrust: (json['rivalTrust'] as num?)?.toInt() ?? 0,
      councillorTrust: (json['councillorTrust'] as num?)?.toInt() ?? 0,
      digChance: (json['digChance'] as num?)?.toDouble() ?? 0,
      goPublicOpinion: (json['goPublicOpinion'] as num?)?.toInt() ?? 0,
      publishChance: (json['publishChance'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$BackgroundEffectsToJson(_BackgroundEffects instance) =>
    <String, dynamic>{
      'startMoney': instance.startMoney,
      'startOpinion': instance.startOpinion,
      'donorTrust': instance.donorTrust,
      'journalistTrust': instance.journalistTrust,
      'rivalTrust': instance.rivalTrust,
      'councillorTrust': instance.councillorTrust,
      'digChance': instance.digChance,
      'goPublicOpinion': instance.goPublicOpinion,
      'publishChance': instance.publishChance,
    };

_CareerState _$CareerStateFromJson(Map<String, dynamic> json) => _CareerState(
  schemaVersion: (json['schemaVersion'] as num?)?.toInt() ?? 1,
  seed: (json['seed'] as num).toInt(),
  rngState: (json['rngState'] as num).toInt(),
  tier: (json['tier'] as num?)?.toInt() ?? 1,
  week: (json['week'] as num).toInt(),
  phase: $enumDecode(_$WeekPhaseEnumMap, json['phase']),
  actionsLeft: (json['actionsLeft'] as num).toInt(),
  backgroundId: json['backgroundId'] as String,
  characters: (json['characters'] as List<dynamic>)
      .map((e) => SimCharacter.fromJson(e as Map<String, dynamic>))
      .toList(),
  playerId: json['playerId'] as String,
  rivalId: json['rivalId'] as String,
  chiefId: json['chiefId'] as String,
  journalistId: json['journalistId'] as String,
  billSchedule: (json['billSchedule'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  currentBill: json['currentBill'] == null
      ? null
      : Bill.fromJson(json['currentBill'] as Map<String, dynamic>),
  passedBills:
      (json['passedBills'] as List<dynamic>?)
          ?.map((e) => Bill.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  failedBills:
      (json['failedBills'] as List<dynamic>?)
          ?.map((e) => Bill.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  worldStart: WorldStats.fromJson(json['worldStart'] as Map<String, dynamic>),
  world: WorldStats.fromJson(json['world'] as Map<String, dynamic>),
  worldTarget: WorldStats.fromJson(json['worldTarget'] as Map<String, dynamic>),
  resources: Resources.fromJson(json['resources'] as Map<String, dynamic>),
  ious:
      (json['ious'] as List<dynamic>?)
          ?.map((e) => Iou.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  evidence:
      (json['evidence'] as List<dynamic>?)
          ?.map((e) => Evidence.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  scandals:
      (json['scandals'] as List<dynamic>?)
          ?.map((e) => Scandal.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  endorsements:
      (json['endorsements'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toSet() ??
      const {},
  knowledge:
      (json['knowledge'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, Knowledge.fromJson(e as Map<String, dynamic>)),
      ) ??
      const {},
  places:
      (json['places'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, PlaceState.fromJson(e as Map<String, dynamic>)),
      ) ??
      const {},
  pot: (json['pot'] as num?)?.toInt(),
  meeting: json['meeting'] == null
      ? null
      : MeetingState.fromJson(json['meeting'] as Map<String, dynamic>),
  meetingsStarted: (json['meetingsStarted'] as num?)?.toInt() ?? 0,
  lastMeeting: json['lastMeeting'] == null
      ? null
      : MeetingState.fromJson(json['lastMeeting'] as Map<String, dynamic>),
  currentEventId: json['currentEventId'] as String?,
  crisisTag: json['crisisTag'] as String?,
  seenEventIds:
      (json['seenEventIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  playerVote: (json['playerVote'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as bool),
  ),
  donorsTapped:
      (json['donorsTapped'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toSet() ??
      const {},
  campaignUses:
      (json['campaignUses'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const {},
  log:
      (json['log'] as List<dynamic>?)
          ?.map((e) => LogEntry.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  ending: $enumDecodeNullable(_$EndingEnumMap, json['ending']),
  finalScore: (json['finalScore'] as num?)?.toDouble(),
  codexUnlocked:
      (json['codexUnlocked'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  tierScores:
      (json['tierScores'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList() ??
      const [],
  partyLoyalty: (json['partyLoyalty'] as num?)?.toInt() ?? 60,
  playerPartyId: json['playerPartyId'] as String?,
  partyEndorsed: json['partyEndorsed'] as bool? ?? false,
  rivalDestroyed: json['rivalDestroyed'] as bool? ?? false,
  retiredIds:
      (json['retiredIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  leakedCharacterIds:
      (json['leakedCharacterIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toSet() ??
      const {},
  debate: json['debate'] == null
      ? null
      : DebateState.fromJson(json['debate'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CareerStateToJson(_CareerState instance) =>
    <String, dynamic>{
      'schemaVersion': instance.schemaVersion,
      'seed': instance.seed,
      'rngState': instance.rngState,
      'tier': instance.tier,
      'week': instance.week,
      'phase': _$WeekPhaseEnumMap[instance.phase]!,
      'actionsLeft': instance.actionsLeft,
      'backgroundId': instance.backgroundId,
      'characters': instance.characters.map((e) => e.toJson()).toList(),
      'playerId': instance.playerId,
      'rivalId': instance.rivalId,
      'chiefId': instance.chiefId,
      'journalistId': instance.journalistId,
      'billSchedule': instance.billSchedule,
      'currentBill': instance.currentBill?.toJson(),
      'passedBills': instance.passedBills.map((e) => e.toJson()).toList(),
      'failedBills': instance.failedBills.map((e) => e.toJson()).toList(),
      'worldStart': instance.worldStart.toJson(),
      'world': instance.world.toJson(),
      'worldTarget': instance.worldTarget.toJson(),
      'resources': instance.resources.toJson(),
      'ious': instance.ious.map((e) => e.toJson()).toList(),
      'evidence': instance.evidence.map((e) => e.toJson()).toList(),
      'scandals': instance.scandals.map((e) => e.toJson()).toList(),
      'endorsements': instance.endorsements.toList(),
      'knowledge': instance.knowledge.map((k, e) => MapEntry(k, e.toJson())),
      'places': instance.places.map((k, e) => MapEntry(k, e.toJson())),
      'pot': instance.pot,
      'meeting': instance.meeting?.toJson(),
      'meetingsStarted': instance.meetingsStarted,
      'lastMeeting': instance.lastMeeting?.toJson(),
      'currentEventId': instance.currentEventId,
      'crisisTag': instance.crisisTag,
      'seenEventIds': instance.seenEventIds,
      'playerVote': instance.playerVote,
      'donorsTapped': instance.donorsTapped.toList(),
      'campaignUses': instance.campaignUses,
      'log': instance.log.map((e) => e.toJson()).toList(),
      'ending': _$EndingEnumMap[instance.ending],
      'finalScore': instance.finalScore,
      'codexUnlocked': instance.codexUnlocked,
      'tierScores': instance.tierScores,
      'partyLoyalty': instance.partyLoyalty,
      'playerPartyId': instance.playerPartyId,
      'partyEndorsed': instance.partyEndorsed,
      'rivalDestroyed': instance.rivalDestroyed,
      'retiredIds': instance.retiredIds,
      'leakedCharacterIds': instance.leakedCharacterIds.toList(),
      'debate': instance.debate?.toJson(),
    };

const _$WeekPhaseEnumMap = {
  WeekPhase.briefing: 'briefing',
  WeekPhase.actions: 'actions',
  WeekPhase.meeting: 'meeting',
  WeekPhase.vote: 'vote',
  WeekPhase.recap: 'recap',
  WeekPhase.election: 'election',
  WeekPhase.promotion: 'promotion',
  WeekPhase.debate: 'debate',
  WeekPhase.ended: 'ended',
};

const _$EndingEnumMap = {
  Ending.promoted: 'promoted',
  Ending.votedOut: 'votedOut',
  Ending.disgraced: 'disgraced',
  Ending.completed: 'completed',
};
