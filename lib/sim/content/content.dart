import 'package:freezed_annotation/freezed_annotation.dart';

import '../model/career.dart';
import '../model/world.dart';
import 'tunables.dart';

part 'content.freezed.dart';
part 'content.g.dart';

/// Every line-bank outcome key the rules emit. Each needs at least one line.
const outcomeKeys = [
  'appeal_good',
  'appeal_bad',
  'rapport_good',
  'rapport_tired',
  'probe_price',
  'probe_fear',
  'probe_refused',
  'cut_pleased',
  'cut_neutral',
  'add_pleased',
  'add_neutral',
  'rider_accepted',
  'favour_promised',
  'favour_called',
  'money_accepted',
  'money_refused',
  'support_given',
  'support_refused',
  'leave',
  'out_of_line',
  'patience_out',
  'iou_called_on_player',
  'promise_kept',
  'promise_broken',
  'donation_taken',
  'public_campaign',
  'scandal_headline',
  'scandal_headline_sited',
  'scandal_headline_deal',
  'event_news',
  'threaten_works',
  'threaten_backfires',
  'bury_accepted',
  'dirt_taken',
  'journalist_paid',
  'journalist_refuses',
];

/// The tier-3 debate's line-bank keys: `debate_question` (the moderator,
/// with a `{question}` slot), the rival's `debate_rival_attack` and
/// `debate_rival_reply`, and the moderator's verdict on each answer,
/// `debate_<DebateMove name>_good` or `_bad`. All are speech.
const debateKeys = [
  'debate_question',
  'debate_rival_attack',
  'debate_rival_reply',
  'debate_attack_good',
  'debate_attack_bad',
  'debate_defendRecord_good',
  'debate_defendRecord_bad',
  'debate_promise_good',
  'debate_promise_bad',
  'debate_evade_good',
  'debate_evade_bad',
  'debate_appeal_good',
  'debate_appeal_bad',
];

/// The systems that unlock above tier 1, in the order their intros show,
/// with the tier each unlocks at. The one source of truth for intros:
/// [introSystems], [introKeys] and [introsUnlocked] derive from it.
const Map<String, int> introUnlockTier = {
  'dig': 2,
  'journalist': 2,
  'draft': 2,
  'factions': 2,
  'whip': 3,
  'media': 3,
  'debate': 3,
};

/// The systems that unlock above tier 1, in the order their intros show.
final List<String> introSystems = List.unmodifiable(introUnlockTier.keys);

/// The lines.json key of [system]'s intro.
String introKey(String system) => 'intro_$system';

/// The chief of staff's intro cards, one per system that unlocks above
/// tier 1: [introKey] of each of [introSystems]. Each holds two lines: the
/// card, shown the first time the system unlocks, then the one-line
/// reminder shown afterwards. Shown, never spoken.
final List<String> introKeys = List.unmodifiable(introSystems.map(introKey));

/// The systems unlocked at [tier], in [introSystems] order: each has its
/// card (first time) or its reminder line ([introKey] in lines.json).
List<String> introsUnlocked(int tier) => [
  for (final x in introSystems)
    if (introUnlockTier[x]! <= tier) x,
];

/// Names of the `LogKind` enum values; a Codex trigger is one of these or
/// [codexEndingTrigger] followed by one of [endingTitleNames].
const logKindNames = [
  'billPassed',
  'billFailed',
  'riderAdded',
  'clauseCut',
  'favourPromised',
  'favourCalledIn',
  'favourBroken',
  'moneyOffered',
  'moneyRefused',
  'donorStrings',
  'dirtyDonation',
  'wentPublic',
  'scandalPublished',
  'crisis',
  'electionWon',
  'electionLost',
  'disgraced',
  'dug',
  'digFailed',
  'secretLeaked',
  'rivalDestroyed',
  'threatened',
  'secretBuried',
  'dirtFed',
  'paidJournalist',
  'rivalDug',
  'drafted',
  'defiedWhip',
  'papersDrift',
  'debateHeld',
  'sited',
  'placeOrganised',
  'taxed',
  'corporateDeal',
];

