import 'package:freezed_annotation/freezed_annotation.dart';

import '../content/content.dart';
import 'move.dart';
import 'world.dart';

part 'career.freezed.dart';
part 'career.g.dart';

/// `promotion` follows an election won at tier 1 or 2; `debate` comes
/// between the last week of tier 3 and its election.
enum WeekPhase {
  briefing,
  actions,
  meeting,
  vote,
  recap,
  election,
  promotion,
  debate,
  ended,
}

/// `promoted` ended M1 careers at tier 1; it is kept so their saves still
/// load, but is never produced again. A won tier-3 election is `completed`.
enum Ending { promoted, votedOut, disgraced, completed }

/// Names must match `logKindNames` in content.dart.
enum LogKind {
  billPassed,
  billFailed,
  riderAdded,
  clauseCut,
  favourPromised,
  favourCalledIn,
  favourBroken,
  moneyOffered,
  moneyRefused,
  donorStrings,
  dirtyDonation,
  wentPublic,
  scandalPublished,
  crisis,
  electionWon,
  electionLost,
  disgraced,
  dug,
  digFailed,
  secretLeaked,
  rivalDestroyed,
  threatened,
  secretBuried,
  dirtFed,
  paidJournalist,
  rivalDug,
  drafted,
  defiedWhip,
  papersDrift,
  debateHeld,
  sited,
  placeOrganised,
  taxed,
  corporateDeal,
}

@freezed
abstract class SimCharacter with _$SimCharacter {
  const factory SimCharacter({
    required String id,
    required String archetypeId,
    required String name,
    required String bio,
    required String role,
    @Default({}) Map<String, int> agenda,
    required PriceDef price,
    required String fear,
    @Default(false) bool incorruptible,
    @Default(0) int trust,
    @Default(3) int patienceMax,

    /// The `DonorDef` id for donor characters.
    String? donorId,

    /// "f" or "m": the voice the name was written for. Null in careers
    /// saved before voices.
    String? voice,

    /// The `SecretDef` id of the dirt they carry, if any.
    String? secretId,

    /// The `PartyDef` id of a tier-3 councillor.
    String? partyId,

    /// The `FactionDef` id they are tied to (donors and tier-2+ councillors).
    String? factionId,

    /// The `PlaceDef` id a councillor represents (null for everyone else,
    /// and when the career has no places).
    String? placeId,
  }) = _SimCharacter;

  factory SimCharacter.fromJson(Map<String, dynamic> json) =>
      _$SimCharacterFromJson(json);
}

@freezed
abstract class Bill with _$Bill {
  const factory Bill({
    required String id,
    required String templateId,
    required String title,
    required String sponsor,
    required List<String> clauseIds,
    @Default([]) List<String> riderClauseIds,
    required int publicSupport,

    /// charId -> accumulated meeting shift this week.
    @Default({}) Map<String, int> leanShift,
    @Default({}) Set<String> priceMetFor,

    /// The party whip on the bill (yes | no | free), from the template at
    /// tier 3; null below tier 3.
    String? whip,

    /// The place the player chose for the bill's sited clause, if any. Stale
    /// when that clause has been cut: nothing reads it then.
    String? sitePlaceId,

    /// Who the player chose to pay for the bill: a `FunderDef` id, or
    /// `deal:` and a donor's id. Null for nobody.
    String? funderId,
  }) = _Bill;

  factory Bill.fromJson(Map<String, dynamic> json) => _$BillFromJson(json);
}

@freezed
abstract class Iou with _$Iou {
  const factory Iou({
    required String id,
    required String creditorId,

    /// 'player' or a character id.
    required String debtorId,
    String? demandTag,
    @Default(false) bool calledIn,
  }) = _Iou;

  factory Iou.fromJson(Map<String, dynamic> json) => _$IouFromJson(json);
}

@freezed
abstract class Evidence with _$Evidence {
  const factory Evidence({
    required String id,

    /// A `LogKind` name.
    required String kind,
    String? characterId,

    /// 1..3
    required int severity,
    required int week,
    @Default(false) bool published,

    /// The tier the deal was made at; with [week] it names the moment.
    @Default(1) int tier,

    /// Already in someone's hands: the journalist ignores the heat floor
    /// for it (Task 5).
    @Default(false) bool leaked,

    /// Paid away: never published.
    @Default(false) bool buried,
  }) = _Evidence;

