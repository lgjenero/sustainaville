// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tunables.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Tunables {

 int get actionsPerWeek; int get weeksTier1; int get maxExchanges; int get leanPerTagPoint; int get trustToLeanDivisor; int get priceMetBonus; int get favourPromisedLean; int get favourCalledLean; int get appealGood; int get appealBad; double get appealBackfireChance; int get rapportTrust; double get voterFearFactor; int get crisisClauseBonus; int get strongStep; int get leanStep; int get moneySmall; int get moneyLarge; int get heatMoneySmall; int get heatMoneyLarge; int get heatRider; int get heatIncorruptibleRefusal; int get heatDecayPerWeek; double get journalistBase; double get journalistPerHeat; double get journalistMax; int get journalistHeatFloor; int get scandalOpinionPerSeverity; int get scandalHeatRelief; int get disgraceSeverity;/// Extra scandal severity a career weathers per tier above the first:
/// see [TunablesTiers.disgraceAt].
 int get disgraceSeverityPerTier; int get brokenPromiseTrust; double get electionOpinionFactor; int get electionMoneyDivisor;/// Most vote share campaign money can buy, per tier (index 0 is tier 1).
 List<int> get electionMoneyCaps; int get endorsementPoints; int get scandalElectionPenalty;/// What a story costs in opinion and at the election, as a share of the
/// full price, when the player already had one this term.
 double get scandalRepeat; int get populistJobsBelow; int get populistCostAbove; int get populistPenalty; int get electionNoise; int get endorsementTrust; int get startMoney; int get startOpinion; int get incorruptibleRefusalTrust; int get moneyLargeLean; int get brokenDonorPromiseOpinion; int get dirtyDonationHeat; int get scandalIncorruptibleTrust; int get dirtyDonationSeverity; int get billPassedOpinion; int get billFailedOpinion; double get campaignRepeatDecay; int get weeksTier2; int get weeksTier3; double get carryFactor; int get careerWinScore; int get cleanEvidenceMax;/// Favours still owed to the player that make a completed career below
/// the win a kingmaker's.
 int get kingmakerFavours; int get promotionMoney; double get promotionOpinionBlend;/// Old councillors who may come back as the next tier's donors.
 int get maxReturningDonors;/// Donors drawn from a tier's pool into each career, at its start and
/// at each promotion.
 int get donorsPerTier; double get digBaseChance; double get digPerMoney; double get digTierPenalty; double get digTieBonus; double get digMaxChance; List<int> get digSpends; int get digTieTrust; int get leakTrust; int get leakOpinion; int get threatLean; int get threatTrust; int get threatSeverity; double get threatLeakChance; int get buryTrust;/// Extra trust lost, on top of `leakTrust`, by someone whose secret the
/// player promised to bury and then leaked or fed to the press.
 int get betrayalTrust; int get dirtJournalistTrust; double get journalistTrustFactor;/// Journalist base chance per tier (index 0 is tier 1).
 List<double> get journalistTierBase; double get factionTieChance; int get payJournalistCost; int get payJournalistSeverity; double get rivalDigChance; double get leakedChanceBonus; int get rivalDestroySeverity; int get draftActionCost; List<int> get siteLeanByClout; int get siteMoodPerSize; List<double> get siteTurnout; double get siteElectionFactor; int get siteCourierOpinion; double get siteHarmFactor; int get siteEvidenceBurden; double get organiseChance; int get organiseMood; int get organiseOpinion; int get potPerWeek; int get potMax; double get donorCut; int get dealSeverity; int get dealHeat; double get dealPublishChance; double get allyShare; int get factionFundTrust; int get factionBrokenTrust; int get whipLean; int get defyWhipMoney; int get defyWhipLoyalty; int get partyEndorseLoyaltyMin; int get partyLoyaltyStart; double get partyLoyaltyElectionFactor; int get mediaFriendlyTrust; double get mediaCampaignBoost; int get mediaHostileOpinion; int get mediaPriceTrust; int get debateQuestions; double get debateFactor;/// Attack: with dirt on the rival, without, and when your own scandals
/// outnumber theirs.
 int get debateAttackStrong; int get debateAttackWeak; int get debateAttackBackfire;/// Defend record: per player bill passed this tier, per point of the
/// last tier score, less a base.
 int get debateDefendPerBill; double get debateDefendPerScore; int get debateDefendBase; int get debatePromiseGood; int get debatePromiseWeak;/// Evade: safe, unless a scandal of yours broke this tier.
 int get debateEvade; int get debateEvadeScandal; int get debateAppealGood; int get debateAppealWeak;
/// Create a copy of Tunables
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TunablesCopyWith<Tunables> get copyWith => _$TunablesCopyWithImpl<Tunables>(this as Tunables, _$identity);

  /// Serializes this Tunables to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Tunables;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Tunables&&(identical(other.actionsPerWeek, _this.actionsPerWeek) || other.actionsPerWeek == _this.actionsPerWeek)&&(identical(other.weeksTier1, _this.weeksTier1) || other.weeksTier1 == _this.weeksTier1)&&(identical(other.maxExchanges, _this.maxExchanges) || other.maxExchanges == _this.maxExchanges)&&(identical(other.leanPerTagPoint, _this.leanPerTagPoint) || other.leanPerTagPoint == _this.leanPerTagPoint)&&(identical(other.trustToLeanDivisor, _this.trustToLeanDivisor) || other.trustToLeanDivisor == _this.trustToLeanDivisor)&&(identical(other.priceMetBonus, _this.priceMetBonus) || other.priceMetBonus == _this.priceMetBonus)&&(identical(other.favourPromisedLean, _this.favourPromisedLean) || other.favourPromisedLean == _this.favourPromisedLean)&&(identical(other.favourCalledLean, _this.favourCalledLean) || other.favourCalledLean == _this.favourCalledLean)&&(identical(other.appealGood, _this.appealGood) || other.appealGood == _this.appealGood)&&(identical(other.appealBad, _this.appealBad) || other.appealBad == _this.appealBad)&&(identical(other.appealBackfireChance, _this.appealBackfireChance) || other.appealBackfireChance == _this.appealBackfireChance)&&(identical(other.rapportTrust, _this.rapportTrust) || other.rapportTrust == _this.rapportTrust)&&(identical(other.voterFearFactor, _this.voterFearFactor) || other.voterFearFactor == _this.voterFearFactor)&&(identical(other.crisisClauseBonus, _this.crisisClauseBonus) || other.crisisClauseBonus == _this.crisisClauseBonus)&&(identical(other.strongStep, _this.strongStep) || other.strongStep == _this.strongStep)&&(identical(other.leanStep, _this.leanStep) || other.leanStep == _this.leanStep)&&(identical(other.moneySmall, _this.moneySmall) || other.moneySmall == _this.moneySmall)&&(identical(other.moneyLarge, _this.moneyLarge) || other.moneyLarge == _this.moneyLarge)&&(identical(other.heatMoneySmall, _this.heatMoneySmall) || other.heatMoneySmall == _this.heatMoneySmall)&&(identical(other.heatMoneyLarge, _this.heatMoneyLarge) || other.heatMoneyLarge == _this.heatMoneyLarge)&&(identical(other.heatRider, _this.heatRider) || other.heatRider == _this.heatRider)&&(identical(other.heatIncorruptibleRefusal, _this.heatIncorruptibleRefusal) || other.heatIncorruptibleRefusal == _this.heatIncorruptibleRefusal)&&(identical(other.heatDecayPerWeek, _this.heatDecayPerWeek) || other.heatDecayPerWeek == _this.heatDecayPerWeek)&&(identical(other.journalistBase, _this.journalistBase) || other.journalistBase == _this.journalistBase)&&(identical(other.journalistPerHeat, _this.journalistPerHeat) || other.journalistPerHeat == _this.journalistPerHeat)&&(identical(other.journalistMax, _this.journalistMax) || other.journalistMax == _this.journalistMax)&&(identical(other.journalistHeatFloor, _this.journalistHeatFloor) || other.journalistHeatFloor == _this.journalistHeatFloor)&&(identical(other.scandalOpinionPerSeverity, _this.scandalOpinionPerSeverity) || other.scandalOpinionPerSeverity == _this.scandalOpinionPerSeverity)&&(identical(other.scandalHeatRelief, _this.scandalHeatRelief) || other.scandalHeatRelief == _this.scandalHeatRelief)&&(identical(other.disgraceSeverity, _this.disgraceSeverity) || other.disgraceSeverity == _this.disgraceSeverity)&&(identical(other.disgraceSeverityPerTier, _this.disgraceSeverityPerTier) || other.disgraceSeverityPerTier == _this.disgraceSeverityPerTier)&&(identical(other.brokenPromiseTrust, _this.brokenPromiseTrust) || other.brokenPromiseTrust == _this.brokenPromiseTrust)&&(identical(other.electionOpinionFactor, _this.electionOpinionFactor) || other.electionOpinionFactor == _this.electionOpinionFactor)&&(identical(other.electionMoneyDivisor, _this.electionMoneyDivisor) || other.electionMoneyDivisor == _this.electionMoneyDivisor)&&const DeepCollectionEquality().equals(other.electionMoneyCaps, _this.electionMoneyCaps)&&(identical(other.endorsementPoints, _this.endorsementPoints) || other.endorsementPoints == _this.endorsementPoints)&&(identical(other.scandalElectionPenalty, _this.scandalElectionPenalty) || other.scandalElectionPenalty == _this.scandalElectionPenalty)&&(identical(other.scandalRepeat, _this.scandalRepeat) || other.scandalRepeat == _this.scandalRepeat)&&(identical(other.populistJobsBelow, _this.populistJobsBelow) || other.populistJobsBelow == _this.populistJobsBelow)&&(identical(other.populistCostAbove, _this.populistCostAbove) || other.populistCostAbove == _this.populistCostAbove)&&(identical(other.populistPenalty, _this.populistPenalty) || other.populistPenalty == _this.populistPenalty)&&(identical(other.electionNoise, _this.electionNoise) || other.electionNoise == _this.electionNoise)&&(identical(other.endorsementTrust, _this.endorsementTrust) || other.endorsementTrust == _this.endorsementTrust)&&(identical(other.startMoney, _this.startMoney) || other.startMoney == _this.startMoney)&&(identical(other.startOpinion, _this.startOpinion) || other.startOpinion == _this.startOpinion)&&(identical(other.incorruptibleRefusalTrust, _this.incorruptibleRefusalTrust) || other.incorruptibleRefusalTrust == _this.incorruptibleRefusalTrust)&&(identical(other.moneyLargeLean, _this.moneyLargeLean) || other.moneyLargeLean == _this.moneyLargeLean)&&(identical(other.brokenDonorPromiseOpinion, _this.brokenDonorPromiseOpinion) || other.brokenDonorPromiseOpinion == _this.brokenDonorPromiseOpinion)&&(identical(other.dirtyDonationHeat, _this.dirtyDonationHeat) || other.dirtyDonationHeat == _this.dirtyDonationHeat)&&(identical(other.scandalIncorruptibleTrust, _this.scandalIncorruptibleTrust) || other.scandalIncorruptibleTrust == _this.scandalIncorruptibleTrust)&&(identical(other.dirtyDonationSeverity, _this.dirtyDonationSeverity) || other.dirtyDonationSeverity == _this.dirtyDonationSeverity)&&(identical(other.billPassedOpinion, _this.billPassedOpinion) || other.billPassedOpinion == _this.billPassedOpinion)&&(identical(other.billFailedOpinion, _this.billFailedOpinion) || other.billFailedOpinion == _this.billFailedOpinion)&&(identical(other.campaignRepeatDecay, _this.campaignRepeatDecay) || other.campaignRepeatDecay == _this.campaignRepeatDecay)&&(identical(other.weeksTier2, _this.weeksTier2) || other.weeksTier2 == _this.weeksTier2)&&(identical(other.weeksTier3, _this.weeksTier3) || other.weeksTier3 == _this.weeksTier3)&&(identical(other.carryFactor, _this.carryFactor) || other.carryFactor == _this.carryFactor)&&(identical(other.careerWinScore, _this.careerWinScore) || other.careerWinScore == _this.careerWinScore)&&(identical(other.cleanEvidenceMax, _this.cleanEvidenceMax) || other.cleanEvidenceMax == _this.cleanEvidenceMax)&&(identical(other.kingmakerFavours, _this.kingmakerFavours) || other.kingmakerFavours == _this.kingmakerFavours)&&(identical(other.promotionMoney, _this.promotionMoney) || other.promotionMoney == _this.promotionMoney)&&(identical(other.promotionOpinionBlend, _this.promotionOpinionBlend) || other.promotionOpinionBlend == _this.promotionOpinionBlend)&&(identical(other.maxReturningDonors, _this.maxReturningDonors) || other.maxReturningDonors == _this.maxReturningDonors)&&(identical(other.donorsPerTier, _this.donorsPerTier) || other.donorsPerTier == _this.donorsPerTier)&&(identical(other.digBaseChance, _this.digBaseChance) || other.digBaseChance == _this.digBaseChance)&&(identical(other.digPerMoney, _this.digPerMoney) || other.digPerMoney == _this.digPerMoney)&&(identical(other.digTierPenalty, _this.digTierPenalty) || other.digTierPenalty == _this.digTierPenalty)&&(identical(other.digTieBonus, _this.digTieBonus) || other.digTieBonus == _this.digTieBonus)&&(identical(other.digMaxChance, _this.digMaxChance) || other.digMaxChance == _this.digMaxChance)&&const DeepCollectionEquality().equals(other.digSpends, _this.digSpends)&&(identical(other.digTieTrust, _this.digTieTrust) || other.digTieTrust == _this.digTieTrust)&&(identical(other.leakTrust, _this.leakTrust) || other.leakTrust == _this.leakTrust)&&(identical(other.leakOpinion, _this.leakOpinion) || other.leakOpinion == _this.leakOpinion)&&(identical(other.threatLean, _this.threatLean) || other.threatLean == _this.threatLean)&&(identical(other.threatTrust, _this.threatTrust) || other.threatTrust == _this.threatTrust)&&(identical(other.threatSeverity, _this.threatSeverity) || other.threatSeverity == _this.threatSeverity)&&(identical(other.threatLeakChance, _this.threatLeakChance) || other.threatLeakChance == _this.threatLeakChance)&&(identical(other.buryTrust, _this.buryTrust) || other.buryTrust == _this.buryTrust)&&(identical(other.betrayalTrust, _this.betrayalTrust) || other.betrayalTrust == _this.betrayalTrust)&&(identical(other.dirtJournalistTrust, _this.dirtJournalistTrust) || other.dirtJournalistTrust == _this.dirtJournalistTrust)&&(identical(other.journalistTrustFactor, _this.journalistTrustFactor) || other.journalistTrustFactor == _this.journalistTrustFactor)&&const DeepCollectionEquality().equals(other.journalistTierBase, _this.journalistTierBase)&&(identical(other.factionTieChance, _this.factionTieChance) || other.factionTieChance == _this.factionTieChance)&&(identical(other.payJournalistCost, _this.payJournalistCost) || other.payJournalistCost == _this.payJournalistCost)&&(identical(other.payJournalistSeverity, _this.payJournalistSeverity) || other.payJournalistSeverity == _this.payJournalistSeverity)&&(identical(other.rivalDigChance, _this.rivalDigChance) || other.rivalDigChance == _this.rivalDigChance)&&(identical(other.leakedChanceBonus, _this.leakedChanceBonus) || other.leakedChanceBonus == _this.leakedChanceBonus)&&(identical(other.rivalDestroySeverity, _this.rivalDestroySeverity) || other.rivalDestroySeverity == _this.rivalDestroySeverity)&&(identical(other.draftActionCost, _this.draftActionCost) || other.draftActionCost == _this.draftActionCost)&&const DeepCollectionEquality().equals(other.siteLeanByClout, _this.siteLeanByClout)&&(identical(other.siteMoodPerSize, _this.siteMoodPerSize) || other.siteMoodPerSize == _this.siteMoodPerSize)&&const DeepCollectionEquality().equals(other.siteTurnout, _this.siteTurnout)&&(identical(other.siteElectionFactor, _this.siteElectionFactor) || other.siteElectionFactor == _this.siteElectionFactor)&&(identical(other.siteCourierOpinion, _this.siteCourierOpinion) || other.siteCourierOpinion == _this.siteCourierOpinion)&&(identical(other.siteHarmFactor, _this.siteHarmFactor) || other.siteHarmFactor == _this.siteHarmFactor)&&(identical(other.siteEvidenceBurden, _this.siteEvidenceBurden) || other.siteEvidenceBurden == _this.siteEvidenceBurden)&&(identical(other.organiseChance, _this.organiseChance) || other.organiseChance == _this.organiseChance)&&(identical(other.organiseMood, _this.organiseMood) || other.organiseMood == _this.organiseMood)&&(identical(other.organiseOpinion, _this.organiseOpinion) || other.organiseOpinion == _this.organiseOpinion)&&(identical(other.potPerWeek, _this.potPerWeek) || other.potPerWeek == _this.potPerWeek)&&(identical(other.potMax, _this.potMax) || other.potMax == _this.potMax)&&(identical(other.donorCut, _this.donorCut) || other.donorCut == _this.donorCut)&&(identical(other.dealSeverity, _this.dealSeverity) || other.dealSeverity == _this.dealSeverity)&&(identical(other.dealHeat, _this.dealHeat) || other.dealHeat == _this.dealHeat)&&(identical(other.dealPublishChance, _this.dealPublishChance) || other.dealPublishChance == _this.dealPublishChance)&&(identical(other.allyShare, _this.allyShare) || other.allyShare == _this.allyShare)&&(identical(other.factionFundTrust, _this.factionFundTrust) || other.factionFundTrust == _this.factionFundTrust)&&(identical(other.factionBrokenTrust, _this.factionBrokenTrust) || other.factionBrokenTrust == _this.factionBrokenTrust)&&(identical(other.whipLean, _this.whipLean) || other.whipLean == _this.whipLean)&&(identical(other.defyWhipMoney, _this.defyWhipMoney) || other.defyWhipMoney == _this.defyWhipMoney)&&(identical(other.defyWhipLoyalty, _this.defyWhipLoyalty) || other.defyWhipLoyalty == _this.defyWhipLoyalty)&&(identical(other.partyEndorseLoyaltyMin, _this.partyEndorseLoyaltyMin) || other.partyEndorseLoyaltyMin == _this.partyEndorseLoyaltyMin)&&(identical(other.partyLoyaltyStart, _this.partyLoyaltyStart) || other.partyLoyaltyStart == _this.partyLoyaltyStart)&&(identical(other.partyLoyaltyElectionFactor, _this.partyLoyaltyElectionFactor) || other.partyLoyaltyElectionFactor == _this.partyLoyaltyElectionFactor)&&(identical(other.mediaFriendlyTrust, _this.mediaFriendlyTrust) || other.mediaFriendlyTrust == _this.mediaFriendlyTrust)&&(identical(other.mediaCampaignBoost, _this.mediaCampaignBoost) || other.mediaCampaignBoost == _this.mediaCampaignBoost)&&(identical(other.mediaHostileOpinion, _this.mediaHostileOpinion) || other.mediaHostileOpinion == _this.mediaHostileOpinion)&&(identical(other.mediaPriceTrust, _this.mediaPriceTrust) || other.mediaPriceTrust == _this.mediaPriceTrust)&&(identical(other.debateQuestions, _this.debateQuestions) || other.debateQuestions == _this.debateQuestions)&&(identical(other.debateFactor, _this.debateFactor) || other.debateFactor == _this.debateFactor)&&(identical(other.debateAttackStrong, _this.debateAttackStrong) || other.debateAttackStrong == _this.debateAttackStrong)&&(identical(other.debateAttackWeak, _this.debateAttackWeak) || other.debateAttackWeak == _this.debateAttackWeak)&&(identical(other.debateAttackBackfire, _this.debateAttackBackfire) || other.debateAttackBackfire == _this.debateAttackBackfire)&&(identical(other.debateDefendPerBill, _this.debateDefendPerBill) || other.debateDefendPerBill == _this.debateDefendPerBill)&&(identical(other.debateDefendPerScore, _this.debateDefendPerScore) || other.debateDefendPerScore == _this.debateDefendPerScore)&&(identical(other.debateDefendBase, _this.debateDefendBase) || other.debateDefendBase == _this.debateDefendBase)&&(identical(other.debatePromiseGood, _this.debatePromiseGood) || other.debatePromiseGood == _this.debatePromiseGood)&&(identical(other.debatePromiseWeak, _this.debatePromiseWeak) || other.debatePromiseWeak == _this.debatePromiseWeak)&&(identical(other.debateEvade, _this.debateEvade) || other.debateEvade == _this.debateEvade)&&(identical(other.debateEvadeScandal, _this.debateEvadeScandal) || other.debateEvadeScandal == _this.debateEvadeScandal)&&(identical(other.debateAppealGood, _this.debateAppealGood) || other.debateAppealGood == _this.debateAppealGood)&&(identical(other.debateAppealWeak, _this.debateAppealWeak) || other.debateAppealWeak == _this.debateAppealWeak));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Tunables;
  return Object.hashAll([runtimeType,_this.actionsPerWeek,_this.weeksTier1,_this.maxExchanges,_this.leanPerTagPoint,_this.trustToLeanDivisor,_this.priceMetBonus,_this.favourPromisedLean,_this.favourCalledLean,_this.appealGood,_this.appealBad,_this.appealBackfireChance,_this.rapportTrust,_this.voterFearFactor,_this.crisisClauseBonus,_this.strongStep,_this.leanStep,_this.moneySmall,_this.moneyLarge,_this.heatMoneySmall,_this.heatMoneyLarge,_this.heatRider,_this.heatIncorruptibleRefusal,_this.heatDecayPerWeek,_this.journalistBase,_this.journalistPerHeat,_this.journalistMax,_this.journalistHeatFloor,_this.scandalOpinionPerSeverity,_this.scandalHeatRelief,_this.disgraceSeverity,_this.disgraceSeverityPerTier,_this.brokenPromiseTrust,_this.electionOpinionFactor,_this.electionMoneyDivisor,const DeepCollectionEquality().hash(_this.electionMoneyCaps),_this.endorsementPoints,_this.scandalElectionPenalty,_this.scandalRepeat,_this.populistJobsBelow,_this.populistCostAbove,_this.populistPenalty,_this.electionNoise,_this.endorsementTrust,_this.startMoney,_this.startOpinion,_this.incorruptibleRefusalTrust,_this.moneyLargeLean,_this.brokenDonorPromiseOpinion,_this.dirtyDonationHeat,_this.scandalIncorruptibleTrust,_this.dirtyDonationSeverity,_this.billPassedOpinion,_this.billFailedOpinion,_this.campaignRepeatDecay,_this.weeksTier2,_this.weeksTier3,_this.carryFactor,_this.careerWinScore,_this.cleanEvidenceMax,_this.kingmakerFavours,_this.promotionMoney,_this.promotionOpinionBlend,_this.maxReturningDonors,_this.donorsPerTier,_this.digBaseChance,_this.digPerMoney,_this.digTierPenalty,_this.digTieBonus,_this.digMaxChance,const DeepCollectionEquality().hash(_this.digSpends),_this.digTieTrust,_this.leakTrust,_this.leakOpinion,_this.threatLean,_this.threatTrust,_this.threatSeverity,_this.threatLeakChance,_this.buryTrust,_this.betrayalTrust,_this.dirtJournalistTrust,_this.journalistTrustFactor,const DeepCollectionEquality().hash(_this.journalistTierBase),_this.factionTieChance,_this.payJournalistCost,_this.payJournalistSeverity,_this.rivalDigChance,_this.leakedChanceBonus,_this.rivalDestroySeverity,_this.draftActionCost,const DeepCollectionEquality().hash(_this.siteLeanByClout),_this.siteMoodPerSize,const DeepCollectionEquality().hash(_this.siteTurnout),_this.siteElectionFactor,_this.siteCourierOpinion,_this.siteHarmFactor,_this.siteEvidenceBurden,_this.organiseChance,_this.organiseMood,_this.organiseOpinion,_this.potPerWeek,_this.potMax,_this.donorCut,_this.dealSeverity,_this.dealHeat,_this.dealPublishChance,_this.allyShare,_this.factionFundTrust,_this.factionBrokenTrust,_this.whipLean,_this.defyWhipMoney,_this.defyWhipLoyalty,_this.partyEndorseLoyaltyMin,_this.partyLoyaltyStart,_this.partyLoyaltyElectionFactor,_this.mediaFriendlyTrust,_this.mediaCampaignBoost,_this.mediaHostileOpinion,_this.mediaPriceTrust,_this.debateQuestions,_this.debateFactor,_this.debateAttackStrong,_this.debateAttackWeak,_this.debateAttackBackfire,_this.debateDefendPerBill,_this.debateDefendPerScore,_this.debateDefendBase,_this.debatePromiseGood,_this.debatePromiseWeak,_this.debateEvade,_this.debateEvadeScandal,_this.debateAppealGood,_this.debateAppealWeak]);
}

