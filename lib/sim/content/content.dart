import 'package:freezed_annotation/freezed_annotation.dart';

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
  'event_news',
];

/// Names of the `LogKind` enum values (Task 4); codex triggers must be one.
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
];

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
  /// [role]: councillor | donor | journalist | rival | chief.
  /// [agenda]: tag -> -3..3. [fears]: voters | donor | secret.
  const factory Archetype({
    required String id,
    required String title,
    required String role,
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
    @Default({}) Map<Stat, double> effects,
    @Default({}) Map<String, int> tags,
    @Default(0) int budgetCost,
    @Default(false) bool isRider,
    String? crisisTag,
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
    required List<String> clausePool,
    @Default(1) int minClauses,
    @Default(5) int maxClauses,
    @Default(50) int publicSupport,
    String? requiresEventTag,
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
    required int amount,
    @Default(false) bool strings,
    @Default(false) bool dirty,
    String? demandTag,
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
    @Default(0) int opinionDelta,
    @Default(0) int billSupportDelta,
  }) = _CampaignDef;

  factory CampaignDef.fromJson(Map<String, dynamic> json) =>
      _$CampaignDefFromJson(json);
}

@freezed
abstract class CodexEntry with _$CodexEntry {
  /// [trigger] is a `LogKind` name (see [logKindNames]).
  const factory CodexEntry({
    required String id,
    required String title,
    required String body,
    required List<String> sources,
    required String trigger,
    @Default(false) bool reviewed,
  }) = _CodexEntry;

  factory CodexEntry.fromJson(Map<String, dynamic> json) =>
      _$CodexEntryFromJson(json);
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
    required WorldStats tier1Start,
    required WorldStats tier1Target,

    /// Speakers for character voices.
    @Default(VoiceCast()) VoiceCast voices,

    /// Problems found while loading (unknown/missing tunables keys).
    @Default([]) List<String> loadProblems,
  }) = _ContentPack;

  ClauseDef clause(String id) => clauses.firstWhere((c) => c.id == id);
  Archetype archetype(String id) => archetypes.firstWhere((a) => a.id == id);
  BillTemplate bill(String id) => bills.firstWhere((b) => b.id == id);
  EventDef event(String id) => events.firstWhere((e) => e.id == id);
  DonorDef donor(String id) => donors.firstWhere((d) => d.id == id);
  CampaignDef campaign(String id) => campaigns.firstWhere((c) => c.id == id);
  CodexEntry codexEntry(String id) => codex.firstWhere((c) => c.id == id);
}
