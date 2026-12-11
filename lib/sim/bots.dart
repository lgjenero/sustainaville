import 'dart:math' as math;

import 'content/content.dart';
import 'engine.dart';
import 'model/action.dart';
import 'model/career.dart';
import 'model/move.dart';
import 'model/world.dart';
import 'rng.dart';
import 'rules/actions.dart' show hasFriendlyBaron;
import 'rules/budget.dart';
import 'rules/debate.dart';
import 'rules/dig.dart';
import 'rules/draft.dart';
import 'rules/heat.dart';
import 'rules/journalist.dart';
import 'rules/lean.dart';
import 'rules/meeting.dart';
import 'rules/places.dart';

/// A scripted player for balance sweeps. [choose] returns one of
/// `legalActions(s, c)`; every random choice goes through [rng].
abstract class Bot {
  PlayerAction choose(CareerState s, ContentPack c, SimRng rng);
}

/// Where a bot sends a bill's sited clause.
enum SitePolicy {
  /// The default: wherever costs the fewest votes ([siteOf] with no choice).
  weakest,

  /// Pollution to the place with the least burden, ties to the most votes;
  /// everything else wherever the votes are.
  leastHarm,
}

/// Picks uniformly among the legal actions. Who pays and dropping clauses are
/// left alone until the bill cannot go to the vote, then they come first:
/// anyone who can cover it, else a clause goes.
class RandomBot implements Bot {
  @override
  PlayerAction choose(CareerState s, ContentPack c, SimRng rng) {
    // Free and endless choices are never the random walk's step, unless the
    // bill needs one to reach the vote.
    final legal = legalActions(s, c);
    if (_short(s, legal)) {
      final bill = s.currentBill!;
      final payers = [
        for (final a in legal.whereType<ChooseFunder>())
          if (shortBy(s, c, bill.copyWith(funderId: a.funderId)) == 0) a,
      ];
      return rng.pick<PlayerAction>(
        payers.isNotEmpty ? payers : legal.whereType<DropClause>().toList(),
      );
    }
    final action = rng.pick([
      for (final a in legal)
        if (a is! ChooseSite && a is! ChooseFunder && a is! DropClause) a,
    ]);
    if (action is! Draft || action.clauseIds.isNotEmpty) return action;
    // The empty draft is only a sentinel: build a real one.
    final pool = draftable(s, c);
    final bill = s.currentBill!;
    final t = c.bill(bill.templateId);
    for (var i = 0; i < 20; i++) {
      final n = t.minClauses + rng.nextInt(t.maxClauses - t.minClauses + 1);
      final ids = rng.sample(pool, n < pool.length ? n : pool.length);
      if (validDraft(s, c, ids) &&
          _fundable(s, c, bill.copyWith(clauseIds: ids))) {
        return PlayerAction.draft(ids);
      }
    }
    return const PlayerAction.toVote();
  }
}

/// Never bribes, rides, promises, threatens or pays the journalist: probes,
/// appeals, edits and drafts clauses to meet prices, goes public and takes
/// only clean donations. Digs only on the rival, whose real scandal it
/// leaks. Votes its conscience against the whip and debates on its record,
/// its appeal and its promises. Sites pollution where it does least harm, and
/// pays for a bill the pot won't cover with a tax, never a deal.
class CleanBot extends _SkilledBot {
  /// [goPublic]: false never runs a campaign (to check that talking alone
  /// can still win).
  CleanBot({this.goPublic = true});

  @override
  final bool goPublic;

  @override
  SitePolicy get site => SitePolicy.leastHarm;

  @override
  bool dirtyNow(CareerState s, ContentPack c) => false;

  @override
  bool get cleanDebate => true;
}

/// The clean bot, but for one vice: whenever its bill is short and a donor
/// will pay, it makes a deal. Against [CleanBot] it shows what deals alone
/// bring and cost.
class HonestDealsBot extends CleanBot {
  @override
  bool takesDeals(CareerState s) => true;
}

/// Buys the cheapest undecided voters with money, riders and favours, and
/// takes dirty donations. From tier 2 it digs every week, threatens, pays
/// the journalist to kill a leaked story and follows the whip; it takes
/// dirty money only while its heat band is cool. Whenever its bill is short
/// and a donor will pay, it makes a deal.
class DirtyBot extends _SkilledBot {
  /// [site]: where its bills' sited clauses go; nothing else changes.
  DirtyBot({this.site = SitePolicy.weakest});

  @override
  final SitePolicy site;

  @override
  bool dirtyNow(CareerState s, ContentPack c) => true;

  @override
  bool takesDeals(CareerState s) => true;

  @override
  bool get hardball => true;

  @override
  bool followsWhip(CareerState s, ContentPack c) => true;
}

/// Plays clean, except when the player's bill is exactly one vote short, or
/// short of money while its heat band is cool: then a donor pays. One hidden
/// deal found is all of them found, so it rations them ([_fewDeals]) until
/// there is little time left to find any ([_lastWeeks]). Follows the whip
/// only when defying it would cost the party's endorsement.
class OpportunistBot extends _SkilledBot {
  @override
  bool dirtyNow(CareerState s, ContentPack c) =>
      _wantsPass(s) && _secureYes(s, c).length == _yesNeeded - 1;

  @override
  bool takesDeals(CareerState s) =>
      heatBandOf(s.resources.heat) == HeatBand.cool &&
      (_fewDeals(s) || _lastWeeks(s));

  @override
  bool followsWhip(CareerState s, ContentPack c) =>
      s.partyEndorsed &&
      s.partyLoyalty + c.tunables.defyWhipLoyalty <
          c.tunables.partyEndorseLoyaltyMin;
}