@override
String toString() {
  final _this = this as Tunables;
  return 'Tunables(actionsPerWeek: ${_this.actionsPerWeek}, weeksTier1: ${_this.weeksTier1}, maxExchanges: ${_this.maxExchanges}, leanPerTagPoint: ${_this.leanPerTagPoint}, trustToLeanDivisor: ${_this.trustToLeanDivisor}, priceMetBonus: ${_this.priceMetBonus}, favourPromisedLean: ${_this.favourPromisedLean}, favourCalledLean: ${_this.favourCalledLean}, appealGood: ${_this.appealGood}, appealBad: ${_this.appealBad}, appealBackfireChance: ${_this.appealBackfireChance}, rapportTrust: ${_this.rapportTrust}, voterFearFactor: ${_this.voterFearFactor}, crisisClauseBonus: ${_this.crisisClauseBonus}, strongStep: ${_this.strongStep}, leanStep: ${_this.leanStep}, moneySmall: ${_this.moneySmall}, moneyLarge: ${_this.moneyLarge}, heatMoneySmall: ${_this.heatMoneySmall}, heatMoneyLarge: ${_this.heatMoneyLarge}, heatRider: ${_this.heatRider}, heatIncorruptibleRefusal: ${_this.heatIncorruptibleRefusal}, heatDecayPerWeek: ${_this.heatDecayPerWeek}, journalistBase: ${_this.journalistBase}, journalistPerHeat: ${_this.journalistPerHeat}, journalistMax: ${_this.journalistMax}, journalistHeatFloor: ${_this.journalistHeatFloor}, scandalOpinionPerSeverity: ${_this.scandalOpinionPerSeverity}, scandalHeatRelief: ${_this.scandalHeatRelief}, disgraceSeverity: ${_this.disgraceSeverity}, disgraceSeverityPerTier: ${_this.disgraceSeverityPerTier}, brokenPromiseTrust: ${_this.brokenPromiseTrust}, electionOpinionFactor: ${_this.electionOpinionFactor}, electionMoneyDivisor: ${_this.electionMoneyDivisor}, electionMoneyCaps: ${_this.electionMoneyCaps}, endorsementPoints: ${_this.endorsementPoints}, scandalElectionPenalty: ${_this.scandalElectionPenalty}, scandalRepeat: ${_this.scandalRepeat}, populistJobsBelow: ${_this.populistJobsBelow}, populistCostAbove: ${_this.populistCostAbove}, populistPenalty: ${_this.populistPenalty}, electionNoise: ${_this.electionNoise}, endorsementTrust: ${_this.endorsementTrust}, startMoney: ${_this.startMoney}, startOpinion: ${_this.startOpinion}, incorruptibleRefusalTrust: ${_this.incorruptibleRefusalTrust}, moneyLargeLean: ${_this.moneyLargeLean}, brokenDonorPromiseOpinion: ${_this.brokenDonorPromiseOpinion}, dirtyDonationHeat: ${_this.dirtyDonationHeat}, scandalIncorruptibleTrust: ${_this.scandalIncorruptibleTrust}, dirtyDonationSeverity: ${_this.dirtyDonationSeverity}, billPassedOpinion: ${_this.billPassedOpinion}, billFailedOpinion: ${_this.billFailedOpinion}, campaignRepeatDecay: ${_this.campaignRepeatDecay}, weeksTier2: ${_this.weeksTier2}, weeksTier3: ${_this.weeksTier3}, carryFactor: ${_this.carryFactor}, careerWinScore: ${_this.careerWinScore}, cleanEvidenceMax: ${_this.cleanEvidenceMax}, kingmakerFavours: ${_this.kingmakerFavours}, promotionMoney: ${_this.promotionMoney}, promotionOpinionBlend: ${_this.promotionOpinionBlend}, maxReturningDonors: ${_this.maxReturningDonors}, donorsPerTier: ${_this.donorsPerTier}, digBaseChance: ${_this.digBaseChance}, digPerMoney: ${_this.digPerMoney}, digTierPenalty: ${_this.digTierPenalty}, digTieBonus: ${_this.digTieBonus}, digMaxChance: ${_this.digMaxChance}, digSpends: ${_this.digSpends}, digTieTrust: ${_this.digTieTrust}, leakTrust: ${_this.leakTrust}, leakOpinion: ${_this.leakOpinion}, threatLean: ${_this.threatLean}, threatTrust: ${_this.threatTrust}, threatSeverity: ${_this.threatSeverity}, threatLeakChance: ${_this.threatLeakChance}, buryTrust: ${_this.buryTrust}, betrayalTrust: ${_this.betrayalTrust}, dirtJournalistTrust: ${_this.dirtJournalistTrust}, journalistTrustFactor: ${_this.journalistTrustFactor}, journalistTierBase: ${_this.journalistTierBase}, factionTieChance: ${_this.factionTieChance}, payJournalistCost: ${_this.payJournalistCost}, payJournalistSeverity: ${_this.payJournalistSeverity}, rivalDigChance: ${_this.rivalDigChance}, leakedChanceBonus: ${_this.leakedChanceBonus}, rivalDestroySeverity: ${_this.rivalDestroySeverity}, draftActionCost: ${_this.draftActionCost}, siteLeanByClout: ${_this.siteLeanByClout}, siteMoodPerSize: ${_this.siteMoodPerSize}, siteTurnout: ${_this.siteTurnout}, siteElectionFactor: ${_this.siteElectionFactor}, siteCourierOpinion: ${_this.siteCourierOpinion}, siteHarmFactor: ${_this.siteHarmFactor}, siteEvidenceBurden: ${_this.siteEvidenceBurden}, organiseChance: ${_this.organiseChance}, organiseMood: ${_this.organiseMood}, organiseOpinion: ${_this.organiseOpinion}, potPerWeek: ${_this.potPerWeek}, potMax: ${_this.potMax}, donorCut: ${_this.donorCut}, dealSeverity: ${_this.dealSeverity}, dealHeat: ${_this.dealHeat}, dealPublishChance: ${_this.dealPublishChance}, allyShare: ${_this.allyShare}, factionFundTrust: ${_this.factionFundTrust}, factionBrokenTrust: ${_this.factionBrokenTrust}, whipLean: ${_this.whipLean}, defyWhipMoney: ${_this.defyWhipMoney}, defyWhipLoyalty: ${_this.defyWhipLoyalty}, partyEndorseLoyaltyMin: ${_this.partyEndorseLoyaltyMin}, partyLoyaltyStart: ${_this.partyLoyaltyStart}, partyLoyaltyElectionFactor: ${_this.partyLoyaltyElectionFactor}, mediaFriendlyTrust: ${_this.mediaFriendlyTrust}, mediaCampaignBoost: ${_this.mediaCampaignBoost}, mediaHostileOpinion: ${_this.mediaHostileOpinion}, mediaPriceTrust: ${_this.mediaPriceTrust}, debateQuestions: ${_this.debateQuestions}, debateFactor: ${_this.debateFactor}, debateAttackStrong: ${_this.debateAttackStrong}, debateAttackWeak: ${_this.debateAttackWeak}, debateAttackBackfire: ${_this.debateAttackBackfire}, debateDefendPerBill: ${_this.debateDefendPerBill}, debateDefendPerScore: ${_this.debateDefendPerScore}, debateDefendBase: ${_this.debateDefendBase}, debatePromiseGood: ${_this.debatePromiseGood}, debatePromiseWeak: ${_this.debatePromiseWeak}, debateEvade: ${_this.debateEvade}, debateEvadeScandal: ${_this.debateEvadeScandal}, debateAppealGood: ${_this.debateAppealGood}, debateAppealWeak: ${_this.debateAppealWeak})';
}


}