  factory Evidence.fromJson(Map<String, dynamic> json) =>
      _$EvidenceFromJson(json);
}

@freezed
abstract class Scandal with _$Scandal {
  const factory Scandal({
    required String evidenceId,
    required int severity,
    required int week,

    /// The tier it broke at; only this tier's scandals weigh on its election.
    @Default(1) int tier,

    /// Whose scandal it is: a character id, or null for the player's own.
    /// Only the player's count toward disgrace and the election.
    String? subjectId,
  }) = _Scandal;

  factory Scandal.fromJson(Map<String, dynamic> json) =>
      _$ScandalFromJson(json);
}

@freezed
abstract class Resources with _$Resources {
  const factory Resources({
    required int money,
    required int publicOpinion,
    @Default(0) int heat,
  }) = _Resources;

  factory Resources.fromJson(Map<String, dynamic> json) =>
      _$ResourcesFromJson(json);
}

/// What a place has had done to it this tier, and how it feels about the
/// player.
@freezed
abstract class PlaceState with _$PlaceState {
  const factory PlaceState({
    /// What has been dumped there, 0..5.
    @Default(0) int burden,

    /// How the place feels toward the player, -100..100.
    @Default(0) int mood,
    @Default(false) bool organised,

    /// Given pollution or an eyesore this term.
    @Default(false) bool burdened,
  }) = _PlaceState;

  factory PlaceState.fromJson(Map<String, dynamic> json) =>
      _$PlaceStateFromJson(json);
}

@freezed
abstract class Knowledge with _$Knowledge {
  const factory Knowledge({
    @Default(false) bool priceKnown,
    @Default(false) bool fearKnown,

    /// -1 = never.
    @Default(-1) int leanKnownWeek,
    @Default(false) bool secretKnown,

    /// The player has offered to keep their secret quiet (once only).
    @Default(false) bool secretBuried,
  }) = _Knowledge;

  factory Knowledge.fromJson(Map<String, dynamic> json) =>
      _$KnowledgeFromJson(json);
}

@freezed
abstract class Exchange with _$Exchange {
  const factory Exchange({
    required Move move,
    required String outcomeKey,
    required String line,
    @Default({}) Map<String, int> deltas,
  }) = _Exchange;

  factory Exchange.fromJson(Map<String, dynamic> json) =>
      _$ExchangeFromJson(json);
}

@freezed
abstract class MeetingState with _$MeetingState {
  const factory MeetingState({
    required String characterId,

    /// This meeting's number in the career, from 0: tells apart meetings
    /// with the same character in one week.
    @Default(0) int ordinal,
    @Default(0) int exchanges,
    required int patience,
    @Default([]) List<Exchange> transcript,
    @Default(false) bool probedOnce,
    @Default({}) Set<String> movesUsed,
  }) = _MeetingState;

  factory MeetingState.fromJson(Map<String, dynamic> json) =>
      _$MeetingStateFromJson(json);
}

@freezed
abstract class LogEntry with _$LogEntry {
  const factory LogEntry({
    required LogKind kind,
    required int week,
    String? characterId,
    String? billId,
    @Default({}) Map<String, Object?> data,

    /// The tier it happened at; weeks restart at 1 each tier.
    @Default(1) int tier,
  }) = _LogEntry;

  factory LogEntry.fromJson(Map<String, dynamic> json) =>
      _$LogEntryFromJson(json);
}

/// How the player answers a debate question.
enum DebateMove { attack, defendRecord, promise, evade, appeal }

/// One answered debate question: [outcomeKey] names its lines
/// (`debate_<move>_good` or `_bad`), [delta] is what it did to the meter.
@freezed
abstract class DebateTurn with _$DebateTurn {
  const factory DebateTurn({
    required String questionId,
    required DebateMove move,
    required String outcomeKey,
    required int delta,
  }) = _DebateTurn;

  factory DebateTurn.fromJson(Map<String, dynamic> json) =>
      _$DebateTurnFromJson(json);
}

/// The tier-3 debate: [questionIds] in the order asked, [index] the next
/// one, and the audience [meter] (-100..100) that feeds the election.
@freezed
abstract class DebateState with _$DebateState {
  const factory DebateState({
    required List<String> questionIds,
    @Default(0) int index,
    @Default(0) int meter,
    @Default([]) List<DebateTurn> turns,
  }) = _DebateState;