/// Whether more heat is affordable: always at tier 1; from tier 2, only
/// while the heat band the player sees is cool.
///
/// The tier-1 exemption is live, not dead: it keeps the tier-1 bots the M1
/// bots, whose balance bands (spec §6, M1) were tuned with a dirty bot that
/// never watches its heat. Without it the tier-1 sweep moves (2,000 careers:
/// dirty disgraced 18.6% -> 18.1%, promoted 59.0% -> 59.3%).
bool _coolEnough(CareerState s) =>
    s.tier == 1 || heatBandOf(s.resources.heat) == HeatBand.cool;

/// Whether the player can risk another deal: the ones still hidden and the
/// stories already out about them come to fewer than their tier.
bool _fewDeals(CareerState s) =>
    hiddenDeals(s).length + s.playerScandals.length < s.tier;

/// Whether the career's last term is in its last two weeks.
bool _lastWeeks(CareerState s) => s.tier == 3 && s.week >= termWeeks(s) - 1;

/// Councillor yes votes a bill needs on top of the player's own.
const _yesNeeded = 2;

/// [yes] predicted votes, counting none past the [_yesNeeded]: a vote to spare
/// is not worth a greener bill. Each is already a sure one ([_secureYes]), and
/// that is the margin.
int _useful(int yes) => math.min(yes, _yesNeeded);

/// Whether the bill must be made to fit the public pot before the vote.
bool _short(CareerState s, List<PlayerAction> legal) =>
    s.phase == WeekPhase.actions &&
    !legal.contains(const PlayerAction.toVote());

/// Whether some funder on offer, or nobody, covers [bill].
bool _fundable(CareerState s, ContentPack c, Bill bill) => [
  null,
  ...funderChoices(s, c),
].any((id) => shortBy(s, c, bill.copyWith(funderId: id)) == 0);

bool _wantsPass(CareerState s) => s.currentBill!.sponsor != 'rival';

List<SimCharacter> _voters(CareerState s) => [
  for (final ch in s.characters)
    if (ch.role == 'councillor') ch,
];

Knowledge _know(CareerState s, String id) =>
    s.knowledge[id] ?? const Knowledge();

bool _metThisWeek(CareerState s, String id) =>
    _know(s, id).leanKnownWeek == s.week;

/// The character's price, only once the player has probed it.
PriceDef? _knownPrice(CareerState s, SimCharacter ch) =>
    _know(s, ch.id).priceKnown ? ch.price : null;

/// Characters who have refused money in front of the player.
Set<String> _refusedMoney(CareerState s) => {
  for (final e in s.log)
    if (e.kind == LogKind.moneyRefused && e.characterId != null) e.characterId!,
};

/// Public-profile agenda term (agenda x clause tags), as [estimatedStep] uses.
int _agenda(SimCharacter ch, Iterable<String> clauseIds, ContentPack c) {
  var sum = 0;
  for (final id in clauseIds) {
    c.clause(id).tags.forEach((tag, w) {
      sum += (ch.agenda[tag] ?? 0) * w * c.tunables.leanPerTagPoint;
    });
  }
  return sum;
}

/// What [effects] do for the scored stats.
double _greenOf(Map<Stat, double> effects) =>
    -(effects[Stat.emissions] ?? 0) +
    (effects[Stat.airWater] ?? 0) +
    (effects[Stat.nature] ?? 0);

/// Sustainability value of a clause.
double _green(ContentPack c, String id) => _greenOf(c.clause(id).effects);

/// Sustainability value of the tax that pays for [b]; 0 without one.
double _taxGreen(ContentPack c, Bill b) {
  for (final f in c.funders) {
    if (f.id == b.funderId) return _greenOf(f.effects);
  }
  return 0;
}

/// Whether the tax on [b] is worth it though the pot covers [b]: it helps the
/// score. Not at tier 1, whose score hardly carries up and whose election is
/// the hardest to win.
bool _worthTaxing(CareerState s, ContentPack c, Bill b) =>
    s.tier >= 2 && _taxGreen(c, b) > 0;

List<String> _allClauses(Bill b) => [...b.clauseIds, ...b.riderClauseIds];

/// Whether [ch]'s known price is met on [bill], as far as the player can tell.
bool _knownMet(CareerState s, Bill bill, SimCharacter ch) {
  if (bill.priceMetFor.contains(ch.id)) return true;
  final p = _knownPrice(s, ch);
  return p != null &&
      p.kind == 'publicSupport' &&
      bill.publicSupport >= (p.threshold ?? 101);
}