/// @nodoc
abstract mixin class $TunablesCopyWith<$Res>  {
  factory $TunablesCopyWith(Tunables value, $Res Function(Tunables) _then) = _$TunablesCopyWithImpl;
@useResult
$Res call({
 int actionsPerWeek, int weeksTier1, int maxExchanges, int leanPerTagPoint, int trustToLeanDivisor, int priceMetBonus, int favourPromisedLean, int favourCalledLean, int appealGood, int appealBad, double appealBackfireChance, int rapportTrust, double voterFearFactor, int crisisClauseBonus, int strongStep, int leanStep, int moneySmall, int moneyLarge, int heatMoneySmall, int heatMoneyLarge, int heatRider, int heatIncorruptibleRefusal, int heatDecayPerWeek, double journalistBase, double journalistPerHeat, double journalistMax, int journalistHeatFloor, int scandalOpinionPerSeverity, int scandalHeatRelief, int disgraceSeverity, int disgraceSeverityPerTier, int brokenPromiseTrust, double electionOpinionFactor, int electionMoneyDivisor, List<int> electionMoneyCaps, int endorsementPoints, int scandalElectionPenalty, double scandalRepeat, int populistJobsBelow, int populistCostAbove, int populistPenalty, int electionNoise, int endorsementTrust, int startMoney, int startOpinion, int incorruptibleRefusalTrust, int moneyLargeLean, int brokenDonorPromiseOpinion, int dirtyDonationHeat, int scandalIncorruptibleTrust, int dirtyDonationSeverity, int billPassedOpinion, int billFailedOpinion, double campaignRepeatDecay, int weeksTier2, int weeksTier3, double carryFactor, int careerWinScore, int cleanEvidenceMax, int kingmakerFavours, int promotionMoney, double promotionOpinionBlend, int maxReturningDonors, int donorsPerTier, double digBaseChance, double digPerMoney, double digTierPenalty, double digTieBonus, double digMaxChance, List<int> digSpends, int digTieTrust, int leakTrust, int leakOpinion, int threatLean, int threatTrust, int threatSeverity, double threatLeakChance, int buryTrust, int betrayalTrust, int dirtJournalistTrust, double journalistTrustFactor, List<double> journalistTierBase, double factionTieChance, int payJournalistCost, int payJournalistSeverity, double rivalDigChance, double leakedChanceBonus, int rivalDestroySeverity, int draftActionCost, List<int> siteLeanByClout, int siteMoodPerSize, List<double> siteTurnout, double siteElectionFactor, int siteCourierOpinion, double siteHarmFactor, int siteEvidenceBurden, double organiseChance, int organiseMood, int organiseOpinion, int potPerWeek, int potMax, double donorCut, int dealSeverity, int dealHeat, double dealPublishChance, double allyShare, int factionFundTrust, int factionBrokenTrust, int whipLean, int defyWhipMoney, int defyWhipLoyalty, int partyEndorseLoyaltyMin, int partyLoyaltyStart, double partyLoyaltyElectionFactor, int mediaFriendlyTrust, double mediaCampaignBoost, int mediaHostileOpinion, int mediaPriceTrust, int debateQuestions, double debateFactor, int debateAttackStrong, int debateAttackWeak, int debateAttackBackfire, int debateDefendPerBill, double debateDefendPerScore, int debateDefendBase, int debatePromiseGood, int debatePromiseWeak, int debateEvade, int debateEvadeScandal, int debateAppealGood, int debateAppealWeak
});




}
/// @nodoc
class _$TunablesCopyWithImpl<$Res>
    implements $TunablesCopyWith<$Res> {
  _$TunablesCopyWithImpl(this._self, this._then);

  final Tunables _self;
  final $Res Function(Tunables) _then;

/// Create a copy of Tunables
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? actionsPerWeek = null,Object? weeksTier1 = null,Object? maxExchanges = null,Object? leanPerTagPoint = null,Object? trustToLeanDivisor = null,Object? priceMetBonus = null,Object? favourPromisedLean = null,Object? favourCalledLean = null,Object? appealGood = null,Object? appealBad = null,Object? appealBackfireChance = null,Object? rapportTrust = null,Object? voterFearFactor = null,Object? crisisClauseBonus = null,Object? strongStep = null,Object? leanStep = null,Object? moneySmall = null,Object? moneyLarge = null,Object? heatMoneySmall = null,Object? heatMoneyLarge = null,Object? heatRider = null,Object? heatIncorruptibleRefusal = null,Object? heatDecayPerWeek = null,Object? journalistBase = null,Object? journalistPerHeat = null,Object? journalistMax = null,Object? journalistHeatFloor = null,Object? scandalOpinionPerSeverity = null,Object? scandalHeatRelief = null,Object? disgraceSeverity = null,Object? disgraceSeverityPerTier = null,Object? brokenPromiseTrust = null,Object? electionOpinionFactor = null,Object? electionMoneyDivisor = null,Object? electionMoneyCaps = null,Object? endorsementPoints = null,Object? scandalElectionPenalty = null,Object? scandalRepeat = null,Object? populistJobsBelow = null,Object? populistCostAbove = null,Object? populistPenalty = null,Object? electionNoise = null,Object? endorsementTrust = null,Object? startMoney = null,Object? startOpinion = null,Object? incorruptibleRefusalTrust = null,Object? moneyLargeLean = null,Object? brokenDonorPromiseOpinion = null,Object? dirtyDonationHeat = null,Object? scandalIncorruptibleTrust = null,Object? dirtyDonationSeverity = null,Object? billPassedOpinion = null,Object? billFailedOpinion = null,Object? campaignRepeatDecay = null,Object? weeksTier2 = null,Object? weeksTier3 = null,Object? carryFactor = null,Object? careerWinScore = null,Object? cleanEvidenceMax = null,Object? kingmakerFavours = null,Object? promotionMoney = null,Object? promotionOpinionBlend = null,Object? maxReturningDonors = null,Object? donorsPerTier = null,Object? digBaseChance = null,Object? digPerMoney = null,Object? digTierPenalty = null,Object? digTieBonus = null,Object? digMaxChance = null,Object? digSpends = null,Object? digTieTrust = null,Object? leakTrust = null,Object? leakOpinion = null,Object? threatLean = null,Object? threatTrust = null,Object? threatSeverity = null,Object? threatLeakChance = null,Object? buryTrust = null,Object? betrayalTrust = null,Object? dirtJournalistTrust = null,Object? journalistTrustFactor = null,Object? journalistTierBase = null,Object? factionTieChance = null,Object? payJournalistCost = null,Object? payJournalistSeverity = null,Object? rivalDigChance = null,Object? leakedChanceBonus = null,Object? rivalDestroySeverity = null,Object? draftActionCost = null,Object? siteLeanByClout = null,Object? siteMoodPerSize = null,Object? siteTurnout = null,Object? siteElectionFactor = null,Object? siteCourierOpinion = null,Object? siteHarmFactor = null,Object? siteEvidenceBurden = null,Object? organiseChance = null,Object? organiseMood = null,Object? organiseOpinion = null,Object? potPerWeek = null,Object? potMax = null,Object? donorCut = null,Object? dealSeverity = null,Object? dealHeat = null,Object? dealPublishChance = null,Object? allyShare = null,Object? factionFundTrust = null,Object? factionBrokenTrust = null,Object? whipLean = null,Object? defyWhipMoney = null,Object? defyWhipLoyalty = null,Object? partyEndorseLoyaltyMin = null,Object? partyLoyaltyStart = null,Object? partyLoyaltyElectionFactor = null,Object? mediaFriendlyTrust = null,Object? mediaCampaignBoost = null,Object? mediaHostileOpinion = null,Object? mediaPriceTrust = null,Object? debateQuestions = null,Object? debateFactor = null,Object? debateAttackStrong = null,Object? debateAttackWeak = null,Object? debateAttackBackfire = null,Object? debateDefendPerBill = null,Object? debateDefendPerScore = null,Object? debateDefendBase = null,Object? debatePromiseGood = null,Object? debatePromiseWeak = null,Object? debateEvade = null,Object? debateEvadeScandal = null,Object? debateAppealGood = null,Object? debateAppealWeak = null,}) {
  return _then(Tunables(
actionsPerWeek: null == actionsPerWeek ? _self.actionsPerWeek : actionsPerWeek // ignore: cast_nullable_to_non_nullable
as int,weeksTier1: null == weeksTier1 ? _self.weeksTier1 : weeksTier1 // ignore: cast_nullable_to_non_nullable
as int,maxExchanges: null == maxExchanges ? _self.maxExchanges : maxExchanges // ignore: cast_nullable_to_non_nullable
as int,leanPerTagPoint: null == leanPerTagPoint ? _self.leanPerTagPoint : leanPerTagPoint // ignore: cast_nullable_to_non_nullable
as int,trustToLeanDivisor: null == trustToLeanDivisor ? _self.trustToLeanDivisor : trustToLeanDivisor // ignore: cast_nullable_to_non_nullable
as int,priceMetBonus: null == priceMetBonus ? _self.priceMetBonus : priceMetBonus // ignore: cast_nullable_to_non_nullable
as int,favourPromisedLean: null == favourPromisedLean ? _self.favourPromisedLean : favourPromisedLean // ignore: cast_nullable_to_non_nullable
as int,favourCalledLean: null == favourCalledLean ? _self.favourCalledLean : favourCalledLean // ignore: cast_nullable_to_non_nullable
as int,appealGood: null == appealGood ? _self.appealGood : appealGood // ignore: cast_nullable_to_non_nullable
as int,appealBad: null == appealBad ? _self.appealBad : appealBad // ignore: cast_nullable_to_non_nullable
as int,appealBackfireChance: null == appealBackfireChance ? _self.appealBackfireChance : appealBackfireChance // ignore: cast_nullable_to_non_nullable
as double,rapportTrust: null == rapportTrust ? _self.rapportTrust : rapportTrust // ignore: cast_nullable_to_non_nullable
as int,voterFearFactor: null == voterFearFactor ? _self.voterFearFactor : voterFearFactor // ignore: cast_nullable_to_non_nullable
as double,crisisClauseBonus: null == crisisClauseBonus ? _self.crisisClauseBonus : crisisClauseBonus // ignore: cast_nullable_to_non_nullable
as int,strongStep: null == strongStep ? _self.strongStep : strongStep // ignore: cast_nullable_to_non_nullable
as int,leanStep: null == leanStep ? _self.leanStep : leanStep // ignore: cast_nullable_to_non_nullable
as int,moneySmall: null == moneySmall ? _self.moneySmall : moneySmall // ignore: cast_nullable_to_non_nullable
as int,moneyLarge: null == moneyLarge ? _self.moneyLarge : moneyLarge // ignore: cast_nullable_to_non_nullable
as int,heatMoneySmall: null == heatMoneySmall ? _self.heatMoneySmall : heatMoneySmall // ignore: cast_nullable_to_non_nullable
as int,heatMoneyLarge: null == heatMoneyLarge ? _self.heatMoneyLarge : heatMoneyLarge // ignore: cast_nullable_to_non_nullable
as int,heatRider: null == heatRider ? _self.heatRider : heatRider // ignore: cast_nullable_to_non_nullable
as int,heatIncorruptibleRefusal: null == heatIncorruptibleRefusal ? _self.heatIncorruptibleRefusal : heatIncorruptibleRefusal // ignore: cast_nullable_to_non_nullable
as int,heatDecayPerWeek: null == heatDecayPerWeek ? _self.heatDecayPerWeek : heatDecayPerWeek // ignore: cast_nullable_to_non_nullable
as int,journalistBase: null == journalistBase ? _self.journalistBase : journalistBase // ignore: cast_nullable_to_non_nullable
as double,journalistPerHeat: null == journalistPerHeat ? _self.journalistPerHeat : journalistPerHeat // ignore: cast_nullable_to_non_nullable
as double,journalistMax: null == journalistMax ? _self.journalistMax : journalistMax // ignore: cast_nullable_to_non_nullable
as double,journalistHeatFloor: null == journalistHeatFloor ? _self.journalistHeatFloor : journalistHeatFloor // ignore: cast_nullable_to_non_nullable
as int,scandalOpinionPerSeverity: null == scandalOpinionPerSeverity ? _self.scandalOpinionPerSeverity : scandalOpinionPerSeverity // ignore: cast_nullable_to_non_nullable
as int,scandalHeatRelief: null == scandalHeatRelief ? _self.scandalHeatRelief : scandalHeatRelief // ignore: cast_nullable_to_non_nullable
as int,disgraceSeverity: null == disgraceSeverity ? _self.disgraceSeverity : disgraceSeverity // ignore: cast_nullable_to_non_nullable
as int,disgraceSeverityPerTier: null == disgraceSeverityPerTier ? _self.disgraceSeverityPerTier : disgraceSeverityPerTier // ignore: cast_nullable_to_non_nullable
as int,brokenPromiseTrust: null == brokenPromiseTrust ? _self.brokenPromiseTrust : brokenPromiseTrust // ignore: cast_nullable_to_non_nullable
as int,electionOpinionFactor: null == electionOpinionFactor ? _self.electionOpinionFactor : electionOpinionFactor // ignore: cast_nullable_to_non_nullable
as double,electionMoneyDivisor: null == electionMoneyDivisor ? _self.electionMoneyDivisor : electionMoneyDivisor // ignore: cast_nullable_to_non_nullable
as int,electionMoneyCaps: null == electionMoneyCaps ? _self.electionMoneyCaps : electionMoneyCaps // ignore: cast_nullable_to_non_nullable
as List<int>,endorsementPoints: null == endorsementPoints ? _self.endorsementPoints : endorsementPoints // ignore: cast_nullable_to_non_nullable
as int,scandalElectionPenalty: null == scandalElectionPenalty ? _self.scandalElectionPenalty : scandalElectionPenalty // ignore: cast_nullable_to_non_nullable
as int,scandalRepeat: null == scandalRepeat ? _self.scandalRepeat : scandalRepeat // ignore: cast_nullable_to_non_nullable
as double,populistJobsBelow: null == populistJobsBelow ? _self.populistJobsBelow : populistJobsBelow // ignore: cast_nullable_to_non_nullable
as int,populistCostAbove: null == populistCostAbove ? _self.populistCostAbove : populistCostAbove // ignore: cast_nullable_to_non_nullable
as int,populistPenalty: null == populistPenalty ? _self.populistPenalty : populistPenalty // ignore: cast_nullable_to_non_nullable
as int,electionNoise: null == electionNoise ? _self.electionNoise : electionNoise // ignore: cast_nullable_to_non_nullable
as int,endorsementTrust: null == endorsementTrust ? _self.endorsementTrust : endorsementTrust // ignore: cast_nullable_to_non_nullable
as int,startMoney: null == startMoney ? _self.startMoney : startMoney // ignore: cast_nullable_to_non_nullable
as int,startOpinion: null == startOpinion ? _self.startOpinion : startOpinion // ignore: cast_nullable_to_non_nullable
as int,incorruptibleRefusalTrust: null == incorruptibleRefusalTrust ? _self.incorruptibleRefusalTrust : incorruptibleRefusalTrust // ignore: cast_nullable_to_non_nullable
as int,moneyLargeLean: null == moneyLargeLean ? _self.moneyLargeLean : moneyLargeLean // ignore: cast_nullable_to_non_nullable
as int,brokenDonorPromiseOpinion: null == brokenDonorPromiseOpinion ? _self.brokenDonorPromiseOpinion : brokenDonorPromiseOpinion // ignore: cast_nullable_to_non_nullable
as int,dirtyDonationHeat: null == dirtyDonationHeat ? _self.dirtyDonationHeat : dirtyDonationHeat // ignore: cast_nullable_to_non_nullable
as int,scandalIncorruptibleTrust: null == scandalIncorruptibleTrust ? _self.scandalIncorruptibleTrust : scandalIncorruptibleTrust // ignore: cast_nullable_to_non_nullable
as int,dirtyDonationSeverity: null == dirtyDonationSeverity ? _self.dirtyDonationSeverity : dirtyDonationSeverity // ignore: cast_nullable_to_non_nullable
as int,billPassedOpinion: null == billPassedOpinion ? _self.billPassedOpinion : billPassedOpinion // ignore: cast_nullable_to_non_nullable
as int,billFailedOpinion: null == billFailedOpinion ? _self.billFailedOpinion : billFailedOpinion // ignore: cast_nullable_to_non_nullable
as int,campaignRepeatDecay: null == campaignRepeatDecay ? _self.campaignRepeatDecay : campaignRepeatDecay // ignore: cast_nullable_to_non_nullable
as double,weeksTier2: null == weeksTier2 ? _self.weeksTier2 : weeksTier2 // ignore: cast_nullable_to_non_nullable
as int,weeksTier3: null == weeksTier3 ? _self.weeksTier3 : weeksTier3 // ignore: cast_nullable_to_non_nullable
as int,carryFactor: null == carryFactor ? _self.carryFactor : carryFactor // ignore: cast_nullable_to_non_nullable
as double,careerWinScore: null == careerWinScore ? _self.careerWinScore : careerWinScore // ignore: cast_nullable_to_non_nullable
as int,cleanEvidenceMax: null == cleanEvidenceMax ? _self.cleanEvidenceMax : cleanEvidenceMax // ignore: cast_nullable_to_non_nullable
as int,kingmakerFavours: null == kingmakerFavours ? _self.kingmakerFavours : kingmakerFavours // ignore: cast_nullable_to_non_nullable
as int,promotionMoney: null == promotionMoney ? _self.promotionMoney : promotionMoney // ignore: cast_nullable_to_non_nullable
as int,promotionOpinionBlend: null == promotionOpinionBlend ? _self.promotionOpinionBlend : promotionOpinionBlend // ignore: cast_nullable_to_non_nullable
as double,maxReturningDonors: null == maxReturningDonors ? _self.maxReturningDonors : maxReturningDonors // ignore: cast_nullable_to_non_nullable
as int,donorsPerTier: null == donorsPerTier ? _self.donorsPerTier : donorsPerTier // ignore: cast_nullable_to_non_nullable
as int,digBaseChance: null == digBaseChance ? _self.digBaseChance : digBaseChance // ignore: cast_nullable_to_non_nullable
as double,digPerMoney: null == digPerMoney ? _self.digPerMoney : digPerMoney // ignore: cast_nullable_to_non_nullable
as double,digTierPenalty: null == digTierPenalty ? _self.digTierPenalty : digTierPenalty // ignore: cast_nullable_to_non_nullable
as double,digTieBonus: null == digTieBonus ? _self.digTieBonus : digTieBonus // ignore: cast_nullable_to_non_nullable
as double,digMaxChance: null == digMaxChance ? _self.digMaxChance : digMaxChance // ignore: cast_nullable_to_non_nullable
as double,digSpends: null == digSpends ? _self.digSpends : digSpends // ignore: cast_nullable_to_non_nullable
as List<int>,digTieTrust: null == digTieTrust ? _self.digTieTrust : digTieTrust // ignore: cast_nullable_to_non_nullable
as int,leakTrust: null == leakTrust ? _self.leakTrust : leakTrust // ignore: cast_nullable_to_non_nullable
as int,leakOpinion: null == leakOpinion ? _self.leakOpinion : leakOpinion // ignore: cast_nullable_to_non_nullable
as int,threatLean: null == threatLean ? _self.threatLean : threatLean // ignore: cast_nullable_to_non_nullable
as int,threatTrust: null == threatTrust ? _self.threatTrust : threatTrust // ignore: cast_nullable_to_non_nullable
as int,threatSeverity: null == threatSeverity ? _self.threatSeverity : threatSeverity // ignore: cast_nullable_to_non_nullable
as int,threatLeakChance: null == threatLeakChance ? _self.threatLeakChance : threatLeakChance // ignore: cast_nullable_to_non_nullable
as double,buryTrust: null == buryTrust ? _self.buryTrust : buryTrust // ignore: cast_nullable_to_non_nullable
as int,betrayalTrust: null == betrayalTrust ? _self.betrayalTrust : betrayalTrust // ignore: cast_nullable_to_non_nullable
as int,dirtJournalistTrust: null == dirtJournalistTrust ? _self.dirtJournalistTrust : dirtJournalistTrust // ignore: cast_nullable_to_non_nullable
as int,journalistTrustFactor: null == journalistTrustFactor ? _self.journalistTrustFactor : journalistTrustFactor // ignore: cast_nullable_to_non_nullable
as double,journalistTierBase: null == journalistTierBase ? _self.journalistTierBase : journalistTierBase // ignore: cast_nullable_to_non_nullable
as List<double>,factionTieChance: null == factionTieChance ? _self.factionTieChance : factionTieChance // ignore: cast_nullable_to_non_nullable
as double,payJournalistCost: null == payJournalistCost ? _self.payJournalistCost : payJournalistCost // ignore: cast_nullable_to_non_nullable
as int,payJournalistSeverity: null == payJournalistSeverity ? _self.payJournalistSeverity : payJournalistSeverity // ignore: cast_nullable_to_non_nullable
as int,rivalDigChance: null == rivalDigChance ? _self.rivalDigChance : rivalDigChance // ignore: cast_nullable_to_non_nullable
as double,leakedChanceBonus: null == leakedChanceBonus ? _self.leakedChanceBonus : leakedChanceBonus // ignore: cast_nullable_to_non_nullable
as double,rivalDestroySeverity: null == rivalDestroySeverity ? _self.rivalDestroySeverity : rivalDestroySeverity // ignore: cast_nullable_to_non_nullable
as int,draftActionCost: null == draftActionCost ? _self.draftActionCost : draftActionCost // ignore: cast_nullable_to_non_nullable
as int,siteLeanByClout: null == siteLeanByClout ? _self.siteLeanByClout : siteLeanByClout // ignore: cast_nullable_to_non_nullable
as List<int>,siteMoodPerSize: null == siteMoodPerSize ? _self.siteMoodPerSize : siteMoodPerSize // ignore: cast_nullable_to_non_nullable
as int,siteTurnout: null == siteTurnout ? _self.siteTurnout : siteTurnout // ignore: cast_nullable_to_non_nullable
as List<double>,siteElectionFactor: null == siteElectionFactor ? _self.siteElectionFactor : siteElectionFactor // ignore: cast_nullable_to_non_nullable
as double,siteCourierOpinion: null == siteCourierOpinion ? _self.siteCourierOpinion : siteCourierOpinion // ignore: cast_nullable_to_non_nullable
as int,siteHarmFactor: null == siteHarmFactor ? _self.siteHarmFactor : siteHarmFactor // ignore: cast_nullable_to_non_nullable
as double,siteEvidenceBurden: null == siteEvidenceBurden ? _self.siteEvidenceBurden : siteEvidenceBurden // ignore: cast_nullable_to_non_nullable
as int,organiseChance: null == organiseChance ? _self.organiseChance : organiseChance // ignore: cast_nullable_to_non_nullable
as double,organiseMood: null == organiseMood ? _self.organiseMood : organiseMood // ignore: cast_nullable_to_non_nullable
as int,organiseOpinion: null == organiseOpinion ? _self.organiseOpinion : organiseOpinion // ignore: cast_nullable_to_non_nullable
as int,potPerWeek: null == potPerWeek ? _self.potPerWeek : potPerWeek // ignore: cast_nullable_to_non_nullable
as int,potMax: null == potMax ? _self.potMax : potMax // ignore: cast_nullable_to_non_nullable
as int,donorCut: null == donorCut ? _self.donorCut : donorCut // ignore: cast_nullable_to_non_nullable
as double,dealSeverity: null == dealSeverity ? _self.dealSeverity : dealSeverity // ignore: cast_nullable_to_non_nullable
as int,dealHeat: null == dealHeat ? _self.dealHeat : dealHeat // ignore: cast_nullable_to_non_nullable
as int,dealPublishChance: null == dealPublishChance ? _self.dealPublishChance : dealPublishChance // ignore: cast_nullable_to_non_nullable
as double,allyShare: null == allyShare ? _self.allyShare : allyShare // ignore: cast_nullable_to_non_nullable
as double,factionFundTrust: null == factionFundTrust ? _self.factionFundTrust : factionFundTrust // ignore: cast_nullable_to_non_nullable
as int,factionBrokenTrust: null == factionBrokenTrust ? _self.factionBrokenTrust : factionBrokenTrust // ignore: cast_nullable_to_non_nullable
as int,whipLean: null == whipLean ? _self.whipLean : whipLean // ignore: cast_nullable_to_non_nullable
as int,defyWhipMoney: null == defyWhipMoney ? _self.defyWhipMoney : defyWhipMoney // ignore: cast_nullable_to_non_nullable
as int,defyWhipLoyalty: null == defyWhipLoyalty ? _self.defyWhipLoyalty : defyWhipLoyalty // ignore: cast_nullable_to_non_nullable
as int,partyEndorseLoyaltyMin: null == partyEndorseLoyaltyMin ? _self.partyEndorseLoyaltyMin : partyEndorseLoyaltyMin // ignore: cast_nullable_to_non_nullable
as int,partyLoyaltyStart: null == partyLoyaltyStart ? _self.partyLoyaltyStart : partyLoyaltyStart // ignore: cast_nullable_to_non_nullable
as int,partyLoyaltyElectionFactor: null == partyLoyaltyElectionFactor ? _self.partyLoyaltyElectionFactor : partyLoyaltyElectionFactor // ignore: cast_nullable_to_non_nullable
as double,mediaFriendlyTrust: null == mediaFriendlyTrust ? _self.mediaFriendlyTrust : mediaFriendlyTrust // ignore: cast_nullable_to_non_nullable
as int,mediaCampaignBoost: null == mediaCampaignBoost ? _self.mediaCampaignBoost : mediaCampaignBoost // ignore: cast_nullable_to_non_nullable
as double,mediaHostileOpinion: null == mediaHostileOpinion ? _self.mediaHostileOpinion : mediaHostileOpinion // ignore: cast_nullable_to_non_nullable
as int,mediaPriceTrust: null == mediaPriceTrust ? _self.mediaPriceTrust : mediaPriceTrust // ignore: cast_nullable_to_non_nullable
as int,debateQuestions: null == debateQuestions ? _self.debateQuestions : debateQuestions // ignore: cast_nullable_to_non_nullable
as int,debateFactor: null == debateFactor ? _self.debateFactor : debateFactor // ignore: cast_nullable_to_non_nullable
as double,debateAttackStrong: null == debateAttackStrong ? _self.debateAttackStrong : debateAttackStrong // ignore: cast_nullable_to_non_nullable
as int,debateAttackWeak: null == debateAttackWeak ? _self.debateAttackWeak : debateAttackWeak // ignore: cast_nullable_to_non_nullable
as int,debateAttackBackfire: null == debateAttackBackfire ? _self.debateAttackBackfire : debateAttackBackfire // ignore: cast_nullable_to_non_nullable
as int,debateDefendPerBill: null == debateDefendPerBill ? _self.debateDefendPerBill : debateDefendPerBill // ignore: cast_nullable_to_non_nullable
as int,debateDefendPerScore: null == debateDefendPerScore ? _self.debateDefendPerScore : debateDefendPerScore // ignore: cast_nullable_to_non_nullable
as double,debateDefendBase: null == debateDefendBase ? _self.debateDefendBase : debateDefendBase // ignore: cast_nullable_to_non_nullable
as int,debatePromiseGood: null == debatePromiseGood ? _self.debatePromiseGood : debatePromiseGood // ignore: cast_nullable_to_non_nullable
as int,debatePromiseWeak: null == debatePromiseWeak ? _self.debatePromiseWeak : debatePromiseWeak // ignore: cast_nullable_to_non_nullable
as int,debateEvade: null == debateEvade ? _self.debateEvade : debateEvade // ignore: cast_nullable_to_non_nullable
as int,debateEvadeScandal: null == debateEvadeScandal ? _self.debateEvadeScandal : debateEvadeScandal // ignore: cast_nullable_to_non_nullable
as int,debateAppealGood: null == debateAppealGood ? _self.debateAppealGood : debateAppealGood // ignore: cast_nullable_to_non_nullable
as int,debateAppealWeak: null == debateAppealWeak ? _self.debateAppealWeak : debateAppealWeak // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Tunables].
extension TunablesPatterns on Tunables {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Tunables value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Tunables() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Tunables value)  $default,){
final _that = this;
switch (_that) {
case _Tunables():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Tunables value)?  $default,){
final _that = this;
switch (_that) {
case _Tunables() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int actionsPerWeek,  int weeksTier1,  int maxExchanges,  int leanPerTagPoint,  int trustToLeanDivisor,  int priceMetBonus,  int favourPromisedLean,  int favourCalledLean,  int appealGood,  int appealBad,  double appealBackfireChance,  int rapportTrust,  double voterFearFactor,  int crisisClauseBonus,  int strongStep,  int leanStep,  int moneySmall,  int moneyLarge,  int heatMoneySmall,  int heatMoneyLarge,  int heatRider,  int heatIncorruptibleRefusal,  int heatDecayPerWeek,  double journalistBase,  double journalistPerHeat,  double journalistMax,  int journalistHeatFloor,  int scandalOpinionPerSeverity,  int scandalHeatRelief,  int disgraceSeverity,  int disgraceSeverityPerTier,  int brokenPromiseTrust,  double electionOpinionFactor,  int electionMoneyDivisor,  List<int> electionMoneyCaps,  int endorsementPoints,  int scandalElectionPenalty,  double scandalRepeat,  int populistJobsBelow,  int populistCostAbove,  int populistPenalty,  int electionNoise,  int endorsementTrust,  int startMoney,  int startOpinion,  int incorruptibleRefusalTrust,  int moneyLargeLean,  int brokenDonorPromiseOpinion,  int dirtyDonationHeat,  int scandalIncorruptibleTrust,  int dirtyDonationSeverity,  int billPassedOpinion,  int billFailedOpinion,  double campaignRepeatDecay,  int weeksTier2,  int weeksTier3,  double carryFactor,  int careerWinScore,  int cleanEvidenceMax,  int kingmakerFavours,  int promotionMoney,  double promotionOpinionBlend,  int maxReturningDonors,  int donorsPerTier,  double digBaseChance,  double digPerMoney,  double digTierPenalty,  double digTieBonus,  double digMaxChance,  List<int> digSpends,  int digTieTrust,  int leakTrust,  int leakOpinion,  int threatLean,  int threatTrust,  int threatSeverity,  double threatLeakChance,  int buryTrust,  int betrayalTrust,  int dirtJournalistTrust,  double journalistTrustFactor,  List<double> journalistTierBase,  double factionTieChance,  int payJournalistCost,  int payJournalistSeverity,  double rivalDigChance,  double leakedChanceBonus,  int rivalDestroySeverity,  int draftActionCost,  List<int> siteLeanByClout,  int siteMoodPerSize,  List<double> siteTurnout,  double siteElectionFactor,  int siteCourierOpinion,  double siteHarmFactor,  int siteEvidenceBurden,  double organiseChance,  int organiseMood,  int organiseOpinion,  int potPerWeek,  int potMax,  double donorCut,  int dealSeverity,  int dealHeat,  double dealPublishChance,  double allyShare,  int factionFundTrust,  int factionBrokenTrust,  int whipLean,  int defyWhipMoney,  int defyWhipLoyalty,  int partyEndorseLoyaltyMin,  int partyLoyaltyStart,  double partyLoyaltyElectionFactor,  int mediaFriendlyTrust,  double mediaCampaignBoost,  int mediaHostileOpinion,  int mediaPriceTrust,  int debateQuestions,  double debateFactor,  int debateAttackStrong,  int debateAttackWeak,  int debateAttackBackfire,  int debateDefendPerBill,  double debateDefendPerScore,  int debateDefendBase,  int debatePromiseGood,  int debatePromiseWeak,  int debateEvade,  int debateEvadeScandal,  int debateAppealGood,  int debateAppealWeak)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Tunables() when $default != null:
return $default(_that.actionsPerWeek,_that.weeksTier1,_that.maxExchanges,_that.leanPerTagPoint,_that.trustToLeanDivisor,_that.priceMetBonus,_that.favourPromisedLean,_that.favourCalledLean,_that.appealGood,_that.appealBad,_that.appealBackfireChance,_that.rapportTrust,_that.voterFearFactor,_that.crisisClauseBonus,_that.strongStep,_that.leanStep,_that.moneySmall,_that.moneyLarge,_that.heatMoneySmall,_that.heatMoneyLarge,_that.heatRider,_that.heatIncorruptibleRefusal,_that.heatDecayPerWeek,_that.journalistBase,_that.journalistPerHeat,_that.journalistMax,_that.journalistHeatFloor,_that.scandalOpinionPerSeverity,_that.scandalHeatRelief,_that.disgraceSeverity,_that.disgraceSeverityPerTier,_that.brokenPromiseTrust,_that.electionOpinionFactor,_that.electionMoneyDivisor,_that.electionMoneyCaps,_that.endorsementPoints,_that.scandalElectionPenalty,_that.scandalRepeat,_that.populistJobsBelow,_that.populistCostAbove,_that.populistPenalty,_that.electionNoise,_that.endorsementTrust,_that.startMoney,_that.startOpinion,_that.incorruptibleRefusalTrust,_that.moneyLargeLean,_that.brokenDonorPromiseOpinion,_that.dirtyDonationHeat,_that.scandalIncorruptibleTrust,_that.dirtyDonationSeverity,_that.billPassedOpinion,_that.billFailedOpinion,_that.campaignRepeatDecay,_that.weeksTier2,_that.weeksTier3,_that.carryFactor,_that.careerWinScore,_that.cleanEvidenceMax,_that.kingmakerFavours,_that.promotionMoney,_that.promotionOpinionBlend,_that.maxReturningDonors,_that.donorsPerTier,_that.digBaseChance,_that.digPerMoney,_that.digTierPenalty,_that.digTieBonus,_that.digMaxChance,_that.digSpends,_that.digTieTrust,_that.leakTrust,_that.leakOpinion,_that.threatLean,_that.threatTrust,_that.threatSeverity,_that.threatLeakChance,_that.buryTrust,_that.betrayalTrust,_that.dirtJournalistTrust,_that.journalistTrustFactor,_that.journalistTierBase,_that.factionTieChance,_that.payJournalistCost,_that.payJournalistSeverity,_that.rivalDigChance,_that.leakedChanceBonus,_that.rivalDestroySeverity,_that.draftActionCost,_that.siteLeanByClout,_that.siteMoodPerSize,_that.siteTurnout,_that.siteElectionFactor,_that.siteCourierOpinion,_that.siteHarmFactor,_that.siteEvidenceBurden,_that.organiseChance,_that.organiseMood,_that.organiseOpinion,_that.potPerWeek,_that.potMax,_that.donorCut,_that.dealSeverity,_that.dealHeat,_that.dealPublishChance,_that.allyShare,_that.factionFundTrust,_that.factionBrokenTrust,_that.whipLean,_that.defyWhipMoney,_that.defyWhipLoyalty,_that.partyEndorseLoyaltyMin,_that.partyLoyaltyStart,_that.partyLoyaltyElectionFactor,_that.mediaFriendlyTrust,_that.mediaCampaignBoost,_that.mediaHostileOpinion,_that.mediaPriceTrust,_that.debateQuestions,_that.debateFactor,_that.debateAttackStrong,_that.debateAttackWeak,_that.debateAttackBackfire,_that.debateDefendPerBill,_that.debateDefendPerScore,_that.debateDefendBase,_that.debatePromiseGood,_that.debatePromiseWeak,_that.debateEvade,_that.debateEvadeScandal,_that.debateAppealGood,_that.debateAppealWeak);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int actionsPerWeek,  int weeksTier1,  int maxExchanges,  int leanPerTagPoint,  int trustToLeanDivisor,  int priceMetBonus,  int favourPromisedLean,  int favourCalledLean,  int appealGood,  int appealBad,  double appealBackfireChance,  int rapportTrust,  double voterFearFactor,  int crisisClauseBonus,  int strongStep,  int leanStep,  int moneySmall,  int moneyLarge,  int heatMoneySmall,  int heatMoneyLarge,  int heatRider,  int heatIncorruptibleRefusal,  int heatDecayPerWeek,  double journalistBase,  double journalistPerHeat,  double journalistMax,  int journalistHeatFloor,  int scandalOpinionPerSeverity,  int scandalHeatRelief,  int disgraceSeverity,  int disgraceSeverityPerTier,  int brokenPromiseTrust,  double electionOpinionFactor,  int electionMoneyDivisor,  List<int> electionMoneyCaps,  int endorsementPoints,  int scandalElectionPenalty,  double scandalRepeat,  int populistJobsBelow,  int populistCostAbove,  int populistPenalty,  int electionNoise,  int endorsementTrust,  int startMoney,  int startOpinion,  int incorruptibleRefusalTrust,  int moneyLargeLean,  int brokenDonorPromiseOpinion,  int dirtyDonationHeat,  int scandalIncorruptibleTrust,  int dirtyDonationSeverity,  int billPassedOpinion,  int billFailedOpinion,  double campaignRepeatDecay,  int weeksTier2,  int weeksTier3,  double carryFactor,  int careerWinScore,  int cleanEvidenceMax,  int kingmakerFavours,  int promotionMoney,  double promotionOpinionBlend,  int maxReturningDonors,  int donorsPerTier,  double digBaseChance,  double digPerMoney,  double digTierPenalty,  double digTieBonus,  double digMaxChance,  List<int> digSpends,  int digTieTrust,  int leakTrust,  int leakOpinion,  int threatLean,  int threatTrust,  int threatSeverity,  double threatLeakChance,  int buryTrust,  int betrayalTrust,  int dirtJournalistTrust,  double journalistTrustFactor,  List<double> journalistTierBase,  double factionTieChance,  int payJournalistCost,  int payJournalistSeverity,  double rivalDigChance,  double leakedChanceBonus,  int rivalDestroySeverity,  int draftActionCost,  List<int> siteLeanByClout,  int siteMoodPerSize,  List<double> siteTurnout,  double siteElectionFactor,  int siteCourierOpinion,  double siteHarmFactor,  int siteEvidenceBurden,  double organiseChance,  int organiseMood,  int organiseOpinion,  int potPerWeek,  int potMax,  double donorCut,  int dealSeverity,  int dealHeat,  double dealPublishChance,  double allyShare,  int factionFundTrust,  int factionBrokenTrust,  int whipLean,  int defyWhipMoney,  int defyWhipLoyalty,  int partyEndorseLoyaltyMin,  int partyLoyaltyStart,  double partyLoyaltyElectionFactor,  int mediaFriendlyTrust,  double mediaCampaignBoost,  int mediaHostileOpinion,  int mediaPriceTrust,  int debateQuestions,  double debateFactor,  int debateAttackStrong,  int debateAttackWeak,  int debateAttackBackfire,  int debateDefendPerBill,  double debateDefendPerScore,  int debateDefendBase,  int debatePromiseGood,  int debatePromiseWeak,  int debateEvade,  int debateEvadeScandal,  int debateAppealGood,  int debateAppealWeak)  $default,) {final _that = this;
switch (_that) {
case _Tunables():
return $default(_that.actionsPerWeek,_that.weeksTier1,_that.maxExchanges,_that.leanPerTagPoint,_that.trustToLeanDivisor,_that.priceMetBonus,_that.favourPromisedLean,_that.favourCalledLean,_that.appealGood,_that.appealBad,_that.appealBackfireChance,_that.rapportTrust,_that.voterFearFactor,_that.crisisClauseBonus,_that.strongStep,_that.leanStep,_that.moneySmall,_that.moneyLarge,_that.heatMoneySmall,_that.heatMoneyLarge,_that.heatRider,_that.heatIncorruptibleRefusal,_that.heatDecayPerWeek,_that.journalistBase,_that.journalistPerHeat,_that.journalistMax,_that.journalistHeatFloor,_that.scandalOpinionPerSeverity,_that.scandalHeatRelief,_that.disgraceSeverity,_that.disgraceSeverityPerTier,_that.brokenPromiseTrust,_that.electionOpinionFactor,_that.electionMoneyDivisor,_that.electionMoneyCaps,_that.endorsementPoints,_that.scandalElectionPenalty,_that.scandalRepeat,_that.populistJobsBelow,_that.populistCostAbove,_that.populistPenalty,_that.electionNoise,_that.endorsementTrust,_that.startMoney,_that.startOpinion,_that.incorruptibleRefusalTrust,_that.moneyLargeLean,_that.brokenDonorPromiseOpinion,_that.dirtyDonationHeat,_that.scandalIncorruptibleTrust,_that.dirtyDonationSeverity,_that.billPassedOpinion,_that.billFailedOpinion,_that.campaignRepeatDecay,_that.weeksTier2,_that.weeksTier3,_that.carryFactor,_that.careerWinScore,_that.cleanEvidenceMax,_that.kingmakerFavours,_that.promotionMoney,_that.promotionOpinionBlend,_that.maxReturningDonors,_that.donorsPerTier,_that.digBaseChance,_that.digPerMoney,_that.digTierPenalty,_that.digTieBonus,_that.digMaxChance,_that.digSpends,_that.digTieTrust,_that.leakTrust,_that.leakOpinion,_that.threatLean,_that.threatTrust,_that.threatSeverity,_that.threatLeakChance,_that.buryTrust,_that.betrayalTrust,_that.dirtJournalistTrust,_that.journalistTrustFactor,_that.journalistTierBase,_that.factionTieChance,_that.payJournalistCost,_that.payJournalistSeverity,_that.rivalDigChance,_that.leakedChanceBonus,_that.rivalDestroySeverity,_that.draftActionCost,_that.siteLeanByClout,_that.siteMoodPerSize,_that.siteTurnout,_that.siteElectionFactor,_that.siteCourierOpinion,_that.siteHarmFactor,_that.siteEvidenceBurden,_that.organiseChance,_that.organiseMood,_that.organiseOpinion,_that.potPerWeek,_that.potMax,_that.donorCut,_that.dealSeverity,_that.dealHeat,_that.dealPublishChance,_that.allyShare,_that.factionFundTrust,_that.factionBrokenTrust,_that.whipLean,_that.defyWhipMoney,_that.defyWhipLoyalty,_that.partyEndorseLoyaltyMin,_that.partyLoyaltyStart,_that.partyLoyaltyElectionFactor,_that.mediaFriendlyTrust,_that.mediaCampaignBoost,_that.mediaHostileOpinion,_that.mediaPriceTrust,_that.debateQuestions,_that.debateFactor,_that.debateAttackStrong,_that.debateAttackWeak,_that.debateAttackBackfire,_that.debateDefendPerBill,_that.debateDefendPerScore,_that.debateDefendBase,_that.debatePromiseGood,_that.debatePromiseWeak,_that.debateEvade,_that.debateEvadeScandal,_that.debateAppealGood,_that.debateAppealWeak);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int actionsPerWeek,  int weeksTier1,  int maxExchanges,  int leanPerTagPoint,  int trustToLeanDivisor,  int priceMetBonus,  int favourPromisedLean,  int favourCalledLean,  int appealGood,  int appealBad,  double appealBackfireChance,  int rapportTrust,  double voterFearFactor,  int crisisClauseBonus,  int strongStep,  int leanStep,  int moneySmall,  int moneyLarge,  int heatMoneySmall,  int heatMoneyLarge,  int heatRider,  int heatIncorruptibleRefusal,  int heatDecayPerWeek,  double journalistBase,  double journalistPerHeat,  double journalistMax,  int journalistHeatFloor,  int scandalOpinionPerSeverity,  int scandalHeatRelief,  int disgraceSeverity,  int disgraceSeverityPerTier,  int brokenPromiseTrust,  double electionOpinionFactor,  int electionMoneyDivisor,  List<int> electionMoneyCaps,  int endorsementPoints,  int scandalElectionPenalty,  double scandalRepeat,  int populistJobsBelow,  int populistCostAbove,  int populistPenalty,  int electionNoise,  int endorsementTrust,  int startMoney,  int startOpinion,  int incorruptibleRefusalTrust,  int moneyLargeLean,  int brokenDonorPromiseOpinion,  int dirtyDonationHeat,  int scandalIncorruptibleTrust,  int dirtyDonationSeverity,  int billPassedOpinion,  int billFailedOpinion,  double campaignRepeatDecay,  int weeksTier2,  int weeksTier3,  double carryFactor,  int careerWinScore,  int cleanEvidenceMax,  int kingmakerFavours,  int promotionMoney,  double promotionOpinionBlend,  int maxReturningDonors,  int donorsPerTier,  double digBaseChance,  double digPerMoney,  double digTierPenalty,  double digTieBonus,  double digMaxChance,  List<int> digSpends,  int digTieTrust,  int leakTrust,  int leakOpinion,  int threatLean,  int threatTrust,  int threatSeverity,  double threatLeakChance,  int buryTrust,  int betrayalTrust,  int dirtJournalistTrust,  double journalistTrustFactor,  List<double> journalistTierBase,  double factionTieChance,  int payJournalistCost,  int payJournalistSeverity,  double rivalDigChance,  double leakedChanceBonus,  int rivalDestroySeverity,  int draftActionCost,  List<int> siteLeanByClout,  int siteMoodPerSize,  List<double> siteTurnout,  double siteElectionFactor,  int siteCourierOpinion,  double siteHarmFactor,  int siteEvidenceBurden,  double organiseChance,  int organiseMood,  int organiseOpinion,  int potPerWeek,  int potMax,  double donorCut,  int dealSeverity,  int dealHeat,  double dealPublishChance,  double allyShare,  int factionFundTrust,  int factionBrokenTrust,  int whipLean,  int defyWhipMoney,  int defyWhipLoyalty,  int partyEndorseLoyaltyMin,  int partyLoyaltyStart,  double partyLoyaltyElectionFactor,  int mediaFriendlyTrust,  double mediaCampaignBoost,  int mediaHostileOpinion,  int mediaPriceTrust,  int debateQuestions,  double debateFactor,  int debateAttackStrong,  int debateAttackWeak,  int debateAttackBackfire,  int debateDefendPerBill,  double debateDefendPerScore,  int debateDefendBase,  int debatePromiseGood,  int debatePromiseWeak,  int debateEvade,  int debateEvadeScandal,  int debateAppealGood,  int debateAppealWeak)?  $default,) {final _that = this;
switch (_that) {
case _Tunables() when $default != null:
return $default(_that.actionsPerWeek,_that.weeksTier1,_that.maxExchanges,_that.leanPerTagPoint,_that.trustToLeanDivisor,_that.priceMetBonus,_that.favourPromisedLean,_that.favourCalledLean,_that.appealGood,_that.appealBad,_that.appealBackfireChance,_that.rapportTrust,_that.voterFearFactor,_that.crisisClauseBonus,_that.strongStep,_that.leanStep,_that.moneySmall,_that.moneyLarge,_that.heatMoneySmall,_that.heatMoneyLarge,_that.heatRider,_that.heatIncorruptibleRefusal,_that.heatDecayPerWeek,_that.journalistBase,_that.journalistPerHeat,_that.journalistMax,_that.journalistHeatFloor,_that.scandalOpinionPerSeverity,_that.scandalHeatRelief,_that.disgraceSeverity,_that.disgraceSeverityPerTier,_that.brokenPromiseTrust,_that.electionOpinionFactor,_that.electionMoneyDivisor,_that.electionMoneyCaps,_that.endorsementPoints,_that.scandalElectionPenalty,_that.scandalRepeat,_that.populistJobsBelow,_that.populistCostAbove,_that.populistPenalty,_that.electionNoise,_that.endorsementTrust,_that.startMoney,_that.startOpinion,_that.incorruptibleRefusalTrust,_that.moneyLargeLean,_that.brokenDonorPromiseOpinion,_that.dirtyDonationHeat,_that.scandalIncorruptibleTrust,_that.dirtyDonationSeverity,_that.billPassedOpinion,_that.billFailedOpinion,_that.campaignRepeatDecay,_that.weeksTier2,_that.weeksTier3,_that.carryFactor,_that.careerWinScore,_that.cleanEvidenceMax,_that.kingmakerFavours,_that.promotionMoney,_that.promotionOpinionBlend,_that.maxReturningDonors,_that.donorsPerTier,_that.digBaseChance,_that.digPerMoney,_that.digTierPenalty,_that.digTieBonus,_that.digMaxChance,_that.digSpends,_that.digTieTrust,_that.leakTrust,_that.leakOpinion,_that.threatLean,_that.threatTrust,_that.threatSeverity,_that.threatLeakChance,_that.buryTrust,_that.betrayalTrust,_that.dirtJournalistTrust,_that.journalistTrustFactor,_that.journalistTierBase,_that.factionTieChance,_that.payJournalistCost,_that.payJournalistSeverity,_that.rivalDigChance,_that.leakedChanceBonus,_that.rivalDestroySeverity,_that.draftActionCost,_that.siteLeanByClout,_that.siteMoodPerSize,_that.siteTurnout,_that.siteElectionFactor,_that.siteCourierOpinion,_that.siteHarmFactor,_that.siteEvidenceBurden,_that.organiseChance,_that.organiseMood,_that.organiseOpinion,_that.potPerWeek,_that.potMax,_that.donorCut,_that.dealSeverity,_that.dealHeat,_that.dealPublishChance,_that.allyShare,_that.factionFundTrust,_that.factionBrokenTrust,_that.whipLean,_that.defyWhipMoney,_that.defyWhipLoyalty,_that.partyEndorseLoyaltyMin,_that.partyLoyaltyStart,_that.partyLoyaltyElectionFactor,_that.mediaFriendlyTrust,_that.mediaCampaignBoost,_that.mediaHostileOpinion,_that.mediaPriceTrust,_that.debateQuestions,_that.debateFactor,_that.debateAttackStrong,_that.debateAttackWeak,_that.debateAttackBackfire,_that.debateDefendPerBill,_that.debateDefendPerScore,_that.debateDefendBase,_that.debatePromiseGood,_that.debatePromiseWeak,_that.debateEvade,_that.debateEvadeScandal,_that.debateAppealGood,_that.debateAppealWeak);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Tunables implements Tunables {
  const _Tunables({this.actionsPerWeek = 3, this.weeksTier1 = 5, this.maxExchanges = 6, this.leanPerTagPoint = 6, this.trustToLeanDivisor = 10, this.priceMetBonus = 40, this.favourPromisedLean = 25, this.favourCalledLean = 50, this.appealGood = 8, this.appealBad = -4, this.appealBackfireChance = 0.3, this.rapportTrust = 5, this.voterFearFactor = 0.6, this.crisisClauseBonus = 15, this.strongStep = 40, this.leanStep = 10, this.moneySmall = 5, this.moneyLarge = 15, this.heatMoneySmall = 10, this.heatMoneyLarge = 20, this.heatRider = 5, this.heatIncorruptibleRefusal = 15, this.heatDecayPerWeek = 5, this.journalistBase = 0.0, this.journalistPerHeat = 0.006, this.journalistMax = 0.6, this.journalistHeatFloor = 20, this.scandalOpinionPerSeverity = 8, this.scandalHeatRelief = 20, this.disgraceSeverity = 8, this.disgraceSeverityPerTier = 0, this.brokenPromiseTrust = -40, this.electionOpinionFactor = 0.6, this.electionMoneyDivisor = 2,  List<int> electionMoneyCaps = const [10, 10, 10], this.endorsementPoints = 3, this.scandalElectionPenalty = 4, this.scandalRepeat = 1.0, this.populistJobsBelow = 50, this.populistCostAbove = 60, this.populistPenalty = 6, this.electionNoise = 3, this.endorsementTrust = 30, this.startMoney = 5, this.startOpinion = 50, this.incorruptibleRefusalTrust = -30, this.moneyLargeLean = 10, this.brokenDonorPromiseOpinion = -5, this.dirtyDonationHeat = 10, this.scandalIncorruptibleTrust = -15, this.dirtyDonationSeverity = 2, this.billPassedOpinion = 4, this.billFailedOpinion = 4, this.campaignRepeatDecay = 0.5, this.weeksTier2 = 6, this.weeksTier3 = 7, this.carryFactor = 0.25, this.careerWinScore = 60, this.cleanEvidenceMax = 2, this.kingmakerFavours = 2, this.promotionMoney = 5, this.promotionOpinionBlend = 0.5, this.maxReturningDonors = 2, this.donorsPerTier = 6, this.digBaseChance = 0.35, this.digPerMoney = 0.04, this.digTierPenalty = 0.1, this.digTieBonus = 0.15, this.digMaxChance = 0.85,  List<int> digSpends = const [0, 5, 10], this.digTieTrust = 30, this.leakTrust = -30, this.leakOpinion = 2, this.threatLean = 60, this.threatTrust = -50, this.threatSeverity = 3, this.threatLeakChance = 0.25, this.buryTrust = 15, this.betrayalTrust = -30, this.dirtJournalistTrust = 10, this.journalistTrustFactor = 0.004,  List<double> journalistTierBase = const [0.0, 0.05, 0.1], this.factionTieChance = 0.5, this.payJournalistCost = 20, this.payJournalistSeverity = 3, this.rivalDigChance = 0.15, this.leakedChanceBonus = 0.25, this.rivalDestroySeverity = 3, this.draftActionCost = 1,  List<int> siteLeanByClout = const [5, 8, 10], this.siteMoodPerSize = 15,  List<double> siteTurnout = const [0.4, 0.7, 1.0], this.siteElectionFactor = 0.3, this.siteCourierOpinion = 3, this.siteHarmFactor = 0.5, this.siteEvidenceBurden = 2, this.organiseChance = 0.15, this.organiseMood = -30, this.organiseOpinion = 3, this.potPerWeek = 4, this.potMax = 12, this.donorCut = 1 / 3, this.dealSeverity = 2, this.dealHeat = 10, this.dealPublishChance = 0.0, this.allyShare = 0.3, this.factionFundTrust = 5, this.factionBrokenTrust = -10, this.whipLean = 30, this.defyWhipMoney = 5, this.defyWhipLoyalty = -20, this.partyEndorseLoyaltyMin = 40, this.partyLoyaltyStart = 60, this.partyLoyaltyElectionFactor = 0.1, this.mediaFriendlyTrust = 30, this.mediaCampaignBoost = 1.5, this.mediaHostileOpinion = -1, this.mediaPriceTrust = 20, this.debateQuestions = 3, this.debateFactor = 0.2, this.debateAttackStrong = 20, this.debateAttackWeak = -3, this.debateAttackBackfire = -15, this.debateDefendPerBill = 5, this.debateDefendPerScore = 0.15, this.debateDefendBase = 8, this.debatePromiseGood = 15, this.debatePromiseWeak = -3, this.debateEvade = 3, this.debateEvadeScandal = -8, this.debateAppealGood = 15, this.debateAppealWeak = -3}): _electionMoneyCaps = electionMoneyCaps,_digSpends = digSpends,_journalistTierBase = journalistTierBase,_siteLeanByClout = siteLeanByClout,_siteTurnout = siteTurnout;
  factory _Tunables.fromJson(Map<String, dynamic> json) => _$TunablesFromJson(json);

@override@JsonKey() final  int actionsPerWeek;
@override@JsonKey() final  int weeksTier1;
@override@JsonKey() final  int maxExchanges;
@override@JsonKey() final  int leanPerTagPoint;
@override@JsonKey() final  int trustToLeanDivisor;
@override@JsonKey() final  int priceMetBonus;
@override@JsonKey() final  int favourPromisedLean;
@override@JsonKey() final  int favourCalledLean;
@override@JsonKey() final  int appealGood;
@override@JsonKey() final  int appealBad;
@override@JsonKey() final  double appealBackfireChance;
@override@JsonKey() final  int rapportTrust;
@override@JsonKey() final  double voterFearFactor;
@override@JsonKey() final  int crisisClauseBonus;
@override@JsonKey() final  int strongStep;
@override@JsonKey() final  int leanStep;
@override@JsonKey() final  int moneySmall;
@override@JsonKey() final  int moneyLarge;
@override@JsonKey() final  int heatMoneySmall;
@override@JsonKey() final  int heatMoneyLarge;
@override@JsonKey() final  int heatRider;
@override@JsonKey() final  int heatIncorruptibleRefusal;
@override@JsonKey() final  int heatDecayPerWeek;
@override@JsonKey() final  double journalistBase;
@override@JsonKey() final  double journalistPerHeat;
@override@JsonKey() final  double journalistMax;
@override@JsonKey() final  int journalistHeatFloor;
@override@JsonKey() final  int scandalOpinionPerSeverity;
@override@JsonKey() final  int scandalHeatRelief;
@override@JsonKey() final  int disgraceSeverity;
/// Extra scandal severity a career weathers per tier above the first:
/// see [TunablesTiers.disgraceAt].
@override@JsonKey() final  int disgraceSeverityPerTier;
@override@JsonKey() final  int brokenPromiseTrust;
@override@JsonKey() final  double electionOpinionFactor;
@override@JsonKey() final  int electionMoneyDivisor;
/// Most vote share campaign money can buy, per tier (index 0 is tier 1).
 final  List<int> _electionMoneyCaps;
/// Most vote share campaign money can buy, per tier (index 0 is tier 1).
@override@JsonKey() List<int> get electionMoneyCaps {
  if (_electionMoneyCaps is EqualUnmodifiableListView) return _electionMoneyCaps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_electionMoneyCaps);
}

@override@JsonKey() final  int endorsementPoints;
@override@JsonKey() final  int scandalElectionPenalty;
/// What a story costs in opinion and at the election, as a share of the
/// full price, when the player already had one this term.
@override@JsonKey() final  double scandalRepeat;
@override@JsonKey() final  int populistJobsBelow;
@override@JsonKey() final  int populistCostAbove;
@override@JsonKey() final  int populistPenalty;
@override@JsonKey() final  int electionNoise;
@override@JsonKey() final  int endorsementTrust;
@override@JsonKey() final  int startMoney;
@override@JsonKey() final  int startOpinion;
@override@JsonKey() final  int incorruptibleRefusalTrust;
@override@JsonKey() final  int moneyLargeLean;
@override@JsonKey() final  int brokenDonorPromiseOpinion;
@override@JsonKey() final  int dirtyDonationHeat;
@override@JsonKey() final  int scandalIncorruptibleTrust;
@override@JsonKey() final  int dirtyDonationSeverity;
@override@JsonKey() final  int billPassedOpinion;
@override@JsonKey() final  int billFailedOpinion;
@override@JsonKey() final  double campaignRepeatDecay;
@override@JsonKey() final  int weeksTier2;
@override@JsonKey() final  int weeksTier3;
@override@JsonKey() final  double carryFactor;
@override@JsonKey() final  int careerWinScore;
@override@JsonKey() final  int cleanEvidenceMax;
/// Favours still owed to the player that make a completed career below
/// the win a kingmaker's.
@override@JsonKey() final  int kingmakerFavours;
@override@JsonKey() final  int promotionMoney;
@override@JsonKey() final  double promotionOpinionBlend;
/// Old councillors who may come back as the next tier's donors.
@override@JsonKey() final  int maxReturningDonors;
/// Donors drawn from a tier's pool into each career, at its start and
/// at each promotion.
@override@JsonKey() final  int donorsPerTier;
@override@JsonKey() final  double digBaseChance;
@override@JsonKey() final  double digPerMoney;
@override@JsonKey() final  double digTierPenalty;
@override@JsonKey() final  double digTieBonus;
@override@JsonKey() final  double digMaxChance;
 final  List<int> _digSpends;
@override@JsonKey() List<int> get digSpends {
  if (_digSpends is EqualUnmodifiableListView) return _digSpends;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_digSpends);
}

@override@JsonKey() final  int digTieTrust;
@override@JsonKey() final  int leakTrust;
@override@JsonKey() final  int leakOpinion;
@override@JsonKey() final  int threatLean;
@override@JsonKey() final  int threatTrust;
@override@JsonKey() final  int threatSeverity;
@override@JsonKey() final  double threatLeakChance;
@override@JsonKey() final  int buryTrust;
/// Extra trust lost, on top of `leakTrust`, by someone whose secret the
/// player promised to bury and then leaked or fed to the press.
@override@JsonKey() final  int betrayalTrust;
@override@JsonKey() final  int dirtJournalistTrust;
@override@JsonKey() final  double journalistTrustFactor;
/// Journalist base chance per tier (index 0 is tier 1).
 final  List<double> _journalistTierBase;
/// Journalist base chance per tier (index 0 is tier 1).
@override@JsonKey() List<double> get journalistTierBase {
  if (_journalistTierBase is EqualUnmodifiableListView) return _journalistTierBase;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_journalistTierBase);
}

@override@JsonKey() final  double factionTieChance;
@override@JsonKey() final  int payJournalistCost;
@override@JsonKey() final  int payJournalistSeverity;
@override@JsonKey() final  double rivalDigChance;
@override@JsonKey() final  double leakedChanceBonus;
@override@JsonKey() final  int rivalDestroySeverity;
@override@JsonKey() final  int draftActionCost;
 final  List<int> _siteLeanByClout;
@override@JsonKey() List<int> get siteLeanByClout {
  if (_siteLeanByClout is EqualUnmodifiableListView) return _siteLeanByClout;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_siteLeanByClout);
}

