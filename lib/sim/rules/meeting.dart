import '../content/content.dart';
import '../model/career.dart';
import '../model/move.dart';
import '../rng.dart';
import 'lean.dart';
import 'lines.dart';

/// A bill never holds more than this many clauses (riders included).
const _maxBillClauses = 5;

SimCharacter _meetingCharacter(CareerState s) =>
    s.characters.firstWhere((c) => c.id == s.meeting!.characterId);

String _moveType(Move m) => m.toJson()['type']! as String;

int _moneyAmount(ContentPack c, String size) =>
    size == 'large' ? c.tunables.moneyLarge : c.tunables.moneySmall;

/// Agenda tag with the highest weight (ties broken alphabetically).
String? _topTag(SimCharacter ch) {
  String? best;
  for (final e in ch.agenda.entries) {
    if (best == null ||
        e.value > ch.agenda[best]! ||
        (e.value == ch.agenda[best] && e.key.compareTo(best) < 0)) {
      best = e.key;
    }
  }
  return best;
}

List<String> _addPool(CareerState s, ContentPack c) {
  final bill = s.currentBill!;
  final template = c.bills.where((b) => b.id == bill.templateId);
  final pool = template.isNotEmpty
      ? template.first.clausePool
      : [
          for (final cl in c.clauses)
            if (!cl.isRider) cl.id,
        ];
  return [
    for (final id in pool)
      if (!bill.clauseIds.contains(id) && !bill.riderClauseIds.contains(id)) id,
  ];
}

/// Moves the player may pick in the current meeting. `outOfLine` is never
/// offered here; it only comes from the free-speech classifier.
List<Move> legalMoves(CareerState s, ContentPack c) {
  final meeting = s.meeting;
  final bill = s.currentBill;
  if (meeting == null || bill == null) {
    throw ArgumentError('legalMoves requires a meeting and a current bill');
  }
  final ch = _meetingCharacter(s);
  final billSize = bill.clauseIds.length + bill.riderClauseIds.length;
  return [
    const Move.appeal(),
    const Move.rapport(),
    const Move.probe(),
    if (bill.clauseIds.length > 1)
      for (final id in bill.clauseIds) Move.cutClause(id),
    if (billSize < _maxBillClauses)
      for (final id in _addPool(s, c)) Move.addClause(id),
    if (ch.price.kind == 'rider' &&
        ch.price.riderClauseId != null &&
        !bill.riderClauseIds.contains(ch.price.riderClauseId))
      Move.offerRider(ch.price.riderClauseId!),
    for (final iou in s.ious)
      if (!iou.calledIn && iou.creditorId == 'player' && iou.debtorId == ch.id)
        Move.callInFavour(iou.id),
    const Move.promiseFavour(),
    for (final size in const ['small', 'large'])
      if (s.resources.money >= _moneyAmount(c, size)) Move.offerMoney(size),
    if (!s.endorsements.contains(ch.id)) const Move.askSupport(),
    const Move.leave(),
  ];
}

bool _isBad(String key) => const {
  'appeal_bad',
  'money_refused',
  'probe_refused',
  'support_refused',
}.contains(key);

/// Resolves [m] in the open meeting and returns the new state plus the
/// exchange it produced. When patience runs out, the meeting is closed and a
/// final `patience_out` exchange is appended to the transcript before it is
/// dropped; the returned exchange is always the one for [m] itself.
({CareerState state, Exchange exchange}) applyMove(
  CareerState s,
  ContentPack c,
  Move m,
) {
  if (s.meeting == null || s.phase != WeekPhase.meeting) {
    throw ArgumentError('applyMove requires an open meeting');
  }
  if (m is! MoveOutOfLine && !legalMoves(s, c).contains(m)) {
    throw ArgumentError.value(m, 'm', 'not a legal move');
  }
  final t = c.tunables;
  final rng = SimRng(s.rngState);
  final meeting = s.meeting!;
  final ch = _meetingCharacter(s);
  final leanBefore = computeLean(s, c, ch.id);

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
  final slots = <String, String>{'name': ch.name};
  var ious0 = 0;
  String key;

  void shift(int by) => bill = bill.copyWith(
    leanShift: {...bill.leanShift, ch.id: (bill.leanShift[ch.id] ?? 0) + by},
  );
  void met() => bill = bill.copyWith(priceMetFor: {...bill.priceMetFor, ch.id});
  void addEvidence(LogKind kind, int severity) => evidence = [
    ...evidence,
    Evidence(
      id: 'ev${evidence.length}',
      kind: kind.name,
      characterId: ch.id,
      severity: severity,
      week: s.week,
    ),
  ];
  LogEntry entry(LogKind kind) =>
      LogEntry(kind: kind, week: s.week, characterId: ch.id, billId: bill.id);

  switch (m) {
    case MoveAppeal():
      final tag = _topTag(ch);
      var net = 0;
      if (tag != null) {
        for (final id in [...bill.clauseIds, ...bill.riderClauseIds]) {
          net += c.clause(id).tags[tag] ?? 0;
        }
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
      if (p.kind == 'cutClauseTag' && (clause.tags[p.tag] ?? 0) != 0) {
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
      if (p.kind == 'addClauseTag' && (clause.tags[p.tag] ?? 0) != 0) {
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
      money = (money - clause.budgetCost).clamp(0, 1 << 30);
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
      slots['amount'] = '$amount';
      final large = size == 'large';
      if (ch.incorruptible) {
        key = 'money_refused';
        trust += t.incorruptibleRefusalTrust;
        heat += t.heatIncorruptibleRefusal;
        addEvidence(LogKind.moneyRefused, 3);
        log.add(entry(LogKind.moneyRefused).copyWith(data: {'amount': amount}));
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

  final deltas = <String, int>{
    'lean': computeLean(next, c, ch.id) - leanBefore,
    'trust': trust - ch.trust,
    'heat': heat - s.resources.heat,
    'money': money - s.resources.money,
    'iou': ious0,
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
  if (outOfPatience && m is! MoveLeave) {
    // The closing exchange is part of the record of this meeting.
    transcript.add(
      Exchange(
        move: m,
        outcomeKey: 'patience_out',
        line: renderLine(c.lines, ch.archetypeId, 'patience_out', slots, rng),
      ),
    );
  }
  final ended = m is MoveLeave || outOfPatience || exchanges >= t.maxExchanges;

  next = next.copyWith(
    rngState: rng.state,
    meeting: ended
        ? null
        : meeting.copyWith(
            exchanges: exchanges,
            patience: patience,
            transcript: transcript,
            probedOnce: probedOnce,
            movesUsed: {...meeting.movesUsed, type},
          ),
    phase: ended ? WeekPhase.actions : s.phase,
  );
  return (state: next, exchange: exchange);
}
