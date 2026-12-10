import 'dart:math';

import '../content/content.dart';
import '../model/career.dart';
import 'background.dart';
import 'lean.dart';

/// The donors in this career at its current tier: characters still in a
/// donor's role whose donor belongs to the tier. A career draws only a sample
/// of each tier's pool.
List<String> careerDonorIds(CareerState s, ContentPack c) => [
  for (final ch in s.characters)
    if (ch.role == 'donor' &&
        ch.donorId != null &&
        c.donors.any((d) => d.id == ch.donorId && d.tiers.contains(s.tier)))
      ch.donorId!,
];

/// The serving donor character for [donorId]. A donor def that spans tiers
/// gets a fresh character each tier; the earlier one is retired.
SimCharacter donorCharacter(CareerState s, String donorId) =>
    s.characters.firstWhere((c) => c.donorId == donorId && c.role == 'donor');

/// [s] with [by] trust added toward the player for every non-retired
/// councillor in [factionId]. A null faction changes nothing.
CareerState _factionTrust(CareerState s, String? factionId, int by) {
  if (factionId == null) return s;
  return s.copyWith(
    characters: [
      for (final x in s.characters)
        x.role == 'councillor' && x.factionId == factionId
            ? x.copyWith(trust: (x.trust + by).clamp(-100, 100))
            : x,
    ],
  );
}

/// What [d] would give now, in k: their amount, or a share less once the
/// player has had bills paid for this tier by a tax that puts donors off.
/// However many did, the cut is the same, and it never leaves nothing.
int donationAmount(CareerState s, ContentPack c, DonorDef d) {
  final cut = s.log.any(
    (e) =>
        e.kind == LogKind.taxed &&
        e.tier == s.tier &&
        c.funders.any((f) => f.id == e.data['funderId'] && f.cutsDonors),
  );
  return cut
      ? max(min(d.amount, 1), (d.amount * (1 - c.tunables.donorCut)).floor())
      : d.amount;
}

/// Takes the donor's money. Strings add an IOU owed to the donor; dirty money
/// adds heat and evidence. Does not charge an action.
CareerState fundraise(CareerState s, ContentPack c, String donorId) {
  final matches = c.donors.where((d) => d.id == donorId);
  if (matches.isEmpty) {
    throw ArgumentError.value(donorId, 'donorId', 'unknown donor');
  }
  final d = matches.first;
  final ch = donorCharacter(s, donorId);
  final t = c.tunables;
  final amount = donationAmount(s, c, d);
  var heat = s.resources.heat;
  final log = <LogEntry>[];
  var ious = s.ious;
  var evidence = s.evidence;
  if (d.strings) {
    ious = [
      ...ious,
      Iou(
        id: 'iou${ious.length}',
        creditorId: ch.id,
        debtorId: 'player',
        demandTag: d.demandTag,
      ),
    ];
    log.add(
      LogEntry(
        kind: LogKind.donorStrings,
        week: s.week,
        tier: s.tier,
        characterId: ch.id,
        data: {'donorId': donorId},
      ),
    );
  }
  if (d.dirty) {
    heat = (heat + t.dirtyDonationHeat).clamp(0, 100);
    evidence = [
      ...evidence,
      Evidence(
        id: 'ev${evidence.length}',
        kind: LogKind.dirtyDonation.name,
        characterId: ch.id,
        severity: t.dirtyDonationSeverity,
        week: s.week,
        tier: s.tier,
      ),
    ];
    log.add(
      LogEntry(
        kind: LogKind.dirtyDonation,
        week: s.week,
        tier: s.tier,
        characterId: ch.id,
        data: {'donorId': donorId, 'amount': amount},
      ),
    );
  }
  // Faction money warms the faction's councillors.
  final funded = _factionTrust(s, ch.factionId, t.factionFundTrust);
  return funded.copyWith(
    resources: s.resources.copyWith(
      money: s.resources.money + amount,
      heat: heat,
    ),
    ious: ious,
    evidence: evidence,
    log: [...s.log, ...log],
  );
}

/// Opinion the next run of [campaignId] would add: its `opinionDelta` scaled
/// by `campaignRepeatDecay` once per earlier run this career, rounded, plus
/// the background's `goPublicOpinion`. Before clamping to 0..100.
int campaignGain(CareerState s, ContentPack c, String campaignId) {
  final camp = c.campaign(campaignId);
  final uses = s.campaignUses[campaignId] ?? 0;
  final boost = hasFriendlyBaron(s, c) ? c.tunables.mediaCampaignBoost : 1.0;
  return (camp.opinionDelta * pow(c.tunables.campaignRepeatDecay, uses) * boost)
          .round() +
      effectsOf(s, c).goPublicOpinion;
}

/// Media barons still in the chamber.
Iterable<SimCharacter> _barons(CareerState s) =>
    s.characters.where((x) => x.role == 'media');

/// Some media baron trusts the player at least `mediaFriendlyTrust`.
bool hasFriendlyBaron(CareerState s, ContentPack c) =>
    _barons(s).any((x) => x.trust >= c.tunables.mediaFriendlyTrust);

/// How many barons trust the player at most -`mediaFriendlyTrust`.
int hostileBaronCount(CareerState s, ContentPack c) =>
    _barons(s).where((x) => x.trust <= -c.tunables.mediaFriendlyTrust).length;