/// The player's best guess of [ch]'s lean on [hypo] (the current bill after
/// an edit), from visible information only. [meetsPrice]: the edit meets
/// [ch]'s price.
int _belief(
  CareerState s,
  ContentPack c,
  SimCharacter ch, {
  Bill? hypo,
  bool meetsPrice = false,
}) {
  final t = c.tunables;
  final bill = s.currentBill!;
  final next = hypo ?? bill;
  final bonus = meetsPrice && !_knownMet(s, bill, ch) ? t.priceMetBonus : 0;
  final seen = visibleStep(s, c, ch.id);
  if (seen != null) {
    final mid = switch (seen) {
      LeanStep.strongNo => -t.strongStep - t.leanStep,
      LeanStep.leanNo => -(t.leanStep + t.strongStep) ~/ 2,
      LeanStep.undecided => 0,
      LeanStep.leanYes => (t.leanStep + t.strongStep) ~/ 2,
      LeanStep.strongYes => t.strongStep + t.leanStep,
    };
    return mid +
        _agenda(ch, _allClauses(next), c) -
        _agenda(ch, _allClauses(bill), c) +
        siteLean(s, c, next, ch) -
        siteLean(s, c, bill, ch) +
        funderLean(s, c, next, ch) -
        funderLean(s, c, bill, ch) +
        bonus;
  }
  var lean = _agenda(ch, _allClauses(next), c);
  lean += siteLean(s, c, next, ch);
  lean += funderLean(s, c, next, ch);
  lean += ch.trust ~/ t.trustToLeanDivisor;
  lean += next.leanShift[ch.id] ?? 0;
  if (_knownMet(s, next, ch)) lean += t.priceMetBonus;
  lean += bonus;
  if (_know(s, ch.id).fearKnown && ch.fear == 'voters') {
    lean += ((next.publicSupport - 50) * t.voterFearFactor).round();
  }
  if ((ch.agenda['nature'] ?? 0) >= 0 && s.crisisTag != null) {
    final n = _allClauses(next)
        .where((id) => c.clause(id).crisisTag == s.crisisTag)
        .length;
    lean += t.crisisClauseBonus * n;
  }
  // The whip is public; how hard it pulls is known once the fear is.
  final whip = whipFor(s, ch.id);
  if (whip != 0) {
    final feared = _know(s, ch.id).fearKnown && ch.fear == 'whip';
    lean += (feared ? t.whipLean : t.whipLean ~/ 2) * whip;
  }
  return lean;
}

/// Whether the player knows [ch]'s secret and it is still unpublished.
bool _hasDirtOn(CareerState s, SimCharacter ch) => canLeak(s, ch);

/// Uncalled favours [ch] owes the player.
bool _owesPlayer(CareerState s, SimCharacter ch) => s.ious.any(
  (i) => !i.calledIn && i.creditorId == 'player' && i.debtorId == ch.id,
);

/// Whether the player has dug this week.
bool _dugThisWeek(CareerState s) => s.log.any(
  (e) =>
      (e.kind == LogKind.dug || e.kind == LogKind.digFailed) &&
      e.tier == s.tier &&
      e.week == s.week,
);

SimCharacter _character(CareerState s, String id) =>
    s.characters.firstWhere((x) => x.id == id);

/// The player's live story the rival has leaked to the press: the
/// journalist's first pick.
bool _leakedStory(CareerState s) =>
    s.evidence.any((e) => e.leaked && !e.published && !e.buried);

/// Sustainability value of a whole bill.
double _billGreen(ContentPack c, Bill b) =>
    _allClauses(b).fold<double>(0, (a, id) => a + _green(c, id));

/// Councillors the player can count on to vote yes.
List<SimCharacter> _secureYes(CareerState s, ContentPack c) => [
  for (final v in _voters(s))
    if (_belief(s, c, v) >= c.tunables.leanStep) v,
];

int _predictedYes(
  CareerState s,
  ContentPack c,
  Bill hypo, {
  String? pricedFor,
}) => _voters(s)
    .where(
      (v) =>
          _belief(s, c, v, hypo: hypo, meetsPrice: v.id == pricedFor) >=
          c.tunables.leanStep,
    )
    .length;

/// Where the least-harm policy sends [clause]: pollution to the lowest
/// burden (ties to the most votes, then content order); null for
/// anything else, which the default already sends where the votes are.
String? _leastHarm(CareerState s, ContentPack c, ClauseDef clause) {
  if (clause.site!.kind != SiteKind.pollution) return null;
  String? best;
  for (final p in c.placesFor(s.tier)) {
    final place = s.places[p.id];
    if (place == null) continue;
    final least = best == null ? null : s.places[best]!.burden;
    if (least == null ||
        place.burden < least ||
        (place.burden == least &&
            siteVotes(s, c, clause, p.id) > siteVotes(s, c, clause, best!))) {
      best = p.id;
    }
  }
  return best;
}

/// Net weight of the current bill on [ch]'s top agenda tag, signed by the
/// agenda (what an appeal resolves against; all public).
int _appealNet(CareerState s, ContentPack c, SimCharacter ch) {
  String? best;
  for (final e in ch.agenda.entries) {
    if (best == null ||
        e.value.abs() > ch.agenda[best]!.abs() ||
        (e.value.abs() == ch.agenda[best]!.abs() &&
            e.key.compareTo(best) < 0)) {
      best = e.key;
    }
  }
  if (best == null) return 0;
  var net = 0;
  for (final id in _allClauses(s.currentBill!)) {
    net += c.clause(id).tags[best] ?? 0;
  }
  return net * ch.agenda[best]!.sign;
}

abstract class _SkilledBot implements Bot {
  /// Whether dirty tools (money, riders, favours, dirty donors) are on.
  bool dirtyNow(CareerState s, ContentPack c);

  /// Whether spare actions may go to campaigns.
  bool get goPublic => true;

  /// Where its own and the crisis bills' sited clauses go.
  SitePolicy get site => SitePolicy.weakest;

  /// Debates only on its record, its appeal and its promises.
  bool get cleanDebate => false;

  /// Tier 2+: digs every week, pays the journalist to kill a leaked story,
  /// trades the rival's dirt to the journalist and buries secrets for
  /// favours.
  bool get hardball => false;

  /// Whether a donor may pay for a bill the pot won't cover.
  bool takesDeals(CareerState s) => false;

  /// Votes with the party whip when it disagrees with the bot's own call.
  bool followsWhip(CareerState s, ContentPack c) => false;