/// What to do in play to set off each [logKindNames] trigger, as the Codex
/// shows it on a locked entry: "Cut a clause" becomes "Cut a clause to
/// unlock." Plain words, no tier numbers; a `triggerTier` adds the seat.
const codexTriggerHints = <String, String>{
  'billPassed': 'Pass a bill',
  'billFailed': 'See a bill voted down',
  'riderAdded': 'Attach a rider to a bill',
  'clauseCut': 'Cut a clause',
  'favourPromised': 'Promise someone a favour',
  'favourCalledIn': 'Call in a favour someone owes you',
  'favourBroken': 'Break a promised favour',
  'moneyOffered': 'Offer someone campaign help',
  'moneyRefused': 'Have someone turn down your money',
  'donorStrings': 'Take a donation with strings attached',
  'dirtyDonation': 'Take dirty money',
  'wentPublic': 'Go public with a campaign',
  'scandalPublished': 'Have a story about you published',
  'crisis': 'Live through a crisis',
  'electionWon': 'Win an election',
  'electionLost': 'Lose an election',
  'disgraced': 'Be forced to step down',
  'dug': 'Dig up dirt on someone',
  'digFailed': 'Dig into someone and find nothing',
  'secretLeaked': 'Leak a secret to the press',
  'rivalDestroyed': 'Finish a rival with a leak',
  'threatened': 'Threaten someone with what you know',
  'secretBuried': "Offer to keep someone's secret quiet",
  'dirtFed': 'Give a journalist a story about someone',
  'paidJournalist': 'Pay a journalist to drop a story',
  'rivalDug': 'Have a rival dig into your past',
  'drafted': 'Redraft a bill',
  'defiedWhip': 'Defy your party whip',
  'papersDrift': 'Have the papers turn against you',
  'debateHeld': 'Face your rival in the televised debate',
  'sited': 'Decide where something goes',
  'placeOrganised': 'See a place organise against you',
  'taxed': 'Make somebody pay for a bill',
  'corporateDeal': 'Let a company pay for your bill',
};

/// The prefix of a Codex trigger that names an ending title instead of a
/// log kind: `ending:saint` unlocks at a career that ends as a saint.
const codexEndingTrigger = 'ending:';

/// Names of the `EndingTitle` enum values (rules/ending.dart); a
/// background's title unlock must name one.
const endingTitleNames = [
  'cleanWin',
  'fixer',
  'kingmaker',
  'saint',
  'survivor',
  'votedOut',
  'disgraced',
];

/// The one tag vocabulary shared by agendas, clause tags, price tags, donor
/// demands and debate topics. `emissions` and `cost_of_living` are debate
/// topics (see `rules/debate.dart`).
const agendaTags = {
  'nature',
  'air',
  'transit',
  'jobs',
  'tax',
  'business',
  'housing',
  'farming',
  'growth',
  'health',
  'emissions',
  'cost_of_living',
};

/// What a sited clause does to the place it is built in: [pollution] harms
/// health and is resented, an [eyesore] is resented, a [benefit] is welcomed.
enum SiteKind { pollution, eyesore, benefit }

/// A clause's site: its [kind], [size] (1..3) and the [noun] the screens
/// use for it ("incinerator").
@freezed
abstract class SiteDef with _$SiteDef {
  const factory SiteDef({
    required SiteKind kind,
    required int size,
    required String noun,
  }) = _SiteDef;

  factory SiteDef.fromJson(Map<String, dynamic> json) =>
      _$SiteDefFromJson(json);
}

/// How well off a place is; a funder moves each kind of place differently.
enum Wealth { poor, middling, wealthy }

/// A place a tier's councillors represent. [voters] (the tier's four total
/// 100), [clout] (1..3) and the starting [burden] (0..5) are fixed traits.
@freezed
abstract class PlaceDef with _$PlaceDef {
  const factory PlaceDef({
    required String id,
    required int tier,
    required String name,
    required String blurb,
    required int voters,
    required int clout,
    required int burden,

    /// How well off the place is; fixed.
    @Default(Wealth.middling) Wealth wealth,
  }) = _PlaceDef;

  factory PlaceDef.fromJson(Map<String, dynamic> json) =>
      _$PlaceDefFromJson(json);
}

/// Who pays for a bill: what [raises] in public money, and what it does if
/// the bill passes. [mood] is the change per place of that wealth (absent is
/// 0); [opinion] is the public opinion change, never above 0. [rebateOf]
/// names the funder this one is the rebate variant of.
@freezed
abstract class FunderDef with _$FunderDef {
  const factory FunderDef({
    required String id,
    required String title,
    required int raises,
    @Default({}) Map<Stat, double> effects,
    @Default({}) Map<String, int> tags,
    @Default({}) Map<Wealth, int> mood,
    @Default(0) int opinion,
    @Default(false) bool cutsDonors,
    String? rebateOf,
  }) = _FunderDef;

  factory FunderDef.fromJson(Map<String, dynamic> json) =>
      _$FunderDefFromJson(json);
}