/// Spends money on a campaign. Each earlier run of the same campaign this
/// career scales its opinion gain by `campaignRepeatDecay`. Does not charge
/// an action.
CareerState goPublic(CareerState s, ContentPack c, String campaignId) {
  final matches = c.campaigns.where((x) => x.id == campaignId);
  if (matches.isEmpty) {
    throw ArgumentError.value(campaignId, 'campaignId', 'unknown campaign');
  }
  final camp = matches.first;
  final bill = s.currentBill;
  if (bill == null) {
    throw ArgumentError('goPublic requires a current bill');
  }
  if (s.resources.money < camp.cost) {
    throw ArgumentError.value(campaignId, 'campaignId', 'not enough money');
  }
  if (camp.tv && !hasFriendlyBaron(s, c)) {
    throw ArgumentError.value(campaignId, 'campaignId', 'no friendly baron');
  }
  final uses = s.campaignUses[campaignId] ?? 0;
  final opinion = s.resources.publicOpinion;
  final opinionAfter = (opinion + campaignGain(s, c, campaignId)).clamp(0, 100);
  return s.copyWith(
    campaignUses: {...s.campaignUses, campaignId: uses + 1},
    resources: s.resources.copyWith(
      money: s.resources.money - camp.cost,
      publicOpinion: opinionAfter,
    ),
    currentBill: bill.copyWith(
      publicSupport: (bill.publicSupport + camp.billSupportDelta).clamp(0, 100),
    ),
    log: [
      ...s.log,
      LogEntry(
        kind: LogKind.wentPublic,
        week: s.week,
        tier: s.tier,
        billId: bill.id,
        data: {
          'campaignId': campaignId,
          'opinionDelta': opinionAfter - opinion,
        },
      ),
    ],
  );
}

/// Net weight of the current bill (clauses and riders) on [tag].
int _netWeight(CareerState s, ContentPack c, String tag) {
  final bill = s.currentBill!;
  var net = 0;
  for (final id in [...bill.clauseIds, ...bill.riderClauseIds]) {
    net += c.clause(id).tags[tag] ?? 0;
  }
  return net;
}

/// First uncalled IOU the player owes whose tag the current bill touches.
Iou? demandForBill(CareerState s, ContentPack c) {
  if (s.currentBill == null) return null;
  for (final iou in s.ious) {
    final tag = iou.demandTag;
    if (!iou.calledIn &&
        iou.debtorId == 'player' &&
        tag != null &&
        _netWeight(s, c, tag) != 0) {
      return iou;
    }
  }
  return null;
}

/// Settles the player's vote against any demand and their party's whip.
CareerState resolvePlayerVote(CareerState s, ContentPack c, bool playerYes) =>
    _settleWhip(_settleDemand(s, c, playerYes), c, playerYes);

/// Voting against your own party's whip costs money and party loyalty, and
/// the party's endorsement once loyalty falls under the line. A free vote,
/// or a whip on another party, cannot be defied.
CareerState _settleWhip(CareerState s, ContentPack c, bool playerYes) {
  final whip = whipFor(s, s.playerId);
  if (whip == 0 || (whip > 0) == playerYes) return s;
  final t = c.tunables;
  final loyalty = (s.partyLoyalty + t.defyWhipLoyalty).clamp(0, 100);
  return s.copyWith(
    resources: s.resources.copyWith(
      money: max(0, s.resources.money - t.defyWhipMoney),
    ),
    partyLoyalty: loyalty,
    partyEndorsed: s.partyEndorsed && loyalty >= t.partyEndorseLoyaltyMin,
    log: [
      ...s.log,
      LogEntry(
        kind: LogKind.defiedWhip,
        week: s.week,
        tier: s.tier,
        billId: s.currentBill!.id,
        data: {'partyId': s.playerPartyId},
      ),
    ],
  );
}

/// Keeping the promise clears the IOU; breaking it costs the creditor's
/// trust (and opinion for donors).
CareerState _settleDemand(CareerState s, ContentPack c, bool playerYes) {
  final iou = demandForBill(s, c);
  if (iou == null) return s;
  final wantsYes = _netWeight(s, c, iou.demandTag!) > 0;
  final called = [
    for (final i in s.ious) i.id == iou.id ? i.copyWith(calledIn: true) : i,
  ];
  if (wantsYes == playerYes) return s.copyWith(ious: called);
  final t = c.tunables;
  final creditor = s.characters.firstWhere((x) => x.id == iou.creditorId);
  // A donor stays one in retirement: their funding was public.
  final opinion = creditor.donorId != null
      ? (s.resources.publicOpinion + t.brokenDonorPromiseOpinion).clamp(0, 100)
      : s.resources.publicOpinion;
  // Breaking a faction donor's demand cools the faction's councillors.
  final cooled = creditor.donorId != null
      ? _factionTrust(s, creditor.factionId, t.factionBrokenTrust)
      : s;
  return cooled.copyWith(
    ious: called,
    characters: [
      for (final x in cooled.characters)
        x.id == creditor.id
            ? x.copyWith(
                trust: (x.trust + t.brokenPromiseTrust).clamp(-100, 100),
              )
            : x,
    ],
    resources: s.resources.copyWith(publicOpinion: opinion),
    log: [
      ...s.log,
      LogEntry(
        kind: LogKind.favourBroken,
        week: s.week,
        tier: s.tier,
        characterId: creditor.id,
        billId: s.currentBill!.id,
        data: {'iouId': iou.id},
      ),
    ],
  );
}