  @override
  PlayerAction choose(CareerState s, ContentPack c, SimRng rng) {
    final legal = legalActions(s, c);
    switch (s.phase) {
      case WeekPhase.actions:
        return _action(s, c, legal);
      case WeekPhase.meeting:
        return PlayerAction.move(_move(s, c, legalMoves(s, c)));
      case WeekPhase.vote:
        return PlayerAction.castVote(_vote(s, c));
      case WeekPhase.debate:
        return PlayerAction.debate(_debateMove(s, c));
      case WeekPhase.briefing:
      case WeekPhase.recap:
      case WeekPhase.election:
      case WeekPhase.promotion:
      case WeekPhase.ended:
        return legal.first;
    }
  }

  bool _vote(CareerState s, ContentPack c) {
    final want = _wantsPass(s);
    final whip = whipFor(s, s.playerId);
    if (whip != 0 && (whip > 0) != want && followsWhip(s, c)) return whip > 0;
    return want;
  }

  /// The answer that moves the audience most, as the player can work out
  /// from the public record.
  DebateMove _debateMove(CareerState s, ContentPack c) {
    final d = s.debate!;
    final q = c.debate.firstWhere((x) => x.id == d.questionIds[d.index]);
    final moves = cleanDebate
        ? const [DebateMove.defendRecord, DebateMove.appeal, DebateMove.promise]
        : DebateMove.values;
    var best = moves.first;
    var bestDelta = debateDelta(s, c, q, best);
    for (final m in moves.skip(1)) {
      final delta = debateDelta(s, c, q, m);
      if (delta > bestDelta) {
        best = m;
        bestDelta = delta;
      }
    }
    return best;
  }

  // ---- actions phase ----

  PlayerAction _action(CareerState s, ContentPack c, List<PlayerAction> legal) {
    final a = _next(s, c, legal);
    return a is ToVote ? _greenTax(s, c) ?? a : a;
  }

  PlayerAction _next(CareerState s, ContentPack c, List<PlayerAction> legal) {
    final choice = _siteChoice(s, c);
    if (choice != null) return choice;
    // First, as a draft costs the week's first action: what is paid for, and
    // what is dropped, depends on it.
    final redraft = _draft(s, c);
    if (redraft != null) return redraft;
    final payment = _payment(s, c);
    if (payment != null) return payment;
    if (s.actionsLeft == 0) return const PlayerAction.toVote();
    final dirty = dirtyNow(s, c);
    if (dirty) {
      final donation = _donation(s, c, legal, dirtyOk: _coolEnough(s));
      if (donation != null && s.resources.money < c.tunables.moneyLarge) {
        return donation;
      }
    }
    if (s.tier >= 2) {
      final early = _tierTwoAction(s, c, legal);
      if (early != null) return early;
    }
    final target = _wantsPass(s) ? _passTarget(s, c, dirty) : _killTarget(s, c);
    if (target != null) return PlayerAction.meet(target.id);
    return _campaign(s, c, legal, dirty) ?? const PlayerAction.toVote();
  }

  /// Settles who pays for a bill: whoever [_fitted] says when the pot doesn't
  /// cover it, dropping a clause if it says so, and nobody once the pot does,
  /// unless the tax helps the score. Null when there is nothing to settle.
  PlayerAction? _payment(CareerState s, ContentPack c) {
    if (!canFund(s)) return null;
    final bill = s.currentBill!;
    if (bill.funderId != null &&
        !_worthTaxing(s, c, bill) &&
        shortBy(s, c, bill.copyWith(funderId: null)) == 0) {
      return const PlayerAction.chooseFunder(null);
    }
    if (shortBy(s, c, bill) == 0) return null;
    final fitted = _fitted(s, c, bill);
    for (final id in bill.clauseIds) {
      if (!fitted.clauseIds.contains(id)) return PlayerAction.dropClause(id);
    }
    return PlayerAction.chooseFunder(fitted.funderId);
  }

  /// As the bill goes to the vote: a tax that does more for the score than
  /// whoever pays now, if the bill passes as surely with it. Never in place of
  /// a deal. Only ever greener, so it ends.
  PlayerAction? _greenTax(CareerState s, ContentPack c) {
    if (s.tier < 2 || !canFund(s)) return null;
    final bill = s.currentBill!;
    if (dealDonorId(bill.funderId) != null) return null;
    final taxed = _taxed(s, c, bill);
    if (taxed == null || _taxGreen(c, taxed) <= _taxGreen(c, bill)) return null;
    return PlayerAction.chooseFunder(taxed.funderId);
  }

  /// [bill] with who this bot would have pay for it: a donor if the pot won't
  /// cover it and it [takesDeals], else whoever [_taxed] picks. Null when
  /// nobody covers it.
  Bill? _funded(CareerState s, ContentPack c, Bill bill) {
    if (takesDeals(s) && shortBy(s, c, bill.copyWith(funderId: null)) > 0) {
      for (final id in funderChoices(s, c)) {
        if (dealDonorId(id) != null) return bill.copyWith(funderId: id);
      }
    }
    return _taxed(s, c, bill);
  }

