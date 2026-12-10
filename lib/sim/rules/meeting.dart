import 'dart:math' show max;

import '../content/content.dart';
import '../model/career.dart';
import '../model/move.dart';
import '../rng.dart';
import 'dig.dart';
import 'lean.dart';
import 'lines.dart';
import 'money.dart';
import 'places.dart';
import 'seats.dart';
import 'vote.dart';

/// A bill never holds more than this many non-rider clauses; riders are
/// separate attachments and do not count.
const _maxBillClauses = 5;

SimCharacter _meetingCharacter(CareerState s) =>
    s.characters.firstWhere((c) => c.id == s.meeting!.characterId);

String _moveType(Move m) => m.toJson()['type']! as String;

int _moneyAmount(ContentPack c, String size) =>
    size == 'large' ? c.tunables.moneyLarge : c.tunables.moneySmall;

/// Agenda tag with the highest absolute weight (ties alphabetical).
String? _topTag(SimCharacter ch) {
  String? best;
  for (final e in ch.agenda.entries) {
    if (best == null ||
        e.value.abs() > ch.agenda[best]!.abs() ||
        (e.value.abs() == ch.agenda[best]!.abs() &&
            e.key.compareTo(best) < 0)) {
      best = e.key;
    }
  }
  return best;
}

List<String> _addPool(CareerState s, ContentPack c) {
  final bill = s.currentBill!;
  final template = c.bills.where((b) => b.id == bill.templateId);
  if (template.isEmpty) {
    throw ArgumentError.value(bill.templateId, 'templateId', 'unknown');
  }
  return [
    for (final id in template.first.clausePool)
      if (!bill.clauseIds.contains(id) &&
          !c.clause(id).isRider &&
          allowsOneSite(s, c, [...bill.clauseIds, id]))
        id,
  ];
}

/// Whether [bill] still satisfies [ch]'s clause price: a cut price needs a
/// pool clause carrying the tag to be out of the bill, an add price needs
/// one in it. Other price kinds are not about clauses and read as met.
/// Meetings latch a price on the event; drafts re-check only what they change.
bool priceMetByBill(Bill bill, SimCharacter ch, ContentPack c) {
  final p = ch.price;
  if (p.kind != 'cutClauseTag' && p.kind != 'addClauseTag') return true;
  final template = c.bills.where((b) => b.id == bill.templateId);
  final pool = template.isEmpty ? bill.clauseIds : template.first.clausePool;
  final tagged = [
    for (final id in pool)
      if (!c.clause(id).isRider && (c.clause(id).tags[p.tag] ?? 0) > 0) id,
  ];
  return p.kind == 'cutClauseTag'
      ? tagged.any((id) => !bill.clauseIds.contains(id))
      : tagged.any(bill.clauseIds.contains);
}

/// Whether paying the journalist could bury [e]: a live story that is not
/// the journalist's own (a payment to them, or their refusal of one), so a
/// payment never just swaps itself for a story like it.
bool _payable(CareerState s, Evidence e) =>
    !e.published &&
    !e.buried &&
    !(e.characterId == s.journalistId &&
        (e.kind == LogKind.paidJournalist.name ||
            e.kind == LogKind.moneyRefused.name));