@freezed
abstract class PriceDef with _$PriceDef {
  /// [kind]: cutClauseTag | addClauseTag | rider | money | publicSupport.
  const factory PriceDef({
    required String kind,
    String? tag,
    String? riderClauseId,
    int? amount,
    int? threshold,
  }) = _PriceDef;

  factory PriceDef.fromJson(Map<String, dynamic> json) =>
      _$PriceDefFromJson(json);
}

/// The voice tags a name may carry: a female or a male speaker.
const voiceTags = ['f', 'm'];

/// A name a character may be given, with the voice it is spoken in:
/// [voice] is "f" or "m" (a female or male speaker, see [VoiceCast]).
@freezed
abstract class NameEntry with _$NameEntry {
  const factory NameEntry({required String name, required String voice}) =
      _NameEntry;

  factory NameEntry.fromJson(Map<String, dynamic> json) =>
      _$NameEntryFromJson(json);
}

/// The voice model's speakers characters are cast from, by voice tag
/// (`voices.json`).
@freezed
abstract class VoiceCast with _$VoiceCast {
  const factory VoiceCast({
    @Default([]) List<String> f,
    @Default([]) List<String> m,
  }) = _VoiceCast;

  factory VoiceCast.fromJson(Map<String, dynamic> json) =>
      _$VoiceCastFromJson(json);
}

@freezed
abstract class Archetype with _$Archetype {
  /// [role]: councillor | donor | journalist | rival | chief | media |
  /// moderator, or retired (never authored; assigned at runtime).
  /// [agenda]: tag -> -3..3. [fears]: voters | donor | secret | whip
  /// (whip only on tier-3 archetypes).
  const factory Archetype({
    required String id,
    required String title,
    required String role,

    /// The tiers (1 town, 2 region, 3 nation) whose pools hold this.
    @Default([1]) List<int> tiers,
    @Default({}) Map<String, int> agenda,
    @Default([]) List<PriceDef> prices,
    @Default([]) List<String> fears,
    @Default(false) bool incorruptible,
    @Default(3) int patience,
    @Default([]) List<NameEntry> namePool,
    @Default([]) List<String> bioPool,

    /// How they talk, for the reply model: a short note such as "blunt,
    /// warm, calls people 'love'". Absent means the title stands in.
    String? voiceStyle,

    /// Chance (0..1) a character drawn from this carries a secret.
    @Default(0.5) double secretChance,

    /// Party preference for a tier-3 seat; null means a random party.
    String? partyId,

    /// Ids of the places that suit this bio; the generator seats them
    /// there first.
    @Default([]) List<String> places,
  }) = _Archetype;

  factory Archetype.fromJson(Map<String, dynamic> json) =>
      _$ArchetypeFromJson(json);
}

@freezed
abstract class ClauseDef with _$ClauseDef {
  const factory ClauseDef({
    required String id,
    required String title,
    required String text,
    @Default([1]) List<int> tiers,
    @Default({}) Map<Stat, double> effects,
    @Default({}) Map<String, int> tags,
    @Default(0) int budgetCost,
    @Default(false) bool isRider,
    String? crisisTag,

    /// Set when the clause builds something somewhere (a site).
    SiteDef? site,
  }) = _ClauseDef;

  factory ClauseDef.fromJson(Map<String, dynamic> json) =>
      _$ClauseDefFromJson(json);
}

@freezed
abstract class BillTemplate with _$BillTemplate {
  /// [sponsor]: player | rival | crisis.
  const factory BillTemplate({
    required String id,
    required String title,
    required String sponsor,
    @Default([1]) List<int> tiers,
    required List<String> clausePool,
    @Default(1) int minClauses,
    @Default(5) int maxClauses,
    @Default(50) int publicSupport,
    String? requiresEventTag,

    /// Tier 3 only: the party line, yes | no | free.
    String? whip,
  }) = _BillTemplate;

  factory BillTemplate.fromJson(Map<String, dynamic> json) =>
      _$BillTemplateFromJson(json);
}

@freezed
abstract class EventDef with _$EventDef {
  const factory EventDef({
    required String id,
    required String title,
    required String text,
    @Default([1]) List<int> tiers,
    @Default(1.0) double baseWeight,
    @Default({}) Map<Stat, double> weightIfBelow,
    @Default({}) Map<Stat, double> weightIfAbove,
    @Default({}) Map<Stat, double> statEffects,
    @Default(0) int opinionDelta,
    String? crisisTag,
    String? spawnsBillTemplateId,
  }) = _EventDef;

  factory EventDef.fromJson(Map<String, dynamic> json) =>
      _$EventDefFromJson(json);
}