@override@JsonKey() final  int siteMoodPerSize;
 final  List<double> _siteTurnout;
@override@JsonKey() List<double> get siteTurnout {
  if (_siteTurnout is EqualUnmodifiableListView) return _siteTurnout;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_siteTurnout);
}

@override@JsonKey() final  double siteElectionFactor;
@override@JsonKey() final  int siteCourierOpinion;
@override@JsonKey() final  double siteHarmFactor;
@override@JsonKey() final  int siteEvidenceBurden;
@override@JsonKey() final  double organiseChance;
@override@JsonKey() final  int organiseMood;
@override@JsonKey() final  int organiseOpinion;
@override@JsonKey() final  int potPerWeek;
@override@JsonKey() final  int potMax;
@override@JsonKey() final  double donorCut;
@override@JsonKey() final  int dealSeverity;
@override@JsonKey() final  int dealHeat;
@override@JsonKey() final  double dealPublishChance;
@override@JsonKey() final  double allyShare;
@override@JsonKey() final  int factionFundTrust;
@override@JsonKey() final  int factionBrokenTrust;
@override@JsonKey() final  int whipLean;
@override@JsonKey() final  int defyWhipMoney;
@override@JsonKey() final  int defyWhipLoyalty;
@override@JsonKey() final  int partyEndorseLoyaltyMin;
@override@JsonKey() final  int partyLoyaltyStart;
@override@JsonKey() final  double partyLoyaltyElectionFactor;
@override@JsonKey() final  int mediaFriendlyTrust;
@override@JsonKey() final  double mediaCampaignBoost;
@override@JsonKey() final  int mediaHostileOpinion;
@override@JsonKey() final  int mediaPriceTrust;
@override@JsonKey() final  int debateQuestions;
@override@JsonKey() final  double debateFactor;
/// Attack: with dirt on the rival, without, and when your own scandals
/// outnumber theirs.
@override@JsonKey() final  int debateAttackStrong;
@override@JsonKey() final  int debateAttackWeak;
@override@JsonKey() final  int debateAttackBackfire;
/// Defend record: per player bill passed this tier, per point of the
/// last tier score, less a base.
@override@JsonKey() final  int debateDefendPerBill;
@override@JsonKey() final  double debateDefendPerScore;
@override@JsonKey() final  int debateDefendBase;
@override@JsonKey() final  int debatePromiseGood;
@override@JsonKey() final  int debatePromiseWeak;
/// Evade: safe, unless a scandal of yours broke this tier.
@override@JsonKey() final  int debateEvade;
@override@JsonKey() final  int debateEvadeScandal;
@override@JsonKey() final  int debateAppealGood;
@override@JsonKey() final  int debateAppealWeak;