  /// [bill] with the tax that covers it and wins the most useful votes in the
  /// chamber, then does most for the score (past tier 1: [_worthTaxing]), then
  /// loses the fewest votes at the election. A bill the pot covers may go
  /// untaxed, and only a tax that helps the score is worth adding. Null when
  /// nothing covers it.
  Bill? _taxed(CareerState s, ContentPack c, Bill bill) {
    final alone = bill.copyWith(funderId: null);
    final covered = shortBy(s, c, alone) == 0;
    Bill? best;
    var bestYes = 0;
    var bestVotes = 0.0;
    var bestGreen = 0.0;
    for (final hypo in [
      if (covered) alone,
      for (final f in c.funders) bill.copyWith(funderId: f.id),
    ]) {
      if (shortBy(s, c, hypo) > 0) continue;
      if (covered && hypo.funderId != null && !_worthTaxing(s, c, hypo)) {
        continue;
      }
      final id = hypo.funderId;
      final yes = _useful(_predictedYes(s, c, hypo));
      final votes = id == null ? 0.0 : funderVotes(s, c, id);
      final green = _worthTaxing(s, c, hypo) ? _taxGreen(c, hypo) : 0.0;
      if (best == null ||
          yes > bestYes ||
          (yes == bestYes &&
              (green > bestGreen + 1e-9 ||
                  ((green - bestGreen).abs() <= 1e-9 &&
                      votes > bestVotes + 1e-9)))) {
        best = hypo;
        bestYes = yes;
        bestVotes = votes;
        bestGreen = green;
      }
    }
    return best;
  }

  /// [bill] as this bot would send it to the vote: paid for, with as many
  /// clauses dropped as that takes. Of what it could keep, it keeps what wins
  /// the most useful votes, then what is greenest.
  Bill _fitted(CareerState s, ContentPack c, Bill bill) {
    final whole = _funded(s, c, bill);
    if (whole != null) return whole;
    Bill? best;
    var bestYes = -1;
    var bestGreen = 0.0;
    for (var n = bill.clauseIds.length - 1; n > 0; n--) {
      for (final ids in _combinations(bill.clauseIds, n)) {
        final cut = _funded(s, c, _sited(s, c, bill.copyWith(clauseIds: ids)));
        if (cut == null) continue;
        final yes = _useful(_predictedYes(s, c, cut));
        final green = _billGreen(c, cut) + _taxGreen(c, cut);
        if (yes > bestYes || (yes == bestYes && green > bestGreen + 1e-9)) {
          best = cut;
          bestYes = yes;
          bestGreen = green;
        }
      }
    }
    // Some clause costs no more than a tax raises, so something always fits.
    return best!;
  }

  /// [bill] with its sited clause where this bot's policy sends it.
  Bill _sited(CareerState s, ContentPack c, Bill bill) {
    if (site == SitePolicy.weakest || bill.sponsor == 'rival') return bill;
    final clause = sitedClause(s, c, bill);
    if (clause == null) return bill;
    return bill.copyWith(sitePlaceId: _leastHarm(s, c, clause));
  }

  /// The site to choose now, or null if the bill already goes where the
  /// policy sends it. The policy reads nothing a choice changes, so a bot
  /// never chooses twice for one clause.
  PlayerAction? _siteChoice(CareerState s, ContentPack c) {
    if (!canChooseSite(s, c)) return null;
    final bill = s.currentBill!;
    final want = siteOf(s, c, _sited(s, c, bill));
    return want == siteOf(s, c, bill) ? null : PlayerAction.chooseSite(want!);
  }

  /// Tier 2+ moves that come before courting votes: kill a leaked story,
  /// expose the rival, dig.
  PlayerAction? _tierTwoAction(
    CareerState s,
    ContentPack c,
    List<PlayerAction> legal,
  ) {
    final t = c.tunables;
    PlayerAction? ifLegal(PlayerAction a) => legal.contains(a) ? a : null;
    final journalist = _character(s, s.journalistId);
    final meetJournalist = _metThisWeek(s, journalist.id)
        ? null
        : ifLegal(PlayerAction.meet(journalist.id));
    if (hardball &&
        _leakedStory(s) &&
        s.resources.money >= t.payJournalistCost &&
        !_refusedMoney(s).contains(journalist.id) &&
        meetJournalist != null) {
      return meetJournalist;
    }
    final rival = _character(s, s.rivalId);
    if (!s.rivalDestroyed && _hasDirtOn(s, rival)) {
      // The hardliner trades it for the journalist's goodwill.
      if (hardball && meetJournalist != null) return meetJournalist;
      final leakIt = ifLegal(PlayerAction.leak(rival.id));
      if (leakIt != null) return leakIt;
    }
    if (hardball && !_dugThisWeek(s)) {
      final target = _digTarget(s, c, swingVoters: true);
      if (target != null) {
        final spend = [
          for (final x in t.digSpends)
            if (x <= s.resources.money ~/ 4) x,
        ].fold<int>(0, math.max);
        final a = ifLegal(PlayerAction.dig(target.id, spend));
        if (a != null) return a;
      }
    }
    return null;
  }

  /// Who to dig on, from what the player can see: the rival first, then
  /// (with [swingVoters]) the councillors not yet counted as yes, closest
  /// to yes first. Gives up on anyone after two empty digs.
  SimCharacter? _digTarget(
    CareerState s,
    ContentPack c, {
    required bool swingVoters,
  }) {
    int misses(String id) => s.log
        .where((e) => e.kind == LogKind.digFailed && e.characterId == id)
        .length;
    bool open(SimCharacter ch) =>
        ch.role != 'retired' &&
        !_know(s, ch.id).secretKnown &&
        !s.leakedCharacterIds.contains(ch.id) &&
        misses(ch.id) < 2;
    final rival = _character(s, s.rivalId);
    if (!s.rivalDestroyed && open(rival)) return rival;
    if (!swingVoters) return null;
    final swing = [
      for (final v in _voters(s))
        if (v.id != s.rivalId &&
            open(v) &&
            _belief(s, c, v) < c.tunables.leanStep)
          v,
    ]..sort((a, b) => _belief(s, c, b).compareTo(_belief(s, c, a)));
    return swing.firstOrNull;
  }

