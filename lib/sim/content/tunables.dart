import 'package:freezed_annotation/freezed_annotation.dart';

part 'tunables.freezed.dart';
part 'tunables.g.dart';

/// Every balance number used by the rules; loaded from tunables.json.
@freezed
abstract class Tunables with _$Tunables {
  const factory Tunables({
    @Default(3) int actionsPerWeek,
    @Default(5) int weeksTier1,
    @Default(6) int maxExchanges,
    @Default(6) int leanPerTagPoint,
    @Default(10) int trustToLeanDivisor,
    @Default(40) int priceMetBonus,
    @Default(25) int favourPromisedLean,
    @Default(50) int favourCalledLean,
    @Default(8) int appealGood,
    @Default(-4) int appealBad,
    @Default(0.3) double appealBackfireChance,
    @Default(5) int rapportTrust,
    @Default(0.6) double voterFearFactor,
    @Default(15) int crisisClauseBonus,
    @Default(40) int strongStep,
    @Default(10) int leanStep,
    @Default(5) int moneySmall,
    @Default(15) int moneyLarge,
    @Default(10) int heatMoneySmall,
    @Default(20) int heatMoneyLarge,
    @Default(5) int heatRider,
    @Default(15) int heatIncorruptibleRefusal,
    @Default(5) int heatDecayPerWeek,
    @Default(0.0) double journalistBase,
    @Default(0.006) double journalistPerHeat,
    @Default(0.6) double journalistMax,
    @Default(20) int journalistHeatFloor,
    @Default(8) int scandalOpinionPerSeverity,
    @Default(20) int scandalHeatRelief,
    @Default(8) int disgraceSeverity,

    /// Extra scandal severity a career weathers per tier above the first:
    /// see [TunablesTiers.disgraceAt].
    @Default(0) int disgraceSeverityPerTier,
    @Default(-40) int brokenPromiseTrust,
    @Default(0.6) double electionOpinionFactor,
    @Default(2) int electionMoneyDivisor,

    /// Most vote share campaign money can buy, per tier (index 0 is tier 1).
    @Default([10, 10, 10]) List<int> electionMoneyCaps,
    @Default(3) int endorsementPoints,
    @Default(4) int scandalElectionPenalty,

    /// What a story costs in opinion and at the election, as a share of the
    /// full price, when the player already had one this term.
    @Default(1.0) double scandalRepeat,
    @Default(50) int populistJobsBelow,
    @Default(60) int populistCostAbove,
    @Default(6) int populistPenalty,
    @Default(3) int electionNoise,
    @Default(30) int endorsementTrust,
    @Default(5) int startMoney,
    @Default(50) int startOpinion,
    @Default(-30) int incorruptibleRefusalTrust,
    @Default(10) int moneyLargeLean,
    @Default(-5) int brokenDonorPromiseOpinion,
    @Default(10) int dirtyDonationHeat,
    @Default(-15) int scandalIncorruptibleTrust,
    @Default(2) int dirtyDonationSeverity,
    @Default(4) int billPassedOpinion,
    @Default(4) int billFailedOpinion,
    @Default(0.5) double campaignRepeatDecay,

    // Tiers and scoring.
    @Default(6) int weeksTier2,
    @Default(7) int weeksTier3,
    @Default(0.25) double carryFactor,
    @Default(60) int careerWinScore,
    @Default(2) int cleanEvidenceMax,

    /// Favours still owed to the player that make a completed career below
    /// the win a kingmaker's.
    @Default(2) int kingmakerFavours,
    @Default(5) int promotionMoney,
    @Default(0.5) double promotionOpinionBlend,

    /// Old councillors who may come back as the next tier's donors.
    @Default(2) int maxReturningDonors,

    /// Donors drawn from a tier's pool into each career, at its start and
    /// at each promotion.
    @Default(6) int donorsPerTier,

    // Dig.
    @Default(0.35) double digBaseChance,
    @Default(0.04) double digPerMoney,
    @Default(0.1) double digTierPenalty,
    @Default(0.15) double digTieBonus,
    @Default(0.85) double digMaxChance,

    // Leak.
    @Default([0, 5, 10]) List<int> digSpends,
    @Default(30) int digTieTrust,
    @Default(-30) int leakTrust,
    @Default(2) int leakOpinion,

    // Threat.
    @Default(60) int threatLean,
    @Default(-50) int threatTrust,
    @Default(3) int threatSeverity,
    @Default(0.25) double threatLeakChance,

    // Bury.
    @Default(15) int buryTrust,

    /// Extra trust lost, on top of `leakTrust`, by someone whose secret the
    /// player promised to bury and then leaked or fed to the press.
    @Default(-30) int betrayalTrust,

    // Feeding dirt: the journalist's trust gain.
    @Default(10) int dirtJournalistTrust,

    // Journalist.
    @Default(0.004) double journalistTrustFactor,

    /// Journalist base chance per tier (index 0 is tier 1).
    @Default([0.0, 0.05, 0.1]) List<double> journalistTierBase,
    @Default(0.5) double factionTieChance,
    @Default(20) int payJournalistCost,
    @Default(3) int payJournalistSeverity,
    @Default(0.15) double rivalDigChance,
    @Default(0.25) double leakedChanceBonus,

    // Rival.
    @Default(3) int rivalDestroySeverity,

    // Draft.
    @Default(1) int draftActionCost,

    // Places: the lean a sited clause gives its place's councillor by clout
    // (per size point), the mood a size point moves, the turnout by clout, and
    // the election points a place's mood is worth. A burden at a clout 3
    // place costs this much public opinion.
    @Default([5, 8, 10]) List<int> siteLeanByClout,
    @Default(15) int siteMoodPerSize,
    @Default([0.4, 0.7, 1.0]) List<double> siteTurnout,
    @Default(0.3) double siteElectionFactor,
    @Default(3) int siteCourierOpinion,

    // Places: pollution's harm to air and water is size x the burden before
    // x this. Evidence needs this much burden already. Each week-end a
    // place given a burden this term, with mood at or below [organiseMood],
    // organises with this chance, and the player loses [organiseOpinion]
    // public opinion.
    @Default(0.5) double siteHarmFactor,
    @Default(2) int siteEvidenceBurden,
    @Default(0.15) double organiseChance,
    @Default(-30) int organiseMood,
    @Default(3) int organiseOpinion,

    // Public budget: the pot gains [potPerWeek] a week and holds at most
    // [potMax]. A funder that cuts donors leaves them giving [donorCut]
    // less. A corporate deal leaves evidence of [dealSeverity] and [dealHeat]
    // heat. While that evidence is the Courier's best story it publishes it
    // with at least [dealPublishChance] a week, however cool the heat and
    // however friendly the press.
    @Default(4) int potPerWeek,
    @Default(12) int potMax,
    @Default(1 / 3) double donorCut,
    @Default(2) int dealSeverity,
    @Default(10) int dealHeat,
    @Default(0.0) double dealPublishChance,

    // Factions and whip.
    @Default(0.3) double allyShare,
    @Default(5) int factionFundTrust,
    @Default(-10) int factionBrokenTrust,
    @Default(30) int whipLean,
    @Default(5) int defyWhipMoney,
    @Default(-20) int defyWhipLoyalty,
    @Default(40) int partyEndorseLoyaltyMin,
    @Default(60) int partyLoyaltyStart,
    @Default(0.1) double partyLoyaltyElectionFactor,

    // Media.
    @Default(30) int mediaFriendlyTrust,
    @Default(1.5) double mediaCampaignBoost,
    @Default(-1) int mediaHostileOpinion,
    // Trust a baron gains when their price is met.
    @Default(20) int mediaPriceTrust,

    // Debate.
    @Default(3) int debateQuestions,
    @Default(0.2) double debateFactor,

    /// Attack: with dirt on the rival, without, and when your own scandals
    /// outnumber theirs.
    @Default(20) int debateAttackStrong,
    @Default(-3) int debateAttackWeak,
    @Default(-15) int debateAttackBackfire,

    /// Defend record: per player bill passed this tier, per point of the
    /// last tier score, less a base.
    @Default(5) int debateDefendPerBill,
    @Default(0.15) double debateDefendPerScore,
    @Default(8) int debateDefendBase,
    @Default(15) int debatePromiseGood,
    @Default(-3) int debatePromiseWeak,

    /// Evade: safe, unless a scandal of yours broke this tier.
    @Default(3) int debateEvade,
    @Default(-8) int debateEvadeScandal,
    @Default(15) int debateAppealGood,
    @Default(-3) int debateAppealWeak,
  }) = _Tunables;

  factory Tunables.fromJson(Map<String, dynamic> json) =>
      _$TunablesFromJson(json);
}

extension TunablesTiers on Tunables {
  /// Total severity of the player's published scandals that ends a career
  /// at [tier] (1..3).
  int disgraceAt(int tier) =>
      disgraceSeverity + (tier - 1) * disgraceSeverityPerTier;

  /// Weeks in a term at [tier] (1..3).
  int weeksFor(int tier) => switch (tier) {
    1 => weeksTier1,
    2 => weeksTier2,
    3 => weeksTier3,
    _ => throw ArgumentError.value(tier, 'tier', 'must be 1..3'),
  };
}