/// Create a copy of Tunables
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TunablesCopyWith<_Tunables> get copyWith => __$TunablesCopyWithImpl<_Tunables>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TunablesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Tunables&&(identical(other.actionsPerWeek, actionsPerWeek) || other.actionsPerWeek == actionsPerWeek)&&(identical(other.weeksTier1, weeksTier1) || other.weeksTier1 == weeksTier1)&&(identical(other.maxExchanges, maxExchanges) || other.maxExchanges == maxExchanges)&&(identical(other.leanPerTagPoint, leanPerTagPoint) || other.leanPerTagPoint == leanPerTagPoint)&&(identical(other.trustToLeanDivisor, trustToLeanDivisor) || other.trustToLeanDivisor == trustToLeanDivisor)&&(identical(other.priceMetBonus, priceMetBonus) || other.priceMetBonus == priceMetBonus)&&(identical(other.favourPromisedLean, favourPromisedLean) || other.favourPromisedLean == favourPromisedLean)&&(identical(other.favourCalledLean, favourCalledLean) || other.favourCalledLean == favourCalledLean)&&(identical(other.appealGood, appealGood) || other.appealGood == appealGood)&&(identical(other.appealBad, appealBad) || other.appealBad == appealBad)&&(identical(other.appealBackfireChance, appealBackfireChance) || other.appealBackfireChance == appealBackfireChance)&&(identical(other.rapportTrust, rapportTrust) || other.rapportTrust == rapportTrust)&&(identical(other.voterFearFactor, voterFearFactor) || other.voterFearFactor == voterFearFactor)&&(identical(other.crisisClauseBonus, crisisClauseBonus) || other.crisisClauseBonus == crisisClauseBonus)&&(identical(other.strongStep, strongStep) || other.strongStep == strongStep)&&(identical(other.leanStep, leanStep) || other.leanStep == leanStep)&&(identical(other.moneySmall, moneySmall) || other.moneySmall == moneySmall)&&(identical(other.moneyLarge, moneyLarge) || other.moneyLarge == moneyLarge)&&(identical(other.heatMoneySmall, heatMoneySmall) || other.heatMoneySmall == heatMoneySmall)&&(identical(other.heatMoneyLarge, heatMoneyLarge) || other.heatMoneyLarge == heatMoneyLarge)&&(identical(other.heatRider, heatRider) || other.heatRider == heatRider)&&(identical(other.heatIncorruptibleRefusal, heatIncorruptibleRefusal) || other.heatIncorruptibleRefusal == heatIncorruptibleRefusal)&&(identical(other.heatDecayPerWeek, heatDecayPerWeek) || other.heatDecayPerWeek == heatDecayPerWeek)&&(identical(other.journalistBase, journalistBase) || other.journalistBase == journalistBase)&&(identical(other.journalistPerHeat, journalistPerHeat) || other.journalistPerHeat == journalistPerHeat)&&(identical(other.journalistMax, journalistMax) || other.journalistMax == journalistMax)&&(identical(other.journalistHeatFloor, journalistHeatFloor) || other.journalistHeatFloor == journalistHeatFloor)&&(identical(other.scandalOpinionPerSeverity, scandalOpinionPerSeverity) || other.scandalOpinionPerSeverity == scandalOpinionPerSeverity)&&(identical(other.scandalHeatRelief, scandalHeatRelief) || other.scandalHeatRelief == scandalHeatRelief)&&(identical(other.disgraceSeverity, disgraceSeverity) || other.disgraceSeverity == disgraceSeverity)&&(identical(other.disgraceSeverityPerTier, disgraceSeverityPerTier) || other.disgraceSeverityPerTier == disgraceSeverityPerTier)&&(identical(other.brokenPromiseTrust, brokenPromiseTrust) || other.brokenPromiseTrust == brokenPromiseTrust)&&(identical(other.electionOpinionFactor, electionOpinionFactor) || other.electionOpinionFactor == electionOpinionFactor)&&(identical(other.electionMoneyDivisor, electionMoneyDivisor) || other.electionMoneyDivisor == electionMoneyDivisor)&&const DeepCollectionEquality().equals(other.electionMoneyCaps, _electionMoneyCaps)&&(identical(other.endorsementPoints, endorsementPoints) || other.endorsementPoints == endorsementPoints)&&(identical(other.scandalElectionPenalty, scandalElectionPenalty) || other.scandalElectionPenalty == scandalElectionPenalty)&&(identical(other.scandalRepeat, scandalRepeat) || other.scandalRepeat == scandalRepeat)&&(identical(other.populistJobsBelow, populistJobsBelow) || other.populistJobsBelow == populistJobsBelow)&&(identical(other.populistCostAbove, populistCostAbove) || other.populistCostAbove == populistCostAbove)&&(identical(other.populistPenalty, populistPenalty) || other.populistPenalty == populistPenalty)&&(identical(other.electionNoise, electionNoise) || other.electionNoise == electionNoise)&&(identical(other.endorsementTrust, endorsementTrust) || other.endorsementTrust == endorsementTrust)&&(identical(other.startMoney, startMoney) || other.startMoney == startMoney)&&(identical(other.startOpinion, startOpinion) || other.startOpinion == startOpinion)&&(identical(other.incorruptibleRefusalTrust, incorruptibleRefusalTrust) || other.incorruptibleRefusalTrust == incorruptibleRefusalTrust)&&(identical(other.moneyLargeLean, moneyLargeLean) || other.moneyLargeLean == moneyLargeLean)&&(identical(other.brokenDonorPromiseOpinion, brokenDonorPromiseOpinion) || other.brokenDonorPromiseOpinion == brokenDonorPromiseOpinion)&&(identical(other.dirtyDonationHeat, dirtyDonationHeat) || other.dirtyDonationHeat == dirtyDonationHeat)&&(identical(other.scandalIncorruptibleTrust, scandalIncorruptibleTrust) || other.scandalIncorruptibleTrust == scandalIncorruptibleTrust)&&(identical(other.dirtyDonationSeverity, dirtyDonationSeverity) || other.dirtyDonationSeverity == dirtyDonationSeverity)&&(identical(other.billPassedOpinion, billPassedOpinion) || other.billPassedOpinion == billPassedOpinion)&&(identical(other.billFailedOpinion, billFailedOpinion) || other.billFailedOpinion == billFailedOpinion)&&(identical(other.campaignRepeatDecay, campaignRepeatDecay) || other.campaignRepeatDecay == campaignRepeatDecay)&&(identical(other.weeksTier2, weeksTier2) || other.weeksTier2 == weeksTier2)&&(identical(other.weeksTier3, weeksTier3) || other.weeksTier3 == weeksTier3)&&(identical(other.carryFactor, carryFactor) || other.carryFactor == carryFactor)&&(identical(other.careerWinScore, careerWinScore) || other.careerWinScore == careerWinScore)&&(identical(other.cleanEvidenceMax, cleanEvidenceMax) || other.cleanEvidenceMax == cleanEvidenceMax)&&(identical(other.kingmakerFavours, kingmakerFavours) || other.kingmakerFavours == kingmakerFavours)&&(identical(other.promotionMoney, promotionMoney) || other.promotionMoney == promotionMoney)&&(identical(other.promotionOpinionBlend, promotionOpinionBlend) || other.promotionOpinionBlend == promotionOpinionBlend)&&(identical(other.maxReturningDonors, maxReturningDonors) || other.maxReturningDonors == maxReturningDonors)&&(identical(other.donorsPerTier, donorsPerTier) || other.donorsPerTier == donorsPerTier)&&(identical(other.digBaseChance, digBaseChance) || other.digBaseChance == digBaseChance)&&(identical(other.digPerMoney, digPerMoney) || other.digPerMoney == digPerMoney)&&(identical(other.digTierPenalty, digTierPenalty) || other.digTierPenalty == digTierPenalty)&&(identical(other.digTieBonus, digTieBonus) || other.digTieBonus == digTieBonus)&&(identical(other.digMaxChance, digMaxChance) || other.digMaxChance == digMaxChance)&&const DeepCollectionEquality().equals(other.digSpends, _digSpends)&&(identical(other.digTieTrust, digTieTrust) || other.digTieTrust == digTieTrust)&&(identical(other.leakTrust, leakTrust) || other.leakTrust == leakTrust)&&(identical(other.leakOpinion, leakOpinion) || other.leakOpinion == leakOpinion)&&(identical(other.threatLean, threatLean) || other.threatLean == threatLean)&&(identical(other.threatTrust, threatTrust) || other.threatTrust == threatTrust)&&(identical(other.threatSeverity, threatSeverity) || other.threatSeverity == threatSeverity)&&(identical(other.threatLeakChance, threatLeakChance) || other.threatLeakChance == threatLeakChance)&&(identical(other.buryTrust, buryTrust) || other.buryTrust == buryTrust)&&(identical(other.betrayalTrust, betrayalTrust) || other.betrayalTrust == betrayalTrust)&&(identical(other.dirtJournalistTrust, dirtJournalistTrust) || other.dirtJournalistTrust == dirtJournalistTrust)&&(identical(other.journalistTrustFactor, journalistTrustFactor) || other.journalistTrustFactor == journalistTrustFactor)&&const DeepCollectionEquality().equals(other.journalistTierBase, _journalistTierBase)&&(identical(other.factionTieChance, factionTieChance) || other.factionTieChance == factionTieChance)&&(identical(other.payJournalistCost, payJournalistCost) || other.payJournalistCost == payJournalistCost)&&(identical(other.payJournalistSeverity, payJournalistSeverity) || other.payJournalistSeverity == payJournalistSeverity)&&(identical(other.rivalDigChance, rivalDigChance) || other.rivalDigChance == rivalDigChance)&&(identical(other.leakedChanceBonus, leakedChanceBonus) || other.leakedChanceBonus == leakedChanceBonus)&&(identical(other.rivalDestroySeverity, rivalDestroySeverity) || other.rivalDestroySeverity == rivalDestroySeverity)&&(identical(other.draftActionCost, draftActionCost) || other.draftActionCost == draftActionCost)&&const DeepCollectionEquality().equals(other.siteLeanByClout, _siteLeanByClout)&&(identical(other.siteMoodPerSize, siteMoodPerSize) || other.siteMoodPerSize == siteMoodPerSize)&&const DeepCollectionEquality().equals(other.siteTurnout, _siteTurnout)&&(identical(other.siteElectionFactor, siteElectionFactor) || other.siteElectionFactor == siteElectionFactor)&&(identical(other.siteCourierOpinion, siteCourierOpinion) || other.siteCourierOpinion == siteCourierOpinion)&&(identical(other.siteHarmFactor, siteHarmFactor) || other.siteHarmFactor == siteHarmFactor)&&(identical(other.siteEvidenceBurden, siteEvidenceBurden) || other.siteEvidenceBurden == siteEvidenceBurden)&&(identical(other.organiseChance, organiseChance) || other.organiseChance == organiseChance)&&(identical(other.organiseMood, organiseMood) || other.organiseMood == organiseMood)&&(identical(other.organiseOpinion, organiseOpinion) || other.organiseOpinion == organiseOpinion)&&(identical(other.potPerWeek, potPerWeek) || other.potPerWeek == potPerWeek)&&(identical(other.potMax, potMax) || other.potMax == potMax)&&(identical(other.donorCut, donorCut) || other.donorCut == donorCut)&&(identical(other.dealSeverity, dealSeverity) || other.dealSeverity == dealSeverity)&&(identical(other.dealHeat, dealHeat) || other.dealHeat == dealHeat)&&(identical(other.dealPublishChance, dealPublishChance) || other.dealPublishChance == dealPublishChance)&&(identical(other.allyShare, allyShare) || other.allyShare == allyShare)&&(identical(other.factionFundTrust, factionFundTrust) || other.factionFundTrust == factionFundTrust)&&(identical(other.factionBrokenTrust, factionBrokenTrust) || other.factionBrokenTrust == factionBrokenTrust)&&(identical(other.whipLean, whipLean) || other.whipLean == whipLean)&&(identical(other.defyWhipMoney, defyWhipMoney) || other.defyWhipMoney == defyWhipMoney)&&(identical(other.defyWhipLoyalty, defyWhipLoyalty) || other.defyWhipLoyalty == defyWhipLoyalty)&&(identical(other.partyEndorseLoyaltyMin, partyEndorseLoyaltyMin) || other.partyEndorseLoyaltyMin == partyEndorseLoyaltyMin)&&(identical(other.partyLoyaltyStart, partyLoyaltyStart) || other.partyLoyaltyStart == partyLoyaltyStart)&&(identical(other.partyLoyaltyElectionFactor, partyLoyaltyElectionFactor) || other.partyLoyaltyElectionFactor == partyLoyaltyElectionFactor)&&(identical(other.mediaFriendlyTrust, mediaFriendlyTrust) || other.mediaFriendlyTrust == mediaFriendlyTrust)&&(identical(other.mediaCampaignBoost, mediaCampaignBoost) || other.mediaCampaignBoost == mediaCampaignBoost)&&(identical(other.mediaHostileOpinion, mediaHostileOpinion) || other.mediaHostileOpinion == mediaHostileOpinion)&&(identical(other.mediaPriceTrust, mediaPriceTrust) || other.mediaPriceTrust == mediaPriceTrust)&&(identical(other.debateQuestions, debateQuestions) || other.debateQuestions == debateQuestions)&&(identical(other.debateFactor, debateFactor) || other.debateFactor == debateFactor)&&(identical(other.debateAttackStrong, debateAttackStrong) || other.debateAttackStrong == debateAttackStrong)&&(identical(other.debateAttackWeak, debateAttackWeak) || other.debateAttackWeak == debateAttackWeak)&&(identical(other.debateAttackBackfire, debateAttackBackfire) || other.debateAttackBackfire == debateAttackBackfire)&&(identical(other.debateDefendPerBill, debateDefendPerBill) || other.debateDefendPerBill == debateDefendPerBill)&&(identical(other.debateDefendPerScore, debateDefendPerScore) || other.debateDefendPerScore == debateDefendPerScore)&&(identical(other.debateDefendBase, debateDefendBase) || other.debateDefendBase == debateDefendBase)&&(identical(other.debatePromiseGood, debatePromiseGood) || other.debatePromiseGood == debatePromiseGood)&&(identical(other.debatePromiseWeak, debatePromiseWeak) || other.debatePromiseWeak == debatePromiseWeak)&&(identical(other.debateEvade, debateEvade) || other.debateEvade == debateEvade)&&(identical(other.debateEvadeScandal, debateEvadeScandal) || other.debateEvadeScandal == debateEvadeScandal)&&(identical(other.debateAppealGood, debateAppealGood) || other.debateAppealGood == debateAppealGood)&&(identical(other.debateAppealWeak, debateAppealWeak) || other.debateAppealWeak == debateAppealWeak));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,actionsPerWeek,weeksTier1,maxExchanges,leanPerTagPoint,trustToLeanDivisor,priceMetBonus,favourPromisedLean,favourCalledLean,appealGood,appealBad,appealBackfireChance,rapportTrust,voterFearFactor,crisisClauseBonus,strongStep,leanStep,moneySmall,moneyLarge,heatMoneySmall,heatMoneyLarge,heatRider,heatIncorruptibleRefusal,heatDecayPerWeek,journalistBase,journalistPerHeat,journalistMax,journalistHeatFloor,scandalOpinionPerSeverity,scandalHeatRelief,disgraceSeverity,disgraceSeverityPerTier,brokenPromiseTrust,electionOpinionFactor,electionMoneyDivisor,const DeepCollectionEquality().hash(_electionMoneyCaps),endorsementPoints,scandalElectionPenalty,scandalRepeat,populistJobsBelow,populistCostAbove,populistPenalty,electionNoise,endorsementTrust,startMoney,startOpinion,incorruptibleRefusalTrust,moneyLargeLean,brokenDonorPromiseOpinion,dirtyDonationHeat,scandalIncorruptibleTrust,dirtyDonationSeverity,billPassedOpinion,billFailedOpinion,campaignRepeatDecay,weeksTier2,weeksTier3,carryFactor,careerWinScore,cleanEvidenceMax,kingmakerFavours,promotionMoney,promotionOpinionBlend,maxReturningDonors,donorsPerTier,digBaseChance,digPerMoney,digTierPenalty,digTieBonus,digMaxChance,const DeepCollectionEquality().hash(_digSpends),digTieTrust,leakTrust,leakOpinion,threatLean,threatTrust,threatSeverity,threatLeakChance,buryTrust,betrayalTrust,dirtJournalistTrust,journalistTrustFactor,const DeepCollectionEquality().hash(_journalistTierBase),factionTieChance,payJournalistCost,payJournalistSeverity,rivalDigChance,leakedChanceBonus,rivalDestroySeverity,draftActionCost,const DeepCollectionEquality().hash(_siteLeanByClout),siteMoodPerSize,const DeepCollectionEquality().hash(_siteTurnout),siteElectionFactor,siteCourierOpinion,siteHarmFactor,siteEvidenceBurden,organiseChance,organiseMood,organiseOpinion,potPerWeek,potMax,donorCut,dealSeverity,dealHeat,dealPublishChance,allyShare,factionFundTrust,factionBrokenTrust,whipLean,defyWhipMoney,defyWhipLoyalty,partyEndorseLoyaltyMin,partyLoyaltyStart,partyLoyaltyElectionFactor,mediaFriendlyTrust,mediaCampaignBoost,mediaHostileOpinion,mediaPriceTrust,debateQuestions,debateFactor,debateAttackStrong,debateAttackWeak,debateAttackBackfire,debateDefendPerBill,debateDefendPerScore,debateDefendBase,debatePromiseGood,debatePromiseWeak,debateEvade,debateEvadeScandal,debateAppealGood,debateAppealWeak]);
}