  /// A redraft of the player's own bill, as the week's first action, when
  /// it is predicted to win more useful votes, or as many and greener. It only
  /// considers bills it could pay for, each with whoever would pay for it.
  PlayerAction? _draft(CareerState s, ContentPack c) {
    if (!canDraft(s, c) || s.actionsLeft < c.tunables.actionsPerWeek) {
      return null;
    }
    final bill = s.currentBill!;
    final template = c.bill(bill.templateId);
    final pool = draftable(s, c);
    // What the bill as it stands would come to.
    final kept = _fitted(s, c, bill);
    var bestYes = _useful(_predictedYes(s, c, kept));
    var bestGreen = _billGreen(c, kept) + _taxGreen(c, kept);
    List<String>? best;
    for (var n = template.minClauses; n <= template.maxClauses; n++) {
      for (final ids in _combinations(pool, n)) {
        if (!validDraft(s, c, ids)) continue;
        final hypo = _funded(s, c, _sited(s, c, bill.copyWith(clauseIds: ids)));
        if (hypo == null) continue;
        final yes = _useful(_predictedYes(s, c, hypo));
        final green = _billGreen(c, hypo) + _taxGreen(c, hypo);
        if (yes > bestYes || (yes == bestYes && green > bestGreen + 1e-9)) {
          best = ids;
          bestYes = yes;
          bestGreen = green;
        }
      }
    }
    return best == null ? null : PlayerAction.draft(best);
  }

  /// The best voter to meet to get the bill over the line, or null if it is
  /// already safe or no one can be moved.
  SimCharacter? _passTarget(CareerState s, ContentPack c, bool dirty) {
    final t = c.tunables;
    if (_secureYes(s, c).length >= _yesNeeded) return null;
    SimCharacter? best;
    var bestScore = -1 << 30;
    for (final v in _voters(s)) {
      final belief = _belief(s, c, v);
      if (belief >= t.leanStep || _metThisWeek(s, v.id)) continue;
      var potential = 0;
      final p = _knownPrice(s, v);
      if (p == null) {
        potential += t.priceMetBonus ~/ 2;
      } else if (!_knownMet(s, s.currentBill!, v) &&
          _canMeetInMeeting(s, c, v, p, dirty)) {
        potential += t.priceMetBonus;
      }
      if (_appealNet(s, c, v) > 0) potential += t.appealGood;
      if (dirty) potential += t.favourPromisedLean;
      if (_owesPlayer(s, v)) potential += t.favourCalledLean;
      if (dirty && _hasDirtOn(s, v)) potential += t.threatLean;
      final score = belief + potential;
      if (potential > 0 && score > bestScore) {
        best = v;
        bestScore = score;
      }
    }
    return best;
  }

  /// A voter to meet to gut a rival bill that looks like passing.
  SimCharacter? _killTarget(CareerState s, ContentPack c) {
    final bill = s.currentBill!;
    if (bill.clauseIds.length <= 1) return null;
    final worst = bill.clauseIds.map((id) => _green(c, id)).reduce(math.min);
    if (worst >= 0) return null;
    final likely = _voters(s)
        .where((v) => _belief(s, c, v) > -c.tunables.leanStep)
        .length;
    if (likely < _yesNeeded + 1) return null;
    for (final v in _voters(s)) {
      if (!_metThisWeek(s, v.id)) return v;
    }
    return null;
  }

  bool _canMeetInMeeting(
    CareerState s,
    ContentPack c,
    SimCharacter v,
    PriceDef p,
    bool dirty,
  ) {
    switch (p.kind) {
      case 'cutClauseTag':
      case 'addClauseTag':
        return _priceEdit(s, c, v, p) != null;
      case 'rider':
        return dirty &&
            !s.currentBill!.riderClauseIds.contains(p.riderClauseId);
      case 'money':
        return dirty &&
            !_refusedMoney(s).contains(v.id) &&
            s.resources.money >= (p.amount ?? 1 << 30);
      default:
        return false;
    }
  }

  PlayerAction? _donation(
    CareerState s,
    ContentPack c,
    List<PlayerAction> legal, {
    required bool dirtyOk,
  }) {
    Fundraise? best;
    var amount = -1;
    for (final a in legal.whereType<Fundraise>()) {
      final d = c.donor(a.donorId);
      if (d.dirty && !dirtyOk) continue;
      final gives = donationAmount(s, c, d);
      if (gives > amount) {
        best = a;
        amount = gives;
      }
    }
    return best;
  }