  factory DebateState.fromJson(Map<String, dynamic> json) =>
      _$DebateStateFromJson(json);
}

/// What a background changes. Start money and opinion apply once, when the
/// career is generated; each trust value applies to a character of that
/// kind when they first enter the career (councillors are the chamber
/// minus the rival). The rest are read by the rules through `effectsOf`.
@freezed
abstract class BackgroundEffects with _$BackgroundEffects {
  const factory BackgroundEffects({
    @Default(0) int startMoney,
    @Default(0) int startOpinion,
    @Default(0) int donorTrust,
    @Default(0) int journalistTrust,
    @Default(0) int rivalTrust,
    @Default(0) int councillorTrust,

    /// Added to the dig chance (before its cap).
    @Default(0) double digChance,

    /// Added to every campaign's opinion gain.
    @Default(0) int goPublicOpinion,

    /// Added to the journalist's weekly publish chance.
    @Default(0) double publishChance,
  }) = _BackgroundEffects;

  factory BackgroundEffects.fromJson(Map<String, dynamic> json) =>
      _$BackgroundEffectsFromJson(json);
}

extension PlayerScandals on CareerState {
  /// The scandals that are the player's own (not leaked dirt on others).
  List<Scandal> get playerScandals => [
    for (final x in scandals)
      if (x.subjectId == null) x,
  ];
}

@freezed
abstract class CareerState with _$CareerState {
  const factory CareerState({
    @Default(1) int schemaVersion,
    required int seed,
    required int rngState,
    @Default(1) int tier,
    required int week,
    required WeekPhase phase,
    required int actionsLeft,
    required String backgroundId,
    required List<SimCharacter> characters,
    required String playerId,
    required String rivalId,
    required String chiefId,
    required String journalistId,

    /// One slot kind per week: 'player' | 'rival' | 'crisisOrPlayer'.
    required List<String> billSchedule,
    Bill? currentBill,
    @Default([]) List<Bill> passedBills,
    @Default([]) List<Bill> failedBills,
    required WorldStats worldStart,
    required WorldStats world,
    required WorldStats worldTarget,
    required Resources resources,
    @Default([]) List<Iou> ious,
    @Default([]) List<Evidence> evidence,
    @Default([]) List<Scandal> scandals,
    @Default({}) Set<String> endorsements,
    @Default({}) Map<String, Knowledge> knowledge,

    /// Place id -> state, this tier's places only. Empty means the places
    /// feature is off for the career.
    @Default({}) Map<String, PlaceState> places,

    /// Public money the player's bills draw on. Null means the public
    /// budget is off for the career.
    int? pot,
    MeetingState? meeting,

    /// Meetings opened so far this career; the next meeting's ordinal.
    @Default(0) int meetingsStarted,

    /// The most recent meeting that ended, with its closing exchange.
    MeetingState? lastMeeting,
    String? currentEventId,
    String? crisisTag,

    /// Events already drawn this career; never drawn again.
    @Default([]) List<String> seenEventIds,
    Map<String, bool>? playerVote,

    /// Donor ids already fundraised from; each donor gives once per career.
    @Default({}) Set<String> donorsTapped,

    /// campaignId -> times run this career; repeats gain less opinion.
    @Default({}) Map<String, int> campaignUses,
    @Default([]) List<LogEntry> log,
    Ending? ending,
    double? finalScore,
    @Default([]) List<String> codexUnlocked,

    /// World-fixed score of each tier whose election was won, in order.
    @Default([]) List<double> tierScores,

    /// The player's standing with their party (tier 3).
    @Default(60) int partyLoyalty,

    /// The player's party, drawn at promotion to tier 3.
    String? playerPartyId,

    /// The player's party backs them: granted at promotion to tier 3, lost
    /// when [partyLoyalty] falls under `partyEndorseLoyaltyMin`. Counts as
    /// one endorsement at the election.
    @Default(false) bool partyEndorsed,

    /// The rival was ruined and does not climb with the player.
    @Default(false) bool rivalDestroyed,

    /// Characters who left a chamber, in the order they left.
    @Default([]) List<String> retiredIds,

    /// Characters whose secret is already published, so each leaks once.
    @Default({}) Set<String> leakedCharacterIds,

    /// The tier-3 debate, drawn after the last week of tier 3.
    DebateState? debate,
  }) = _CareerState;

  factory CareerState.fromJson(Map<String, dynamic> json) =>
      _$CareerStateFromJson(json);
}