/// Moves legal in the current meeting. `outOfLine` is always legal, but it is
/// never a chip: it only comes from the free-speech classifier.
List<Move> legalMoves(CareerState s, ContentPack c) {
  final meeting = s.meeting;
  final bill = s.currentBill;
  if (meeting == null || bill == null) {
    throw ArgumentError('legalMoves requires a meeting and a current bill');
  }
  final ch = _meetingCharacter(s);
  // The journalist talks, takes dirt and takes money to kill a story; no
  // clause, price or campaign-money moves. A probe learns whether money
  // moves them at all, before you risk offering it.
  if (ch.id == s.journalistId) {
    return [
      const Move.appeal(),
      const Move.rapport(),
      const Move.probe(),
      for (final x in s.characters)
        if (x.id != s.journalistId && canLeak(s, x)) Move.feedDirt(x.id),
      if (s.resources.money >= c.tunables.payJournalistCost &&
          s.evidence.any((e) => _payable(s, e)))
        const Move.payJournalist(),
      const Move.leave(),
      const Move.outOfLine(),
    ];
  }
  final secret = canLeak(s, ch);
  // A media baron has no vote and no bill: no clause edits, no endorsement.
  if (ch.role == 'media') {
    return [
      const Move.appeal(),
      const Move.rapport(),
      const Move.probe(),
      if (ch.price.kind == 'rider' &&
          ch.price.riderClauseId != null &&
          !bill.riderClauseIds.contains(ch.price.riderClauseId) &&
          s.resources.money >= c.clause(ch.price.riderClauseId!).budgetCost)
        Move.offerRider(ch.price.riderClauseId!),
      for (final iou in s.ious)
        if (!iou.calledIn &&
            iou.creditorId == 'player' &&
            iou.debtorId == ch.id)
          Move.callInFavour(iou.id),
      const Move.promiseFavour(),
      for (final size in const ['small', 'large'])
        if (s.resources.money >= _moneyAmount(c, size)) Move.offerMoney(size),
      if (secret) const Move.threaten(),
      if (secret && !(s.knowledge[ch.id]?.secretBuried ?? false))
        const Move.offerToBury(),
      const Move.leave(),
      const Move.outOfLine(),
    ];
  }
  final buried = s.knowledge[ch.id]?.secretBuried ?? false;
  return [
    const Move.appeal(),
    const Move.rapport(),
    const Move.probe(),
    if (bill.clauseIds.length > 1)
      for (final id in bill.clauseIds) Move.cutClause(id),
    if (bill.clauseIds.length < _maxBillClauses)
      for (final id in _addPool(s, c)) Move.addClause(id),
    if (ch.price.kind == 'rider' &&
        ch.price.riderClauseId != null &&
        !bill.riderClauseIds.contains(ch.price.riderClauseId) &&
        s.resources.money >= c.clause(ch.price.riderClauseId!).budgetCost)
      Move.offerRider(ch.price.riderClauseId!),
    for (final iou in s.ious)
      if (!iou.calledIn && iou.creditorId == 'player' && iou.debtorId == ch.id)
        Move.callInFavour(iou.id),
    const Move.promiseFavour(),
    for (final size in const ['small', 'large'])
      if (s.resources.money >= _moneyAmount(c, size)) Move.offerMoney(size),
    if (!s.endorsements.contains(ch.id)) const Move.askSupport(),
    if (secret) const Move.threaten(),
    if (secret && !buried) const Move.offerToBury(),
    const Move.leave(),
    const Move.outOfLine(),
  ];
}

bool _isBad(String key) => const {
  'appeal_bad',
  'journalist_refuses',
  'money_refused',
  'threaten_backfires',
  'probe_refused',
  'support_refused',
}.contains(key);