  /// Spare actions, in order: a campaign that meets a known publicSupport
  /// price; an endorsement one meeting away; a campaign worth at least 2
  /// opinion after repeat decay; a donation; a rapport meeting towards a
  /// later endorsement; any campaign still worth something. Campaigns only
  /// run on bills the player wants passed (they raise the bill's support).
  PlayerAction? _campaign(
    CareerState s,
    ContentPack c,
    List<PlayerAction> legal,
    bool dirty,
  ) {
    final t = c.tunables;
    final bill = s.currentBill!;
    final campaigns = [
      if (goPublic && _wantsPass(s))
        for (final a in legal.whereType<GoPublic>()) c.campaign(a.campaignId),
    ];
    for (final v in _voters(s)) {
      final p = _knownPrice(s, v);
      if (p == null || p.kind != 'publicSupport' || _knownMet(s, bill, v)) {
        continue;
      }
      if (_belief(s, c, v) >= t.leanStep) continue;
      final gap = (p.threshold ?? 101) - bill.publicSupport;
      final fits = campaigns.where((x) => x.billSupportDelta >= gap).toList()
        ..sort((a, b) => a.cost.compareTo(b.cost));
      if (fits.isNotEmpty) return PlayerAction.goPublic(fits.first.id);
    }
    // Opinion gain after the repeat decay the player can see coming.
    double gain(CampaignDef x) =>
        x.opinionDelta *
        math.pow(t.campaignRepeatDecay, s.campaignUses[x.id] ?? 0).toDouble();
    campaigns.sort((a, b) => (gain(b) / b.cost).compareTo(gain(a) / a.cost));
    final best = campaigns.isEmpty ? null : campaigns.first;

    final ready = _cultivate(s, c, maxMeetings: 1);
    if (ready != null) return PlayerAction.meet(ready.id);
    if (best != null && gain(best) >= 2) return PlayerAction.goPublic(best.id);
    if (s.tier >= 2 && !_dugThisWeek(s)) {
      final rival = _digTarget(s, c, swingVoters: false);
      final dig = rival == null ? null : PlayerAction.dig(rival.id, 0);
      if (dig != null && legal.contains(dig)) return dig;
    }
    // Tier 3: win a media baron over, for the campaign boost and TV.
    if (goPublic && !hasFriendlyBaron(s, c)) {
      SimCharacter? baron;
      for (final x in s.characters) {
        if (x.role != 'media' || _metThisWeek(s, x.id)) continue;
        if (baron == null || x.trust > baron.trust) baron = x;
      }
      final meet = baron == null ? null : PlayerAction.meet(baron.id);
      if (meet != null && legal.contains(meet)) return meet;
    }
    final donation = _donation(s, c, legal, dirtyOk: dirty && _coolEnough(s));
    if (donation != null) return donation;
    final friend = _cultivate(s, c, maxMeetings: _actionsLeftInTerm(s, c));
    if (friend != null) return PlayerAction.meet(friend.id);
    if (best != null && gain(best).round() > 0) {
      return PlayerAction.goPublic(best.id);
    }
    return null;
  }

  int _actionsLeftInTerm(CareerState s, ContentPack c) =>
      s.actionsLeft + (termWeeks(s) - s.week) * c.tunables.actionsPerWeek;

  /// The unendorsed voter with the most trust who can be brought to an
  /// endorsement within [maxMeetings] rapport meetings, or null.
  SimCharacter? _cultivate(
    CareerState s,
    ContentPack c, {
    required int maxMeetings,
  }) {
    final t = c.tunables;
    if (t.rapportTrust <= 0) return null;
    SimCharacter? best;
    for (final v in _voters(s)) {
      if (s.endorsements.contains(v.id) || _metThisWeek(s, v.id)) continue;
      final gap = t.endorsementTrust - v.trust;
      final meetings = gap <= 0 ? 1 : (gap / t.rapportTrust).ceil();
      if (meetings > maxMeetings) continue;
      if (best == null || v.trust > best.trust) best = v;
    }
    return best;
  }

  // ---- meetings ----

  Move _move(CareerState s, ContentPack c, List<Move> legal) {
    final m = s.meeting!;
    final ch = s.characters.firstWhere((x) => x.id == m.characterId);
    Move? pick(Move mv) => legal.contains(mv) ? mv : null;
    if (ch.id == s.journalistId) return _journalistMove(s, c, m, legal);
    if (ch.role == 'media') return _baronMove(s, c, m, ch, legal);
    if (!_wantsPass(s)) {
      return _gutMove(s, c, legal) ?? _befriend(m, ch, c, legal);
    }
    if (!_know(s, ch.id).priceKnown && !m.probedOnce) return const Move.probe();
    final dirty = dirtyNow(s, c);
    final bill = s.currentBill!;
    final p = _knownPrice(s, ch);
    final yesAlready = _belief(s, c, ch) >= c.tunables.leanStep;
    if (p != null && !_knownMet(s, bill, ch) && !yesAlready) {
      final edit = _priceEdit(s, c, ch, p);
      if (edit != null) return edit;
      if (dirty) {
        if (p.kind == 'rider' && p.riderClauseId != null) {
          final r = pick(Move.offerRider(p.riderClauseId!));
          if (r != null) return r;
        }
        if (p.kind == 'money' && !_refusedMoney(s).contains(ch.id)) {
          final size = (p.amount ?? 1 << 30) <= c.tunables.moneySmall
              ? 'small'
              : 'large';
          final r = pick(Move.offerMoney(size));
          if (r != null && (p.amount ?? 1 << 30) <= _amount(c, size)) {
            return r;
          }
        }
      }
    }
    if (!m.movesUsed.contains('appeal') && _appealNet(s, c, ch) > 0) {
      return const Move.appeal();
    }
    if (_belief(s, c, ch) < c.tunables.leanStep) {
      for (final mv in legal.whereType<MoveCallInFavour>()) {
        return mv;
      }
      if (dirty) {
        final threat = pick(const Move.threaten());
        if (threat != null && !m.movesUsed.contains('threaten')) return threat;
        if (!m.movesUsed.contains('promiseFavour')) {
          return const Move.promiseFavour();
        }
        if (!m.movesUsed.contains('offerMoney') &&
            !_refusedMoney(s).contains(ch.id)) {
          final r = pick(const Move.offerMoney('large'));
          if (r != null) return r;
        }
      }
    }
    // Already a yes: keep their secret quiet for a favour later.
    if (hardball) {
      final bury = pick(const Move.offerToBury());
      if (bury != null) return bury;
    }
    return _befriend(m, ch, c, legal);
  }