@freezed
abstract class DonorDef with _$DonorDef {
  const factory DonorDef({
    required String id,
    required String archetypeId,
    @Default([1]) List<int> tiers,
    required int amount,
    @Default(false) bool strings,
    @Default(false) bool dirty,
    String? demandTag,

    /// The [FactionDef] this donor belongs to (tier 2+).
    String? factionId,
  }) = _DonorDef;

  factory DonorDef.fromJson(Map<String, dynamic> json) =>
      _$DonorDefFromJson(json);
}

@freezed
abstract class CampaignDef with _$CampaignDef {
  const factory CampaignDef({
    required String id,
    required String title,
    required int cost,
    @Default([1]) List<int> tiers,
    @Default(0) int opinionDelta,
    @Default(0) int billSupportDelta,
    // A TV campaign is legal only while a media baron is friendly.
    @Default(false) bool tv,
  }) = _CampaignDef;

  factory CampaignDef.fromJson(Map<String, dynamic> json) =>
      _$CampaignDefFromJson(json);
}

@freezed
abstract class SecretDef with _$SecretDef {
  /// [severity]: 1..3, how badly it hurts once published.
  const factory SecretDef({
    required String id,
    required String text,
    required int severity,
    @Default([1]) List<int> tiers,
  }) = _SecretDef;

  factory SecretDef.fromJson(Map<String, dynamic> json) =>
      _$SecretDefFromJson(json);
}

/// A bloc of donors with a shared [agenda] (tag -> -3..3), tier 2 and up.
@freezed
abstract class FactionDef with _$FactionDef {
  const factory FactionDef({
    required String id,
    required String title,
    @Default({}) Map<String, int> agenda,
    @Default([]) List<String> donorIds,
  }) = _FactionDef;

  factory FactionDef.fromJson(Map<String, dynamic> json) =>
      _$FactionDefFromJson(json);
}

/// One of the two tier-3 parties; [agenda] is tag -> -3..3.
@freezed
abstract class PartyDef with _$PartyDef {
  const factory PartyDef({
    required String id,
    required String title,
    @Default({}) Map<String, int> agenda,
  }) = _PartyDef;

  factory PartyDef.fromJson(Map<String, dynamic> json) =>
      _$PartyDefFromJson(json);
}

/// A debate question; [topicTag] is an agenda tag.
@freezed
abstract class DebateQuestion with _$DebateQuestion {
  const factory DebateQuestion({
    required String id,
    required String text,
    required String topicTag,
    @Default([1]) List<int> tiers,
  }) = _DebateQuestion;

  factory DebateQuestion.fromJson(Map<String, dynamic> json) =>
      _$DebateQuestionFromJson(json);
}

@freezed
abstract class CodexEntry with _$CodexEntry {
  /// [trigger] is a `LogKind` name (see [logKindNames]), or
  /// [codexEndingTrigger] and an `EndingTitle` name to unlock at a career
  /// that ends with that title. With [triggerClauseId] set, only a log
  /// entry about that clause (its `data['clauseId']`) unlocks it; with
  /// [triggerTier] set, only a log entry from that tier (1..3).
  /// [sources] are http(s) URLs, at least two.
  const factory CodexEntry({
    required String id,
    required String title,
    required String body,
    required List<String> sources,
    required String trigger,
    String? triggerClauseId,
    int? triggerTier,
    @Default(false) bool reviewed,
  }) = _CodexEntry;

  factory CodexEntry.fromJson(Map<String, dynamic> json) =>
      _$CodexEntryFromJson(json);
}

/// The background every career falls back to: the one open from the
/// start, and the one saves from before backgrounds carry.
const defaultBackgroundId = 'activist';

/// How a background becomes available: [kind] `start` (from the first
/// career), `tier` (once [tier] has been reached) or `title` (once any of
/// [titles], `EndingTitle` names, has been earned).
@freezed
abstract class BackgroundUnlock with _$BackgroundUnlock {
  const factory BackgroundUnlock({
    required String kind,
    int? tier,
    @Default([]) List<String> titles,
  }) = _BackgroundUnlock;

  factory BackgroundUnlock.fromJson(Map<String, dynamic> json) =>
      _$BackgroundUnlockFromJson(json);
}

/// A career background: one perk and one flaw, both in [effects]. [blurb],
/// [perk] and [flaw] are shown on the picker.
@freezed
abstract class BackgroundDef with _$BackgroundDef {
  const factory BackgroundDef({
    required String id,
    required String title,
    required String blurb,
    required String perk,
    required String flaw,
    required BackgroundUnlock unlock,
    @Default(BackgroundEffects()) BackgroundEffects effects,
  }) = _BackgroundDef;