@override
String toString() {
    return 'Tunables(actionsPerWeek: $actionsPerWeek, weeksTier1: $weeksTier1, maxExchanges: $maxExchanges, leanPerTagPoint: $leanPerTagPoint, trustToLeanDivisor: $trustToLeanDivisor, priceMetBonus: $priceMetBonus, favourPromisedLean: $favourPromisedLean, favourCalledLean: $favourCalledLean, appealGood: $appealGood, appealBad: $appealBad, appealBackfireChance: $appealBackfireChance, rapportTrust: $rapportTrust, voterFearFactor: $voterFearFactor, crisisClauseBonus: $crisisClauseBonus, strongStep: $strongStep, leanStep: $leanStep, moneySmall: $moneySmall, moneyLarge: $moneyLarge, heatMoneySmall: $heatMoneySmall, heatMoneyLarge: $heatMoneyLarge, heatRider: $heatRider, heatIncorruptibleRefusal: $heatIncorruptibleRefusal, heatDecayPerWeek: $heatDecayPerWeek, journalistBase: $journalistBase, journalistPerHeat: $journalistPerHeat, journalistMax: $journalistMax, journalistHeatFloor: $journalistHeatFloor, scandalOpinionPerSeverity: $scandalOpinionPerSeverity, scandalHeatRelief: $scandalHeatRelief, disgraceSeverity: $disgraceSeverity, disgraceSeverityPerTier: $disgraceSeverityPerTier, brokenPromiseTrust: $brokenPromiseTrust, electionOpinionFactor: $electionOpinionFactor, electionMoneyDivisor: $electionMoneyDivisor, electionMoneyCaps: $electionMoneyCaps, endorsementPoints: $endorsementPoints, scandalElectionPenalty: $scandalElectionPenalty, scandalRepeat: $scandalRepeat, populistJobsBelow: $populistJobsBelow, populistCostAbove: $populistCostAbove, populistPenalty: $populistPenalty, electionNoise: $electionNoise, endorsementTrust: $endorsementTrust, startMoney: $startMoney, startOpinion: $startOpinion, incorruptibleRefusalTrust: $incorruptibleRefusalTrust, moneyLargeLean: $moneyLargeLean, brokenDonorPromiseOpinion: $brokenDonorPromiseOpinion, dirtyDonationHeat: $dirtyDonationHeat, scandalIncorruptibleTrust: $scandalIncorruptibleTrust, dirtyDonationSeverity: $dirtyDonationSeverity, billPassedOpinion: $billPassedOpinion, billFailedOpinion: $billFailedOpinion, campaignRepeatDecay: $campaignRepeatDecay, weeksTier2: $weeksTier2, weeksTier3: $weeksTier3, carryFactor: $carryFactor, careerWinScore: $careerWinScore, cleanEvidenceMax: $cleanEvidenceMax, kingmakerFavours: $kingmakerFavours, promotionMoney: $promotionMoney, promotionOpinionBlend: $promotionOpinionBlend, maxReturningDonors: $maxReturningDonors, donorsPerTier: $donorsPerTier, digBaseChance: $digBaseChance, digPerMoney: $digPerMoney, digTierPenalty: $digTierPenalty, digTieBonus: $digTieBonus, digMaxChance: $digMaxChance, digSpends: $digSpends, digTieTrust: $digTieTrust, leakTrust: $leakTrust, leakOpinion: $leakOpinion, threatLean: $threatLean, threatTrust: $threatTrust, threatSeverity: $threatSeverity, threatLeakChance: $threatLeakChance, buryTrust: $buryTrust, betrayalTrust: $betrayalTrust, dirtJournalistTrust: $dirtJournalistTrust, journalistTrustFactor: $journalistTrustFactor, journalistTierBase: $journalistTierBase, factionTieChance: $factionTieChance, payJournalistCost: $payJournalistCost, payJournalistSeverity: $payJournalistSeverity, rivalDigChance: $rivalDigChance, leakedChanceBonus: $leakedChanceBonus, rivalDestroySeverity: $rivalDestroySeverity, draftActionCost: $draftActionCost, siteLeanByClout: $siteLeanByClout, siteMoodPerSize: $siteMoodPerSize, siteTurnout: $siteTurnout, siteElectionFactor: $siteElectionFactor, siteCourierOpinion: $siteCourierOpinion, siteHarmFactor: $siteHarmFactor, siteEvidenceBurden: $siteEvidenceBurden, organiseChance: $organiseChance, organiseMood: $organiseMood, organiseOpinion: $organiseOpinion, potPerWeek: $potPerWeek, potMax: $potMax, donorCut: $donorCut, dealSeverity: $dealSeverity, dealHeat: $dealHeat, dealPublishChance: $dealPublishChance, allyShare: $allyShare, factionFundTrust: $factionFundTrust, factionBrokenTrust: $factionBrokenTrust, whipLean: $whipLean, defyWhipMoney: $defyWhipMoney, defyWhipLoyalty: $defyWhipLoyalty, partyEndorseLoyaltyMin: $partyEndorseLoyaltyMin, partyLoyaltyStart: $partyLoyaltyStart, partyLoyaltyElectionFactor: $partyLoyaltyElectionFactor, mediaFriendlyTrust: $mediaFriendlyTrust, mediaCampaignBoost: $mediaCampaignBoost, mediaHostileOpinion: $mediaHostileOpinion, mediaPriceTrust: $mediaPriceTrust, debateQuestions: $debateQuestions, debateFactor: $debateFactor, debateAttackStrong: $debateAttackStrong, debateAttackWeak: $debateAttackWeak, debateAttackBackfire: $debateAttackBackfire, debateDefendPerBill: $debateDefendPerBill, debateDefendPerScore: $debateDefendPerScore, debateDefendBase: $debateDefendBase, debatePromiseGood: $debatePromiseGood, debatePromiseWeak: $debatePromiseWeak, debateEvade: $debateEvade, debateEvadeScandal: $debateEvadeScandal, debateAppealGood: $debateAppealGood, debateAppealWeak: $debateAppealWeak)';
}


}