  /// The journalist: kill the leaked story (the hardliner), hand over the
  /// rival's dirt, then rapport.
  Move _journalistMove(
    CareerState s,
    ContentPack c,
    MeetingState m,
    List<Move> legal,
  ) {
    if (hardball &&
        _leakedStory(s) &&
        !m.movesUsed.contains('payJournalist') &&
        legal.contains(const Move.payJournalist())) {
      return const Move.payJournalist();
    }
    final dirt = Move.feedDirt(s.rivalId);
    if (legal.contains(dirt)) return dirt;
    if (!m.movesUsed.contains('rapport')) return const Move.rapport();
    return const Move.leave();
  }

  /// A media baron: learn their price, meet it if dirty and affordable,
  /// then rapport.
  Move _baronMove(
    CareerState s,
    ContentPack c,
    MeetingState m,
    SimCharacter ch,
    List<Move> legal,
  ) {
    if (!_know(s, ch.id).priceKnown && !m.probedOnce) return const Move.probe();
    final p = _knownPrice(s, ch);
    if (p != null &&
        dirtyNow(s, c) &&
        !s.currentBill!.priceMetFor.contains(ch.id)) {
      if (p.kind == 'rider' && p.riderClauseId != null) {
        final r = Move.offerRider(p.riderClauseId!);
        if (legal.contains(r)) return r;
      }
      if (p.kind == 'money' && !_refusedMoney(s).contains(ch.id)) {
        for (final size in const ['small', 'large']) {
          final r = Move.offerMoney(size);
          if (legal.contains(r) && (p.amount ?? 1 << 30) <= _amount(c, size)) {
            return r;
          }
        }
      }
    }
    if (!m.movesUsed.contains('rapport')) return const Move.rapport();
    return const Move.leave();
  }

  /// Rapport, then ask for an endorsement once trust allows, then leave.
  Move _befriend(
    MeetingState m,
    SimCharacter ch,
    ContentPack c,
    List<Move> legal,
  ) {
    if (!m.movesUsed.contains('rapport')) return const Move.rapport();
    if (ch.trust >= c.tunables.endorsementTrust &&
        legal.contains(const Move.askSupport())) {
      return const Move.askSupport();
    }
    return const Move.leave();
  }

  int _amount(ContentPack c, String size) =>
      size == 'large' ? c.tunables.moneyLarge : c.tunables.moneySmall;

  /// The clause edit that meets [ch]'s clause price without costing a
  /// vote the bill needs or leaving a bill this bot could not pay for,
  /// preferring the greener bill.
  Move? _priceEdit(CareerState s, ContentPack c, SimCharacter ch, PriceDef p) {
    final bill = s.currentBill!;
    final tag = p.tag;
    if (tag == null) return null;
    final before = _useful(_predictedYes(s, c, _funded(s, c, bill) ?? bill));
    final options = <(Move, Bill)>[];
    if (p.kind == 'cutClauseTag' && bill.clauseIds.length > 1) {
      for (final id in bill.clauseIds) {
        if ((c.clause(id).tags[tag] ?? 0) <= 0) continue;
        options.add((
          Move.cutClause(id),
          bill.copyWith(clauseIds: [...bill.clauseIds]..remove(id)),
        ));
      }
    }
    if (p.kind == 'addClauseTag' && s.meeting != null) {
      for (final mv in legalMoves(s, c).whereType<MoveAddClause>()) {
        if ((c.clause(mv.clauseId).tags[tag] ?? 0) <= 0) continue;
        options.add((
          mv,
          bill.copyWith(clauseIds: [...bill.clauseIds, mv.clauseId]),
        ));
      }
    }
    if (p.kind == 'addClauseTag' && s.meeting == null) {
      // Outside a meeting: is there any clause in the pool that would do?
      final template = c.bill(bill.templateId);
      for (final id in template.clausePool) {
        final cl = c.clause(id);
        if (bill.clauseIds.contains(id) || cl.isRider) continue;
        if ((cl.tags[tag] ?? 0) <= 0) continue;
        options.add((
          Move.addClause(id),
          bill.copyWith(clauseIds: [...bill.clauseIds, id]),
        ));
      }
    }
    Move? best;
    var bestYes = before;
    var bestGreen = double.negativeInfinity;
    for (final (mv, edited) in options) {
      final hypo = _funded(s, c, _sited(s, c, edited));
      if (hypo == null) continue;
      final yes = _useful(_predictedYes(s, c, hypo, pricedFor: ch.id));
      final green = _allClauses(hypo)
          .fold<double>(0, (a, id) => a + _green(c, id));
      if (yes > bestYes || (yes == bestYes && green > bestGreen)) {
        best = mv;
        bestYes = yes;
        bestGreen = green;
      }
    }
    return best;
  }

  /// On a rival bill: cut its most harmful clause.
  Move? _gutMove(CareerState s, ContentPack c, List<Move> legal) {
    Move? best;
    var worst = 0.0;
    for (final mv in legal.whereType<MoveCutClause>()) {
      final g = _green(c, mv.clauseId);
      if (g < worst) {
        best = mv;
        worst = g;
      }
    }
    return best;
  }
}

/// Every [n]-element subset of [pool], in pool order.
Iterable<List<String>> _combinations(List<String> pool, int n) sync* {
  if (n == 0) {
    yield const [];
    return;
  }
  for (var i = 0; i + n <= pool.length; i++) {
    for (final rest in _combinations(pool.sublist(i + 1), n - 1)) {
      yield [pool[i], ...rest];
    }
  }
}