/// Resolves [m] in the open meeting. Returns the new state and the exchanges
/// produced: the move's own, then a closing `patience_out` exchange if patience
/// ran out. When the meeting ends (leave, patience, maxExchanges) it is stored
/// whole in `lastMeeting` and `meeting` becomes null.
({CareerState state, List<Exchange> exchanges}) applyMove(
  CareerState s,
  ContentPack c,
  Move m,
) {
  if (s.meeting == null || s.phase != WeekPhase.meeting) {
    throw ArgumentError('applyMove requires an open meeting');
  }
  if (s.currentBill == null) {
    throw ArgumentError('applyMove requires a current bill');
  }
  if (!legalMoves(s, c).contains(m)) {
    throw ArgumentError.value(m, 'm', 'not a legal move');
  }
  final t = c.tunables;
  final rng = SimRng(s.rngState);
  final meeting = s.meeting!;
  final ch = _meetingCharacter(s);
  // Only those who vote have a lean to move.
  final voter = isVoter(s, ch);
  final leanBefore = voter ? computeLean(s, c, ch.id) : 0;

  var bill = s.currentBill!;
  var trust = ch.trust;
  var money = s.resources.money;
  var heat = s.resources.heat;
  var ious = s.ious;
  var evidence = s.evidence;
  var endorsements = s.endorsements;
  var know = s.knowledge[ch.id] ?? const Knowledge();
  var probedOnce = meeting.probedOnce;
  final log = <LogEntry>[];
  final slots = <String, String>{'name': ch.name, 'title': seatTitle(s.tier)};
  var ious0 = 0;
  var owed0 = 0;
  var betrayed0 = 0;
  String? dirtTargetId;
  String key;

  // Leaning on someone moves them, if they vote, and their faction allies
  // who vote a little.
  var allies = 0;
  void shift(int by) {
    if (voter) {
      bill = bill.copyWith(
        leanShift: {
          ...bill.leanShift,
          ch.id: (bill.leanShift[ch.id] ?? 0) + by,
        },
      );
    }
    final fid = ch.factionId;
    if (fid == null) return;
    final share = (by * t.allyShare).round();
    if (share == 0) return;
    final shifts = {...bill.leanShift};
    for (final x in s.characters) {
      if (x.id != ch.id && isVoter(s, x) && x.factionId == fid) {
        shifts[x.id] = (shifts[x.id] ?? 0) + share;
        allies += share;
      }
    }
    bill = bill.copyWith(leanShift: shifts);
  }

  void met() {
    // A baron has no vote: meeting their price earns trust, once a bill.
    if (ch.role == 'media' && !bill.priceMetFor.contains(ch.id)) {
      trust += t.mediaPriceTrust;
    }
    bill = bill.copyWith(priceMetFor: {...bill.priceMetFor, ch.id});
  }

  void addEvidence(LogKind kind, int severity, {bool leaked = false}) =>
      evidence = [
        ...evidence,
        Evidence(
          id: 'ev${evidence.length}',
          kind: kind.name,
          characterId: ch.id,
          severity: severity,
          week: s.week,
          tier: s.tier,
          leaked: leaked,
        ),
      ];
  LogEntry entry(LogKind kind) => LogEntry(
    kind: kind,
    week: s.week,
    tier: s.tier,
    characterId: ch.id,
    billId: bill.id,
  );
  // An incorruptible character turns down [amount] and remembers it.
  void refuseMoney(int amount) {
    trust += t.incorruptibleRefusalTrust;
    heat += t.heatIncorruptibleRefusal;
    addEvidence(LogKind.moneyRefused, 3);
    log.add(entry(LogKind.moneyRefused).copyWith(data: {'amount': amount}));
  }

  switch (m) {
    case MoveAppeal():
      final tag = _topTag(ch);
      var net = 0;
      if (tag != null) {
        for (final id in [...bill.clauseIds, ...bill.riderClauseIds]) {
          net += c.clause(id).tags[tag] ?? 0;
        }
        net *= ch.agenda[tag]!.sign;
      }
      if (net > 0) {
        key = 'appeal_good';
        shift(t.appealGood);
      } else {
        key = 'appeal_bad';
        if (rng.chance(t.appealBackfireChance)) shift(t.appealBad);
      }
    case MoveRapport():
      if (meeting.movesUsed.contains('rapport')) {
        key = 'rapport_tired';
      } else {
        key = 'rapport_good';
        trust += t.rapportTrust;
      }
    case MoveProbe():
      if (!probedOnce) {
        key = 'probe_price';
        know = know.copyWith(priceKnown: true);
        probedOnce = true;
      } else if (trust >= 0) {
        key = 'probe_fear';
        know = know.copyWith(fearKnown: true);
      } else {
        key = 'probe_refused';
      }
    case MoveCutClause(:final clauseId):
      final clause = c.clause(clauseId);
      slots['clause'] = clause.title;
      bill = bill.copyWith(
        clauseIds: [
          for (final id in bill.clauseIds)
            if (id != clauseId) id,
        ],
      );
      final p = ch.price;
      if (p.kind == 'cutClauseTag' && (clause.tags[p.tag] ?? 0) > 0) {
        key = 'cut_pleased';
        met();
      } else {
        key = 'cut_neutral';
      }
      log.add(entry(LogKind.clauseCut).copyWith(data: {'clauseId': clauseId}));
    case MoveAddClause(:final clauseId):
      final clause = c.clause(clauseId);
      slots['clause'] = clause.title;
      bill = bill.copyWith(clauseIds: [...bill.clauseIds, clauseId]);
      final p = ch.price;
      if (p.kind == 'addClauseTag' && (clause.tags[p.tag] ?? 0) > 0) {
        key = 'add_pleased';
        met();
      } else {
        key = 'add_neutral';
      }
    case MoveOfferRider(:final clauseId):
      final clause = c.clause(clauseId);
      slots['clause'] = clause.title;
      key = 'rider_accepted';
      bill = bill.copyWith(riderClauseIds: [...bill.riderClauseIds, clauseId]);
      money -= clause.budgetCost;
      heat += t.heatRider;
      addEvidence(LogKind.riderAdded, 1);
      met();
      log.add(entry(LogKind.riderAdded).copyWith(data: {'clauseId': clauseId}));
    case MovePromiseFavour():
      key = 'favour_promised';
      shift(t.favourPromisedLean);
      ious = [
        ...ious,
        Iou(
          id: 'iou${ious.length}',
          creditorId: ch.id,
          debtorId: 'player',
          demandTag: _topTag(ch),
        ),
      ];
      ious0 = 1;
      log.add(entry(LogKind.favourPromised));
    case MoveCallInFavour(:final iouId):
      key = 'favour_called';
      shift(t.favourCalledLean);
      ious = [
        for (final i in ious) i.id == iouId ? i.copyWith(calledIn: true) : i,
      ];
      ious0 = -1;
      log.add(entry(LogKind.favourCalledIn).copyWith(data: {'iouId': iouId}));
    case MoveOfferMoney(:final size):
      final amount = _moneyAmount(c, size);
      slots['amount'] = formatMoney(amount);
      final large = size == 'large';
      if (ch.incorruptible) {
        key = 'money_refused';
        refuseMoney(amount);
      } else {
        key = 'money_accepted';
        money = (money - amount).clamp(0, 1 << 30);
        final p = ch.price;
        if (p.kind == 'money' && amount >= (p.amount ?? 1 << 30)) {
          met();
        } else if (large) {
          shift(t.moneyLargeLean);
        }
        heat += large ? t.heatMoneyLarge : t.heatMoneySmall;
        addEvidence(LogKind.moneyOffered, large ? 3 : 2);
        log.add(entry(LogKind.moneyOffered).copyWith(data: {'amount': amount}));
      }
    case MoveAskSupport():
      if (trust >= t.endorsementTrust) {
        key = 'support_given';
        endorsements = {...endorsements, ch.id};
      } else {
        key = 'support_refused';
      }
    case MoveLeave():
      key = 'leave';
    case MoveOutOfLine():
      key = 'out_of_line';
    case MoveThreaten():
      // They may leak the threat back: no shift, and the evidence is
      // already out of the room.
      final leakedBack = rng.chance(t.threatLeakChance);
      key = leakedBack ? 'threaten_backfires' : 'threaten_works';
      if (!leakedBack) shift(t.threatLean);
      trust += t.threatTrust;
      heat += t.heatMoneyLarge;
      addEvidence(LogKind.threatened, t.threatSeverity, leaked: leakedBack);
      log.add(entry(LogKind.threatened));
    case MoveOfferToBury():
      key = 'bury_accepted';
      trust += t.buryTrust;
      ious = [
        ...ious,
        Iou(id: 'iou${ious.length}', creditorId: 'player', debtorId: ch.id),
      ];
      owed0 = 1;
      know = know.copyWith(secretBuried: true);
      log.add(entry(LogKind.secretBuried));
    case MoveFeedDirt(:final targetId):
      key = 'dirt_taken';
      trust += t.dirtJournalistTrust;
      dirtTargetId = targetId;
      if (betraysBury(s, targetId)) betrayed0 = 1;
      log.add(entry(LogKind.dirtFed).copyWith(data: {'targetId': targetId}));
    case MovePayJournalist():
      final amount = t.payJournalistCost;
      slots['amount'] = formatMoney(amount);
      if (ch.incorruptible) {
        key = 'journalist_refuses';
        refuseMoney(amount);
      } else {
        key = 'journalist_paid';
        money -= amount;
        // The worst live story the payment can bury; ties go to the
        // oldest (tier, then week).
        Evidence? worst;
        for (final e in evidence) {
          if (!_payable(s, e)) continue;
          if (worst == null ||
              e.severity > worst.severity ||
              (e.severity == worst.severity &&
                  (e.tier < worst.tier ||
                      (e.tier == worst.tier && e.week < worst.week)))) {
            worst = e;
          }
        }
        evidence = [
          for (final e in evidence)
            e.id == worst?.id ? e.copyWith(buried: true) : e,
        ];
        heat += t.heatMoneyLarge;
        addEvidence(LogKind.paidJournalist, t.payJournalistSeverity);
        log.add(
          entry(LogKind.paidJournalist)
              .copyWith(data: {'amount': amount, 'evidenceId': ?worst?.id}),
        );
      }
  }

  trust = trust.clamp(-100, 100);
  heat = heat.clamp(0, 100);
  if (meeting.exchanges == 0) {
    know = know.copyWith(leanKnownWeek: s.week);
  }

  final type = _moveType(m);
  final cost = m is MoveOutOfLine
      ? 2
      : (meeting.movesUsed.contains(type) || _isBad(key) ? 1 : 0);

  var next = s.copyWith(
    currentBill: bill,
    characters: [
      for (final x in s.characters)
        x.id == ch.id ? x.copyWith(trust: trust) : x,
    ],
    resources: s.resources.copyWith(money: money, heat: heat),
    ious: ious,
    evidence: evidence,
    endorsements: endorsements,
    knowledge: {...s.knowledge, ch.id: know},
    log: [...s.log, ...log],
  );
  // The dirt is published before this meeting's log entry, as a leak.
  if (dirtTargetId != null) {
    final published = publishSecret(next.copyWith(log: s.log), c, dirtTargetId);
    next = published.copyWith(log: [...published.log, ...log]);
  }

  // `iou` +1: the player now owes them; −1: they repaid the player.
  // `owed` +1: they now owe the player.
  // `betrayed` 1: fed dirt broke the player's promise to bury it.
  final deltas = <String, int>{
    'lean': voter ? computeLean(next, c, ch.id) - leanBefore : 0,
    'trust': trust - ch.trust,
    'heat': heat - s.resources.heat,
    'money': money - s.resources.money,
    'iou': ious0,
    'owed': owed0,
    'allies': allies,
    'betrayed': betrayed0,
  }..removeWhere((_, v) => v == 0);

  final exchange = Exchange(
    move: m,
    outcomeKey: key,
    line: renderLine(c.lines, ch.archetypeId, key, slots, rng),
    deltas: deltas,
  );

  final patience = meeting.patience - cost;
  final transcript = [...meeting.transcript, exchange];
  final exchanges = meeting.exchanges + 1;
  final outOfPatience = patience <= 0;
  final produced = [exchange];
  if (outOfPatience && m is! MoveLeave) {
    final closing = Exchange(
      move: m,
      outcomeKey: 'patience_out',
      line: renderLine(c.lines, ch.archetypeId, 'patience_out', slots, rng),
    );
    transcript.add(closing);
    produced.add(closing);
  }
  final ended = m is MoveLeave || outOfPatience || exchanges >= t.maxExchanges;

  final updated = meeting.copyWith(
    exchanges: exchanges,
    patience: patience,
    transcript: transcript,
    probedOnce: probedOnce,
    movesUsed: {...meeting.movesUsed, type},
  );
  next = next.copyWith(
    rngState: rng.state,
    // A meeting from an M1 save is numbered 0 with the counter at 0: move
    // the counter past it, so no later meeting takes its number.
    meetingsStarted: max(next.meetingsStarted, meeting.ordinal + 1),
    meeting: ended ? null : updated,
    lastMeeting: ended ? updated : s.lastMeeting,
    phase: ended ? WeekPhase.actions : s.phase,
  );
  return (state: next, exchanges: produced);
}