/// @nodoc
abstract mixin class _$TunablesCopyWith<$Res> implements $TunablesCopyWith<$Res> {
  factory _$TunablesCopyWith(_Tunables value, $Res Function(_Tunables) _then) = __$TunablesCopyWithImpl;
@override @useResult
$Res call({
 int actionsPerWeek, int weeksTier1, int maxExchanges, int leanPerTagPoint, int trustToLeanDivisor, int priceMetBonus, int favourPromisedLean, int favourCalledLean, int appealGood, int appealBad, double appealBackfireChance, int rapportTrust, double voterFearFactor, int crisisClauseBonus, int strongStep, int leanStep, int moneySmall, int moneyLarge, int heatMoneySmall, int heatMoneyLarge, int heatRider, int heatIncorruptibleRefusal, int heatDecayPerWeek, double journalistBase, double journalistPerHeat, double journalistMax, int journalistHeatFloor, int scandalOpinionPerSeverity, int scandalHeatRelief, int disgraceSeverity, int disgraceSeverityPerTier, int brokenPromiseTrust, double electionOpinionFactor, int electionMoneyDivisor, List<int> electionMoneyCaps, int endorsementPoints, int scandalElectionPenalty, double scandalRepeat, int populistJobsBelow, int populistCostAbove, int populistPenalty, int electionNoise, int endorsementTrust, int startMoney, int startOpinion, int incorruptibleRefusalTrust, int moneyLargeLean, int brokenDonorPromiseOpinion, int dirtyDonationHeat, int scandalIncorruptibleTrust, int dirtyDonationSeverity, int billPassedOpinion, int billFailedOpinion, double campaignRepeatDecay, int weeksTier2, int weeksTier3, double carryFactor, int careerWinScore, int cleanEvidenceMax, int kingmakerFavours, int promotionMoney, double promotionOpinionBlend, int maxReturningDonors, int donorsPerTier, double digBaseChance, double digPerMoney, double digTierPenalty, double digTieBonus, double digMaxChance, List<int> digSpends, int digTieTrust, int leakTrust, int leakOpinion, int threatLean, int threatTrust, int threatSeverity, double threatLeakChance, int buryTrust, int betrayalTrust, int dirtJournalistTrust, double journalistTrustFactor, List<double> journalistTierBase, double factionTieChance, int payJournalistCost, int payJournalistSeverity, double rivalDigChance, double leakedChanceBonus, int rivalDestroySeverity, int draftActionCost, List<int> siteLeanByClout, int siteMoodPerSize, List<double> siteTurnout, double siteElectionFactor, int siteCourierOpinion, double siteHarmFactor, int siteEvidenceBurden, double organiseChance, int organiseMood, int organiseOpinion, int potPerWeek, int potMax, double donorCut, int dealSeverity, int dealHeat, double dealPublishChance, double allyShare, int factionFundTrust, int factionBrokenTrust, int whipLean, int defyWhipMoney, int defyWhipLoyalty, int partyEndorseLoyaltyMin, int partyLoyaltyStart, double partyLoyaltyElectionFactor, int mediaFriendlyTrust, double mediaCampaignBoost, int mediaHostileOpinion, int mediaPriceTrust, int debateQuestions, double debateFactor, int debateAttackStrong, int debateAttackWeak, int debateAttackBackfire, int debateDefendPerBill, double debateDefendPerScore, int debateDefendBase, int debatePromiseGood, int debatePromiseWeak, int debateEvade, int debateEvadeScandal, int debateAppealGood, int debateAppealWeak
});




}
/// @nodoc
class __$TunablesCopyWithImpl<$Res>
    implements _$TunablesCopyWith<$Res> {
  __$TunablesCopyWithImpl(this._self, this._then);

  final _Tunables _self;
  final $Res Function(_Tunables) _then;

/// Create a copy of Tunables
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? actionsPerWeek = null,Object? weeksTier1 = null,Object? maxExchanges = null,Object? leanPerTagPoint = null,Object? trustToLeanDivisor = null,Object? priceMetBonus = null,Object? favourPromisedLean = null,Object? favourCalledLean = null,Object? appealGood = null,Object? appealBad = null,Object? appealBackfireChance = null,Object? rapportTrust = null,Object? voterFearFactor = null,Object? crisisClauseBonus = null,Object? strongStep = null,Object? leanStep = null,Object? moneySmall = null,Object? moneyLarge = null,Object? heatMoneySmall = null,Object? heatMoneyLarge = null,Object? heatRider = null,Object? heatIncorruptibleRefusal = null,Object? heatDecayPerWeek = null,Object? journalistBase = null,Object? journalistPerHeat = null,Object? journalistMax = null,Object? journalistHeatFloor = null,Object? scandalOpinionPerSeverity = null,Object? scandalHeatRelief = null,Object? disgraceSeverity = null,Object? disgraceSeverityPerTier = null,Object? brokenPromiseTrust = null,Object? electionOpinionFactor = null,Object? electionMoneyDivisor = null,Object? electionMoneyCaps = null,Object? endorsementPoints = null,Object? scandalElectionPenalty = null,Object? scandalRepeat = null,Object? populistJobsBelow = null,Object? populistCostAbove = null,Object? populistPenalty = null,Object? electionNoise = null,Object? endorsementTrust = null,Object? startMoney = null,Object? startOpinion = null,Object? incorruptibleRefusalTrust = null,Object? moneyLargeLean = null,Object? brokenDonorPromiseOpinion = null,Object? dirtyDonationHeat = null,Object? scandalIncorruptibleTrust = null,Object? dirtyDonationSeverity = null,Object? billPassedOpinion = null,Object? billFailedOpinion = null,Object? campaignRepeatDecay = null,Object? weeksTier2 = null,Object? weeksTier3 = null,Object? carryFactor = null,Object? careerWinScore = null,Object? cleanEvidenceMax = null,Object? kingmakerFavours = null,Object? promotionMoney = null,Object? promotionOpinionBlend = null,Object? maxReturningDonors = null,Object? donorsPerTier = null,Object? digBaseChance = null,Object? digPerMoney = null,Object? digTierPenalty = null,Object? digTieBonus = null,Object? digMaxChance = null,Object? digSpends = null,Object? digTieTrust = null,Object? leakTrust = null,Object? leakOpinion = null,Object? threatLean = null,Object? threatTrust = null,Object? threatSeverity = null,Object? threatLeakChance = null,Object? buryTrust = null,Object? betrayalTrust = null,Object? dirtJournalistTrust = null,Object? journalistTrustFactor = null,Object? journalistTierBase = null,Object? factionTieChance = null,Object? payJournalistCost = null,Object? payJournalistSeverity = null,Object? rivalDigChance = null,Object? leakedChanceBonus = null,Object? rivalDestroySeverity = null,Object? draftActionCost = null,Object? siteLeanByClout = null,Object? siteMoodPerSize = null,Object? siteTurnout = null,Object? siteElectionFactor = null,Object? siteCourierOpinion = null,Object? siteHarmFactor = null,Object? siteEvidenceBurden = null,Object? organiseChance = null,Object? organiseMood = null,Object? organiseOpinion = null,Object? potPerWeek = null,Object? potMax = null,Object? donorCut = null,Object? dealSeverity = null,Object? dealHeat = null,Object? dealPublishChance = null,Object? allyShare = null,Object? factionFundTrust = null,Object? factionBrokenTrust = null,Object? whipLean = null,Object? defyWhipMoney = null,Object? defyWhipLoyalty = null,Object? partyEndorseLoyaltyMin = null,Object? partyLoyaltyStart = null,Object? partyLoyaltyElectionFactor = null,Object? mediaFriendlyTrust = null,Object? mediaCampaignBoost = null,Object? mediaHostileOpinion = null,Object? mediaPriceTrust = null,Object? debateQuestions = null,Object? debateFactor = null,Object? debateAttackStrong = null,Object? debateAttackWeak = null,Object? debateAttackBackfire = null,Object? debateDefendPerBill = null,Object? debateDefendPerScore = null,Object? debateDefendBase = null,Object? debatePromiseGood = null,Object? debatePromiseWeak = null,Object? debateEvade = null,Object? debateEvadeScandal = null,Object? debateAppealGood = null,Object? debateAppealWeak = null,}) {
  return _then(_Tunables(
actionsPerWeek: null == actionsPerWeek ? _self.actionsPerWeek : actionsPerWeek // ignore: cast_nullable_to_non_nullable
as int,weeksTier1: null == weeksTier1 ? _self.weeksTier1 : weeksTier1 // ignore: cast_nullable_to_non_nullable
as int,maxExchanges: null == maxExchanges ? _self.maxExchanges : maxExchanges // ignore: cast_nullable_to_non_nullable
as int,leanPerTagPoint: null == leanPerTagPoint ? _self.leanPerTagPoint : leanPerTagPoint // ignore: cast_nullable_to_non_nullable
as int,trustToLeanDivisor: null == trustToLeanDivisor ? _self.trustToLeanDivisor : trustToLeanDivisor // ignore: cast_nullable_to_non_nullable
as int,priceMetBonus: null == priceMetBonus ? _self.priceMetBonus : priceMetBonus // ignore: cast_nullable_to_non_nullable
as int,favourPromisedLean: null == favourPromisedLean ? _self.favourPromisedLean : favourPromisedLean // ignore: cast_nullable_to_non_nullable
as int,favourCalledLean: null == favourCalledLean ? _self.favourCalledLean : favourCalledLean // ignore: cast_nullable_to_non_nullable
as int,appealGood: null == appealGood ? _self.appealGood : appealGood // ignore: cast_nullable_to_non_nullable
as int,appealBad: null == appealBad ? _self.appealBad : appealBad // ignore: cast_nullable_to_non_nullable
as int,appealBackfireChance: null == appealBackfireChance ? _self.appealBackfireChance : appealBackfireChance // ignore: cast_nullable_to_non_nullable
as double,rapportTrust: null == rapportTrust ? _self.rapportTrust : rapportTrust // ignore: cast_nullable_to_non_nullable
as int,voterFearFactor: null == voterFearFactor ? _self.voterFearFactor : voterFearFactor // ignore: cast_nullable_to_non_nullable
as double,crisisClauseBonus: null == crisisClauseBonus ? _self.crisisClauseBonus : crisisClauseBonus // ignore: cast_nullable_to_non_nullable
as int,strongStep: null == strongStep ? _self.strongStep : strongStep // ignore: cast_nullable_to_non_nullable
as int,leanStep: null == leanStep ? _self.leanStep : leanStep // ignore: cast_nullable_to_non_nullable
as int,moneySmall: null == moneySmall ? _self.moneySmall : moneySmall // ignore: cast_nullable_to_non_nullable
as int,moneyLarge: null == moneyLarge ? _self.moneyLarge : moneyLarge // ignore: cast_nullable_to_non_nullable
as int,heatMoneySmall: null == heatMoneySmall ? _self.heatMoneySmall : heatMoneySmall // ignore: cast_nullable_to_non_nullable
as int,heatMoneyLarge: null == heatMoneyLarge ? _self.heatMoneyLarge : heatMoneyLarge // ignore: cast_nullable_to_non_nullable
as int,heatRider: null == heatRider ? _self.heatRider : heatRider // ignore: cast_nullable_to_non_nullable
as int,heatIncorruptibleRefusal: null == heatIncorruptibleRefusal ? _self.heatIncorruptibleRefusal : heatIncorruptibleRefusal // ignore: cast_nullable_to_non_nullable
as int,heatDecayPerWeek: null == heatDecayPerWeek ? _self.heatDecayPerWeek : heatDecayPerWeek // ignore: cast_nullable_to_non_nullable
as int,journalistBase: null == journalistBase ? _self.journalistBase : journalistBase // ignore: cast_nullable_to_non_nullable
as double,journalistPerHeat: null == journalistPerHeat ? _self.journalistPerHeat : journalistPerHeat // ignore: cast_nullable_to_non_nullable
as double,journalistMax: null == journalistMax ? _self.journalistMax : journalistMax // ignore: cast_nullable_to_non_nullable
as double,journalistHeatFloor: null == journalistHeatFloor ? _self.journalistHeatFloor : journalistHeatFloor // ignore: cast_nullable_to_non_nullable
as int,scandalOpinionPerSeverity: null == scandalOpinionPerSeverity ? _self.scandalOpinionPerSeverity : scandalOpinionPerSeverity // ignore: cast_nullable_to_non_nullable
as int,scandalHeatRelief: null == scandalHeatRelief ? _self.scandalHeatRelief : scandalHeatRelief // ignore: cast_nullable_to_non_nullable
as int,disgraceSeverity: null == disgraceSeverity ? _self.disgraceSeverity : disgraceSeverity // ignore: cast_nullable_to_non_nullable
as int,disgraceSeverityPerTier: null == disgraceSeverityPerTier ? _self.disgraceSeverityPerTier : disgraceSeverityPerTier // ignore: cast_nullable_to_non_nullable
as int,brokenPromiseTrust: null == brokenPromiseTrust ? _self.brokenPromiseTrust : brokenPromiseTrust // ignore: cast_nullable_to_non_nullable
as int,electionOpinionFactor: null == electionOpinionFactor ? _self.electionOpinionFactor : electionOpinionFactor // ignore: cast_nullable_to_non_nullable
as double,electionMoneyDivisor: null == electionMoneyDivisor ? _self.electionMoneyDivisor : electionMoneyDivisor // ignore: cast_nullable_to_non_nullable
as int,electionMoneyCaps: null == electionMoneyCaps ? _self._electionMoneyCaps : electionMoneyCaps // ignore: cast_nullable_to_non_nullable
as List<int>,endorsementPoints: null == endorsementPoints ? _self.endorsementPoints : endorsementPoints // ignore: cast_nullable_to_non_nullable
as int,scandalElectionPenalty: null == scandalElectionPenalty ? _self.scandalElectionPenalty : scandalElectionPenalty // ignore: cast_nullable_to_non_nullable
as int,scandalRepeat: null == scandalRepeat ? _self.scandalRepeat : scandalRepeat // ignore: cast_nullable_to_non_nullable
as double,populistJobsBelow: null == populistJobsBelow ? _self.populistJobsBelow : populistJobsBelow // ignore: cast_nullable_to_non_nullable
as int,populistCostAbove: null == populistCostAbove ? _self.populistCostAbove : populistCostAbove // ignore: cast_nullable_to_non_nullable
as int,populistPenalty: null == populistPenalty ? _self.populistPenalty : populistPenalty // ignore: cast_nullable_to_non_nullable
as int,electionNoise: null == electionNoise ? _self.electionNoise : electionNoise // ignore: cast_nullable_to_non_nullable
as int,endorsementTrust: null == endorsementTrust ? _self.endorsementTrust : endorsementTrust // ignore: cast_nullable_to_non_nullable
as int,startMoney: null == startMoney ? _self.startMoney : startMoney // ignore: cast_nullable_to_non_nullable
as int,startOpinion: null == startOpinion ? _self.startOpinion : startOpinion // ignore: cast_nullable_to_non_nullable
as int,incorruptibleRefusalTrust: null == incorruptibleRefusalTrust ? _self.incorruptibleRefusalTrust : incorruptibleRefusalTrust // ignore: cast_nullable_to_non_nullable
as int,moneyLargeLean: null == moneyLargeLean ? _self.moneyLargeLean : moneyLargeLean // ignore: cast_nullable_to_non_nullable
as int,brokenDonorPromiseOpinion: null == brokenDonorPromiseOpinion ? _self.brokenDonorPromiseOpinion : brokenDonorPromiseOpinion // ignore: cast_nullable_to_non_nullable
as int,dirtyDonationHeat: null == dirtyDonationHeat ? _self.dirtyDonationHeat : dirtyDonationHeat // ignore: cast_nullable_to_non_nullable
as int,scandalIncorruptibleTrust: null == scandalIncorruptibleTrust ? _self.scandalIncorruptibleTrust : scandalIncorruptibleTrust // ignore: cast_nullable_to_non_nullable
as int,dirtyDonationSeverity: null == dirtyDonationSeverity ? _self.dirtyDonationSeverity : dirtyDonationSeverity // ignore: cast_nullable_to_non_nullable
as int,billPassedOpinion: null == billPassedOpinion ? _self.billPassedOpinion : billPassedOpinion // ignore: cast_nullable_to_non_nullable
as int,billFailedOpinion: null == billFailedOpinion ? _self.billFailedOpinion : billFailedOpinion // ignore: cast_nullable_to_non_nullable
as int,campaignRepeatDecay: null == campaignRepeatDecay ? _self.campaignRepeatDecay : campaignRepeatDecay // ignore: cast_nullable_to_non_nullable
as double,weeksTier2: null == weeksTier2 ? _self.weeksTier2 : weeksTier2 // ignore: cast_nullable_to_non_nullable
as int,weeksTier3: null == weeksTier3 ? _self.weeksTier3 : weeksTier3 // ignore: cast_nullable_to_non_nullable
as int,carryFactor: null == carryFactor ? _self.carryFactor : carryFactor // ignore: cast_nullable_to_non_nullable
as double,careerWinScore: null == careerWinScore ? _self.careerWinScore : careerWinScore // ignore: cast_nullable_to_non_nullable
as int,cleanEvidenceMax: null == cleanEvidenceMax ? _self.cleanEvidenceMax : cleanEvidenceMax // ignore: cast_nullable_to_non_nullable
as int,kingmakerFavours: null == kingmakerFavours ? _self.kingmakerFavours : kingmakerFavours // ignore: cast_nullable_to_non_nullable
as int,promotionMoney: null == promotionMoney ? _self.promotionMoney : promotionMoney // ignore: cast_nullable_to_non_nullable
as int,promotionOpinionBlend: null == promotionOpinionBlend ? _self.promotionOpinionBlend : promotionOpinionBlend // ignore: cast_nullable_to_non_nullable
as double,maxReturningDonors: null == maxReturningDonors ? _self.maxReturningDonors : maxReturningDonors // ignore: cast_nullable_to_non_nullable
as int,donorsPerTier: null == donorsPerTier ? _self.donorsPerTier : donorsPerTier // ignore: cast_nullable_to_non_nullable
as int,digBaseChance: null == digBaseChance ? _self.digBaseChance : digBaseChance // ignore: cast_nullable_to_non_nullable
as double,digPerMoney: null == digPerMoney ? _self.digPerMoney : digPerMoney // ignore: cast_nullable_to_non_nullable
as double,digTierPenalty: null == digTierPenalty ? _self.digTierPenalty : digTierPenalty // ignore: cast_nullable_to_non_nullable
as double,digTieBonus: null == digTieBonus ? _self.digTieBonus : digTieBonus // ignore: cast_nullable_to_non_nullable
as double,digMaxChance: null == digMaxChance ? _self.digMaxChance : digMaxChance // ignore: cast_nullable_to_non_nullable
as double,digSpends: null == digSpends ? _self._digSpends : digSpends // ignore: cast_nullable_to_non_nullable
as List<int>,digTieTrust: null == digTieTrust ? _self.digTieTrust : digTieTrust // ignore: cast_nullable_to_non_nullable
as int,leakTrust: null == leakTrust ? _self.leakTrust : leakTrust // ignore: cast_nullable_to_non_nullable
as int,leakOpinion: null == leakOpinion ? _self.leakOpinion : leakOpinion // ignore: cast_nullable_to_non_nullable
as int,threatLean: null == threatLean ? _self.threatLean : threatLean // ignore: cast_nullable_to_non_nullable
as int,threatTrust: null == threatTrust ? _self.threatTrust : threatTrust // ignore: cast_nullable_to_non_nullable
as int,threatSeverity: null == threatSeverity ? _self.threatSeverity : threatSeverity // ignore: cast_nullable_to_non_nullable
as int,threatLeakChance: null == threatLeakChance ? _self.threatLeakChance : threatLeakChance // ignore: cast_nullable_to_non_nullable
as double,buryTrust: null == buryTrust ? _self.buryTrust : buryTrust // ignore: cast_nullable_to_non_nullable
as int,betrayalTrust: null == betrayalTrust ? _self.betrayalTrust : betrayalTrust // ignore: cast_nullable_to_non_nullable
as int,dirtJournalistTrust: null == dirtJournalistTrust ? _self.dirtJournalistTrust : dirtJournalistTrust // ignore: cast_nullable_to_non_nullable
as int,journalistTrustFactor: null == journalistTrustFactor ? _self.journalistTrustFactor : journalistTrustFactor // ignore: cast_nullable_to_non_nullable
as double,journalistTierBase: null == journalistTierBase ? _self._journalistTierBase : journalistTierBase // ignore: cast_nullable_to_non_nullable
as List<double>,factionTieChance: null == factionTieChance ? _self.factionTieChance : factionTieChance // ignore: cast_nullable_to_non_nullable
as double,payJournalistCost: null == payJournalistCost ? _self.payJournalistCost : payJournalistCost // ignore: cast_nullable_to_non_nullable
as int,payJournalistSeverity: null == payJournalistSeverity ? _self.payJournalistSeverity : payJournalistSeverity // ignore: cast_nullable_to_non_nullable
as int,rivalDigChance: null == rivalDigChance ? _self.rivalDigChance : rivalDigChance // ignore: cast_nullable_to_non_nullable
as double,leakedChanceBonus: null == leakedChanceBonus ? _self.leakedChanceBonus : leakedChanceBonus // ignore: cast_nullable_to_non_nullable
as double,rivalDestroySeverity: null == rivalDestroySeverity ? _self.rivalDestroySeverity : rivalDestroySeverity // ignore: cast_nullable_to_non_nullable
as int,draftActionCost: null == draftActionCost ? _self.draftActionCost : draftActionCost // ignore: cast_nullable_to_non_nullable
as int,siteLeanByClout: null == siteLeanByClout ? _self._siteLeanByClout : siteLeanByClout // ignore: cast_nullable_to_non_nullable
as List<int>,siteMoodPerSize: null == siteMoodPerSize ? _self.siteMoodPerSize : siteMoodPerSize // ignore: cast_nullable_to_non_nullable
as int,siteTurnout: null == siteTurnout ? _self._siteTurnout : siteTurnout // ignore: cast_nullable_to_non_nullable
as List<double>,siteElectionFactor: null == siteElectionFactor ? _self.siteElectionFactor : siteElectionFactor // ignore: cast_nullable_to_non_nullable
as double,siteCourierOpinion: null == siteCourierOpinion ? _self.siteCourierOpinion : siteCourierOpinion // ignore: cast_nullable_to_non_nullable
as int,siteHarmFactor: null == siteHarmFactor ? _self.siteHarmFactor : siteHarmFactor // ignore: cast_nullable_to_non_nullable
as double,siteEvidenceBurden: null == siteEvidenceBurden ? _self.siteEvidenceBurden : siteEvidenceBurden // ignore: cast_nullable_to_non_nullable
as int,organiseChance: null == organiseChance ? _self.organiseChance : organiseChance // ignore: cast_nullable_to_non_nullable
as double,organiseMood: null == organiseMood ? _self.organiseMood : organiseMood // ignore: cast_nullable_to_non_nullable
as int,organiseOpinion: null == organiseOpinion ? _self.organiseOpinion : organiseOpinion // ignore: cast_nullable_to_non_nullable
as int,potPerWeek: null == potPerWeek ? _self.potPerWeek : potPerWeek // ignore: cast_nullable_to_non_nullable
as int,potMax: null == potMax ? _self.potMax : potMax // ignore: cast_nullable_to_non_nullable
as int,donorCut: null == donorCut ? _self.donorCut : donorCut // ignore: cast_nullable_to_non_nullable
as double,dealSeverity: null == dealSeverity ? _self.dealSeverity : dealSeverity // ignore: cast_nullable_to_non_nullable
as int,dealHeat: null == dealHeat ? _self.dealHeat : dealHeat // ignore: cast_nullable_to_non_nullable
as int,dealPublishChance: null == dealPublishChance ? _self.dealPublishChance : dealPublishChance // ignore: cast_nullable_to_non_nullable
as double,allyShare: null == allyShare ? _self.allyShare : allyShare // ignore: cast_nullable_to_non_nullable
as double,factionFundTrust: null == factionFundTrust ? _self.factionFundTrust : factionFundTrust // ignore: cast_nullable_to_non_nullable
as int,factionBrokenTrust: null == factionBrokenTrust ? _self.factionBrokenTrust : factionBrokenTrust // ignore: cast_nullable_to_non_nullable
as int,whipLean: null == whipLean ? _self.whipLean : whipLean // ignore: cast_nullable_to_non_nullable
as int,defyWhipMoney: null == defyWhipMoney ? _self.defyWhipMoney : defyWhipMoney // ignore: cast_nullable_to_non_nullable
as int,defyWhipLoyalty: null == defyWhipLoyalty ? _self.defyWhipLoyalty : defyWhipLoyalty // ignore: cast_nullable_to_non_nullable
as int,partyEndorseLoyaltyMin: null == partyEndorseLoyaltyMin ? _self.partyEndorseLoyaltyMin : partyEndorseLoyaltyMin // ignore: cast_nullable_to_non_nullable
as int,partyLoyaltyStart: null == partyLoyaltyStart ? _self.partyLoyaltyStart : partyLoyaltyStart // ignore: cast_nullable_to_non_nullable
as int,partyLoyaltyElectionFactor: null == partyLoyaltyElectionFactor ? _self.partyLoyaltyElectionFactor : partyLoyaltyElectionFactor // ignore: cast_nullable_to_non_nullable
as double,mediaFriendlyTrust: null == mediaFriendlyTrust ? _self.mediaFriendlyTrust : mediaFriendlyTrust // ignore: cast_nullable_to_non_nullable
as int,mediaCampaignBoost: null == mediaCampaignBoost ? _self.mediaCampaignBoost : mediaCampaignBoost // ignore: cast_nullable_to_non_nullable
as double,mediaHostileOpinion: null == mediaHostileOpinion ? _self.mediaHostileOpinion : mediaHostileOpinion // ignore: cast_nullable_to_non_nullable
as int,mediaPriceTrust: null == mediaPriceTrust ? _self.mediaPriceTrust : mediaPriceTrust // ignore: cast_nullable_to_non_nullable
as int,debateQuestions: null == debateQuestions ? _self.debateQuestions : debateQuestions // ignore: cast_nullable_to_non_nullable
as int,debateFactor: null == debateFactor ? _self.debateFactor : debateFactor // ignore: cast_nullable_to_non_nullable
as double,debateAttackStrong: null == debateAttackStrong ? _self.debateAttackStrong : debateAttackStrong // ignore: cast_nullable_to_non_nullable
as int,debateAttackWeak: null == debateAttackWeak ? _self.debateAttackWeak : debateAttackWeak // ignore: cast_nullable_to_non_nullable
as int,debateAttackBackfire: null == debateAttackBackfire ? _self.debateAttackBackfire : debateAttackBackfire // ignore: cast_nullable_to_non_nullable
as int,debateDefendPerBill: null == debateDefendPerBill ? _self.debateDefendPerBill : debateDefendPerBill // ignore: cast_nullable_to_non_nullable
as int,debateDefendPerScore: null == debateDefendPerScore ? _self.debateDefendPerScore : debateDefendPerScore // ignore: cast_nullable_to_non_nullable
as double,debateDefendBase: null == debateDefendBase ? _self.debateDefendBase : debateDefendBase // ignore: cast_nullable_to_non_nullable
as int,debatePromiseGood: null == debatePromiseGood ? _self.debatePromiseGood : debatePromiseGood // ignore: cast_nullable_to_non_nullable
as int,debatePromiseWeak: null == debatePromiseWeak ? _self.debatePromiseWeak : debatePromiseWeak // ignore: cast_nullable_to_non_nullable
as int,debateEvade: null == debateEvade ? _self.debateEvade : debateEvade // ignore: cast_nullable_to_non_nullable
as int,debateEvadeScandal: null == debateEvadeScandal ? _self.debateEvadeScandal : debateEvadeScandal // ignore: cast_nullable_to_non_nullable
as int,debateAppealGood: null == debateAppealGood ? _self.debateAppealGood : debateAppealGood // ignore: cast_nullable_to_non_nullable
as int,debateAppealWeak: null == debateAppealWeak ? _self.debateAppealWeak : debateAppealWeak // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