  factory BackgroundDef.fromJson(Map<String, dynamic> json) =>
      _$BackgroundDefFromJson(json);
}

@freezed
abstract class LineBank with _$LineBank {
  /// [lines]: outcomeKey -> templates with {name} {clause} {amount} slots.
  /// [archetypeOverrides]: archetypeId -> outcomeKey -> templates.
  const factory LineBank({
    required Map<String, List<String>> lines,
    @Default({}) Map<String, Map<String, List<String>>> archetypeOverrides,
  }) = _LineBank;

  factory LineBank.fromJson(Map<String, dynamic> json) =>
      _$LineBankFromJson(json);
}

@freezed
abstract class ContentPack with _$ContentPack {
  const ContentPack._();

  const factory ContentPack({
    required List<Archetype> archetypes,
    required List<ClauseDef> clauses,
    required List<BillTemplate> bills,
    required List<EventDef> events,
    required List<DonorDef> donors,
    required List<CampaignDef> campaigns,
    required List<CodexEntry> codex,
    required LineBank lines,
    required Tunables tunables,

    /// Start and target world per tier (1..3).
    required Map<int, ({WorldStats start, WorldStats target})> worlds,
    @Default([]) List<SecretDef> secrets,
    @Default([]) List<FactionDef> factions,
    @Default([]) List<PartyDef> parties,
    @Default([]) List<DebateQuestion> debate,
    @Default([]) List<BackgroundDef> backgrounds,

    /// The places of every tier; empty switches the places feature off.
    @Default([]) List<PlaceDef> places,

    /// Who can pay for the player's bills; empty switches funders off.
    @Default([]) List<FunderDef> funders,

    /// Speakers for character voices.
    @Default(VoiceCast()) VoiceCast voices,

    /// Problems found while loading (unknown/missing tunables keys).
    @Default([]) List<String> loadProblems,
  }) = _ContentPack;

  /// Each pack's clauses by id: bots look clauses up millions of times.
  static final _clausesById = Expando<Map<String, ClauseDef>>();

  ClauseDef clause(String id) {
    final byId = _clausesById[this] ??= {for (final c in clauses) c.id: c};
    return byId[id] ?? (throw StateError('no clause $id'));
  }

  Archetype archetype(String id) => archetypes.firstWhere((a) => a.id == id);
  BillTemplate bill(String id) => bills.firstWhere((b) => b.id == id);
  EventDef event(String id) => events.firstWhere((e) => e.id == id);
  DonorDef donor(String id) => donors.firstWhere((d) => d.id == id);
  CampaignDef campaign(String id) => campaigns.firstWhere((c) => c.id == id);
  CodexEntry codexEntry(String id) => codex.firstWhere((c) => c.id == id);
  SecretDef secret(String id) => secrets.firstWhere((s) => s.id == id);
  FactionDef faction(String id) => factions.firstWhere((f) => f.id == id);
  PartyDef party(String id) => parties.firstWhere((p) => p.id == id);
  BackgroundDef background(String id) =>
      backgrounds.firstWhere((b) => b.id == id);

  PlaceDef place(String id) => places.firstWhere((p) => p.id == id);
  FunderDef funder(String id) => funders.firstWhere((f) => f.id == id);

  WorldStats worldStart(int tier) => worlds[tier]!.start;
  WorldStats worldTarget(int tier) => worlds[tier]!.target;

  // Each tier draws only the content whose `tiers` list holds it.
  List<Archetype> archetypesFor(int tier) => [
    for (final a in archetypes)
      if (a.tiers.contains(tier)) a,
  ];
  List<ClauseDef> clausesFor(int tier) => [
    for (final c in clauses)
      if (c.tiers.contains(tier)) c,
  ];
  List<BillTemplate> billsFor(int tier) => [
    for (final b in bills)
      if (b.tiers.contains(tier)) b,
  ];
  List<EventDef> eventsFor(int tier) => [
    for (final e in events)
      if (e.tiers.contains(tier)) e,
  ];
  List<DonorDef> donorsFor(int tier) => [
    for (final d in donors)
      if (d.tiers.contains(tier)) d,
  ];
  List<CampaignDef> campaignsFor(int tier) => [
    for (final c in campaigns)
      if (c.tiers.contains(tier)) c,
  ];
  List<SecretDef> secretsFor(int tier) => [
    for (final s in secrets)
      if (s.tiers.contains(tier)) s,
  ];
  List<PlaceDef> placesFor(int tier) => [
    for (final p in places)
      if (p.tier == tier) p,
  ];
  List<DebateQuestion> debateFor(int tier) => [
    for (final q in debate)
      if (q.tiers.contains(tier)) q,
  ];
}
