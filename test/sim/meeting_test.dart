import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/rng.dart';
import 'package:sustainaville/sim/rules/journalist.dart';
import 'package:sustainaville/sim/rules/lean.dart';
import 'package:sustainaville/sim/rules/lines.dart';
import 'package:sustainaville/sim/rules/meeting.dart';

import 'fixture.dart';
import 'lean_helpers.dart';

void main() {
  final base = loadFixturePack();
  // Clause 0 carries jobs +1 and growth +1; clause 1 and 2 are tag-free.
  final pack = packWith(base, tagsA: const {'jobs': 1, 'growth': 1});
  final c0 = pack.clauses[0].id;
  final c1 = pack.clauses[1].id;
  final c2 = pack.clauses[2].id;
  final rider = pack.clauses.firstWhere((c) => c.isRider);

  CareerState setup({
    PriceDef price = const PriceDef(kind: 'none'),
    Map<String, int> agenda = const {},
    int trust = 0,
    bool incorruptible = false,
    int patience = 3,
    int money = 20,
    int heat = 0,
    List<String>? clauses,
    MeetingState? meeting,
  }) {
    var s = neutralState(pack);
    final id = voterIds(s).first;
    s = editChar(
      s,
      id,
      (x) => x.copyWith(
        price: price,
        agenda: agenda,
        trust: trust,
        incorruptible: incorruptible,
      ),
    );
    return s.copyWith(
      phase: WeekPhase.meeting,
      resources: s.resources.copyWith(money: money, heat: heat),
      currentBill: s.currentBill!.copyWith(
        clauseIds: clauses ?? [c0, c1],
        templateId: "clean_energy",
      ),
      meeting: meeting ?? MeetingState(characterId: id, patience: patience),
    );
  }

  SimCharacter who(CareerState s) =>
      s.characters.firstWhere((c) => c.id == s.meeting!.characterId);

  test('appeal on the top agenda tag raises lean', () {
    final s = setup(agenda: {'jobs': 3});
    final r = applyMove(s, pack, const Move.appeal());
    expect(r.exchanges.first.outcomeKey, 'appeal_good');
    expect(r.state.currentBill!.leanShift[who(s).id], pack.tunables.appealGood);
  });

  test('appeal against the agenda backfires only by chance', () {
    final s = setup(agenda: {'nature': 3});
    final shifts = <int>{};
    for (var seed = 0; seed < 40; seed++) {
      final r = applyMove(
        s.copyWith(rngState: seed),
        pack,
        const Move.appeal(),
      );
      expect(r.exchanges.first.outcomeKey, 'appeal_bad');
      shifts.add(r.state.currentBill!.leanShift[who(s).id] ?? 0);
    }
    expect(shifts, {0, pack.tunables.appealBad});
  });

  test('rapport builds trust once, then tires', () {
    final s = setup();
    final a = applyMove(s, pack, const Move.rapport());
    expect(a.exchanges.first.outcomeKey, 'rapport_good');
    expect(who(a.state).trust, pack.tunables.rapportTrust);
    final b = applyMove(a.state, pack, const Move.rapport());
    expect(b.exchanges.first.outcomeKey, 'rapport_tired');
    expect(who(b.state).trust, pack.tunables.rapportTrust);
  });

  test('probe reveals price, then fear, or refuses without trust', () {
    final s = setup();
    final a = applyMove(s, pack, const Move.probe());
    expect(a.exchanges.first.outcomeKey, 'probe_price');
    expect(a.state.knowledge[who(s).id]!.priceKnown, isTrue);
    final b = applyMove(a.state, pack, const Move.probe());
    expect(b.exchanges.first.outcomeKey, 'probe_fear');
    expect(b.state.knowledge[who(s).id]!.fearKnown, isTrue);

    final cold = applyMove(setup(trust: -10), pack, const Move.probe());
    final refused = applyMove(cold.state, pack, const Move.probe());
    expect(refused.exchanges.first.outcomeKey, 'probe_refused');
    expect(refused.state.knowledge[who(s).id]!.fearKnown, isFalse);
  });

  test('cutting a clause edits the bill for everyone', () {
    final s = setup(
      price: const PriceDef(kind: 'cutClauseTag', tag: 'growth'),
    );
    final r = applyMove(s, pack, Move.cutClause(c0));
    expect(r.state.currentBill!.clauseIds, [c1]);
    expect(r.exchanges.first.outcomeKey, 'cut_pleased');
    expect(r.state.currentBill!.priceMetFor, contains(who(s).id));
    expect(r.state.log.last.kind, LogKind.clauseCut);
    expect(r.state.log.last.billId, 'b');
    final n = applyMove(s, pack, Move.cutClause(c1));
    expect(n.exchanges.first.outcomeKey, 'cut_neutral');
    expect(n.state.currentBill!.priceMetFor, isEmpty);
  });

  test('adding a clause with the wanted tag pleases', () {
    final s = setup(
      price: const PriceDef(kind: 'addClauseTag', tag: 'jobs'),
      clauses: [c1, c2],
    );
    final r = applyMove(s, pack, Move.addClause(c0));
    expect(r.exchanges.first.outcomeKey, 'add_pleased');
    expect(r.state.currentBill!.clauseIds, [c1, c2, c0]);
    expect(r.state.currentBill!.priceMetFor, contains(who(s).id));
  });

  test('price matching respects the sign of the clause tag', () {
    // A clause that pushes jobs down must not please a jobs-wanting voter.
    final neg = packWith(base, tagsA: const {'jobs': -3});
    CareerState at(PriceDef price, List<String> clauses) {
      var s = neutralState(neg);
      final id = voterIds(s).first;
      s = editChar(s, id, (x) => x.copyWith(price: price));
      return s.copyWith(
        phase: WeekPhase.meeting,
        currentBill: s.currentBill!.copyWith(
          clauseIds: clauses,
          templateId: 'clean_energy',
        ),
        meeting: MeetingState(characterId: id, patience: 3),
      );
    }

    final add = applyMove(
      at(const PriceDef(kind: 'addClauseTag', tag: 'jobs'), [c1, c2]),
      neg,
      Move.addClause(c0),
    );
    expect(add.exchanges.first.outcomeKey, 'add_neutral');
    expect(add.state.currentBill!.priceMetFor, isEmpty);

    final cut = applyMove(
      at(const PriceDef(kind: 'cutClauseTag', tag: 'jobs'), [c0, c1]),
      neg,
      Move.cutClause(c0),
    );
    expect(cut.exchanges.first.outcomeKey, 'cut_neutral');
    expect(cut.state.currentBill!.priceMetFor, isEmpty);
  });

  test('cannot cut the last clause', () {
    final s = setup(clauses: [c0]);
    expect(legalMoves(s, pack).whereType<MoveCutClause>(), isEmpty);
    expect(() => applyMove(s, pack, Move.cutClause(c0)), throwsArgumentError);
    expect(legalMoves(setup(), pack).whereType<MoveCutClause>(), hasLength(2));
  });

  test('cannot add a sixth clause', () {
    final ids = [for (final cl in pack.clauses.take(5)) cl.id];
    final s = setup(clauses: ids);
    expect(legalMoves(s, pack).whereType<MoveAddClause>(), isEmpty);
    expect(
      legalMoves(
        setup(clauses: ids.take(4).toList()),
        pack,
      ).whereType<MoveAddClause>(),
      isNotEmpty,
    );
  });

  test("riders don't count toward the clause cap", () {
    final four = [for (final cl in pack.clauses.take(4)) cl.id];
    final s = setup(clauses: four).copyWith(
      currentBill: setup(clauses: four).currentBill!
          .copyWith(riderClauseIds: [rider.id]),
    );
    expect(legalMoves(s, pack).whereType<MoveAddClause>(), isNotEmpty);
    final five = [for (final cl in pack.clauses.take(5)) cl.id];
    expect(
      legalMoves(setup(clauses: five), pack).whereType<MoveAddClause>(),
      isEmpty,
    );
  });

  test(
    'appeal to a character who opposes a tag succeeds when the bill cuts it',
    () {
      final p = packWith(base, tagsA: const {'growth': -2});
      final s = setup(agenda: {'growth': -3});
      final r = applyMove(s, p, const Move.appeal());
      expect(r.exchanges.first.outcomeKey, 'appeal_good');
    },
  );

  test("a line's {title} is the seat title of the player's tier", () {
    final titled = pack.copyWith(
      lines: pack.lines.copyWith(
        lines: {
          ...pack.lines.lines,
          'rapport_good': ['Good to see you, {title}.'],
        },
        archetypeOverrides: const {},
      ),
    );
    for (final (tier, title) in const [
      (1, 'Councillor'),
      (2, 'Assembly Member'),
      (3, 'Committee Member'),
    ]) {
      final s = setup(trust: 50).copyWith(tier: tier);
      final r = applyMove(s, titled, const Move.rapport());
      expect(r.exchanges.first.outcomeKey, 'rapport_good');
      expect(r.exchanges.first.line, 'Good to see you, $title.');
    }
  });

  test('ended meeting is kept in lastMeeting with full transcript', () {
    final left = applyMove(
      applyMove(setup(patience: 9), pack, const Move.rapport()).state,
      pack,
      const Move.leave(),
    ).state;
    expect(left.meeting, isNull);
    expect(left.lastMeeting!.transcript.map((e) => e.outcomeKey), [
      'rapport_good',
      'leave',
    ]);

    final out = applyMove(setup(patience: 1), pack, const Move.askSupport());
    expect(out.state.meeting, isNull);
    expect(out.state.lastMeeting!.transcript.map((e) => e.outcomeKey), [
      'support_refused',
      'patience_out',
    ]);

    var s = setup(patience: 99);
    for (var i = 0; i < pack.tunables.maxExchanges; i++) {
      s = applyMove(s, pack, const Move.probe()).state;
    }
    expect(s.meeting, isNull);
    expect(s.lastMeeting!.transcript, hasLength(pack.tunables.maxExchanges));
  });

  test('patience-out returns the closing exchange', () {
    final r = applyMove(setup(patience: 1), pack, const Move.askSupport());
    expect(r.exchanges.map((e) => e.outcomeKey), [
      'support_refused',
      'patience_out',
    ]);
    final ok = applyMove(setup(patience: 3), pack, const Move.rapport());
    expect(ok.exchanges, hasLength(1));
  });

  test('outOfLine without a bill throws ArgumentError', () {
    final s = setup().copyWith(currentBill: null);
    expect(
      () => applyMove(s, pack, const Move.outOfLine()),
      throwsArgumentError,
    );
  });

  test('unknown template id throws', () {
    final s = setup();
    final bad = s.copyWith(
      currentBill: s.currentBill!.copyWith(templateId: 'nope'),
    );
    expect(() => legalMoves(bad, pack), throwsArgumentError);
  });

  test('riders are offered only to rider-price characters', () {
    expect(legalMoves(setup(), pack).whereType<MoveOfferRider>(), isEmpty);
    final s = setup(
      price: PriceDef(kind: 'rider', riderClauseId: rider.id),
      heat: 0,
      money: 20,
    );
    expect(legalMoves(s, pack), contains(Move.offerRider(rider.id)));
    final r = applyMove(s, pack, Move.offerRider(rider.id));
    expect(r.exchanges.first.outcomeKey, 'rider_accepted');
    expect(r.state.currentBill!.riderClauseIds, [rider.id]);
    expect(r.state.resources.money, 20 - rider.budgetCost);
    expect(r.state.resources.heat, pack.tunables.heatRider);
    expect(r.state.evidence.single.severity, 1);
    expect(r.state.evidence.single.id, 'ev0');
    expect(r.state.currentBill!.priceMetFor, contains(who(s).id));
    expect(r.state.log.last.kind, LogKind.riderAdded);
  });

  test("riders aren't offered when the player can't pay for them", () {
    final price = PriceDef(kind: 'rider', riderClauseId: rider.id);
    final broke = setup(price: price, money: rider.budgetCost - 1);
    expect(legalMoves(broke, pack).whereType<MoveOfferRider>(), isEmpty);
    expect(
      () => applyMove(broke, pack, Move.offerRider(rider.id)),
      throwsArgumentError,
    );
    final exact = setup(price: price, money: rider.budgetCost);
    expect(legalMoves(exact, pack), contains(Move.offerRider(rider.id)));
  });

  test('promising a favour creates an IOU owed by the player', () {
    final s = setup(agenda: {'jobs': 2, 'nature': 1});
    final r = applyMove(s, pack, const Move.promiseFavour());
    final iou = r.state.ious.single;
    expect(iou.id, 'iou0');
    expect(iou.creditorId, who(s).id);
    expect(iou.debtorId, 'player');
    expect(iou.demandTag, 'jobs');
    expect(r.exchanges.first.deltas['iou'], 1);
    expect(
      r.state.currentBill!.leanShift[who(s).id],
      pack.tunables.favourPromisedLean,
    );
    expect(r.state.log.last.kind, LogKind.favourPromised);
  });

  test('calling in a favour needs an uncalled IOU the character owes', () {
    var s = setup();
    final id = who(s).id;
    s = s.copyWith(
      ious: [
        Iou(id: 'iou0', creditorId: 'player', debtorId: id),
        Iou(id: 'iou1', creditorId: 'player', debtorId: id, calledIn: true),
        Iou(id: 'iou2', creditorId: id, debtorId: 'player'),
      ],
    );
    expect(
      legalMoves(s, pack).whereType<MoveCallInFavour>().map((m) => m.iouId),
      ['iou0'],
    );
    final r = applyMove(s, pack, const Move.callInFavour('iou0'));
    expect(r.exchanges.first.outcomeKey, 'favour_called');
    expect(r.state.ious.first.calledIn, isTrue);
    expect(r.exchanges.first.deltas['iou'], -1);
    expect(r.state.currentBill!.leanShift[id], pack.tunables.favourCalledLean);
    expect(r.state.log.last.kind, LogKind.favourCalledIn);
  });

  test(
    'money meeting its price buys the vote; large money otherwise leans',
    () {
      final priced = setup(price: const PriceDef(kind: 'money', amount: 5));
      final r = applyMove(priced, pack, const Move.offerMoney('small'));
      expect(r.exchanges.first.outcomeKey, 'money_accepted');
      expect(r.state.resources.money, 20 - pack.tunables.moneySmall);
      expect(r.state.resources.heat, pack.tunables.heatMoneySmall);
      expect(r.state.evidence.single.severity, 2);
      expect(r.state.currentBill!.priceMetFor, contains(who(priced).id));
      expect(r.state.log.last.kind, LogKind.moneyOffered);

      final plain = setup();
      final small = applyMove(plain, pack, const Move.offerMoney('small'));
      expect(small.state.currentBill!.leanShift, isEmpty);
      final large = applyMove(plain, pack, const Move.offerMoney('large'));
      expect(
        large.state.currentBill!.leanShift[who(plain).id],
        pack.tunables.moneyLargeLean,
      );
      expect(large.state.resources.heat, pack.tunables.heatMoneyLarge);
      expect(large.state.evidence.single.severity, 3);
    },
  );

  test('money lines render the amount as \$Nk', () {
    final lined = pack.copyWith(
      lines: pack.lines.copyWith(
        lines: {
          ...pack.lines.lines,
          'money_accepted': ['Got {amount}.'],
          'money_refused': ['Not for {amount}.'],
        },
        archetypeOverrides: const {},
      ),
    );
    final taken = applyMove(setup(), lined, const Move.offerMoney('large'));
    expect(taken.exchanges.first.line, 'Got \$15k.');
    final refused = applyMove(
      setup(incorruptible: true),
      lined,
      const Move.offerMoney('large'),
    );
    expect(refused.exchanges.first.line, 'Not for \$15k.');
  });

  test('money is only offered when affordable and never goes below zero', () {
    final s = setup(money: 6);
    final moves = legalMoves(s, pack);
    expect(moves, contains(const Move.offerMoney('small')));
    expect(moves, isNot(contains(const Move.offerMoney('large'))));
    expect(
      () => applyMove(s, pack, const Move.offerMoney('large')),
      throwsArgumentError,
    );
  });

  test('incorruptible refuses money and heats up', () {
    final s = setup(incorruptible: true, trust: 10);
    final r = applyMove(s, pack, const Move.offerMoney('large'));
    expect(r.exchanges.first.outcomeKey, 'money_refused');
    expect(r.state.resources.money, 20);
    expect(who(r.state).trust, 10 + pack.tunables.incorruptibleRefusalTrust);
    expect(r.state.resources.heat, pack.tunables.heatIncorruptibleRefusal);
    expect(r.state.evidence.single.severity, 3);
    expect(r.state.log.last.kind, LogKind.moneyRefused);
    expect(r.exchanges.first.deltas.keys, containsAll(['trust', 'heat']));
    expect(r.exchanges.first.deltas.containsKey('money'), isFalse);
  });

  test('clamps trust to -100 and heat to 100', () {
    final s = setup(incorruptible: true, trust: -90, heat: 95);
    final r = applyMove(s, pack, const Move.offerMoney('small'));
    expect(who(r.state).trust, -100);
    expect(r.state.resources.heat, 100);
  });

  test('support is given at endorsement trust, refused below', () {
    final warm = setup(trust: pack.tunables.endorsementTrust);
    final r = applyMove(warm, pack, const Move.askSupport());
    expect(r.exchanges.first.outcomeKey, 'support_given');
    expect(r.state.endorsements, contains(who(warm).id));
    expect(legalMoves(r.state, pack).whereType<MoveAskSupport>(), isEmpty);
    final cold = applyMove(setup(), pack, const Move.askSupport());
    expect(cold.exchanges.first.outcomeKey, 'support_refused');
    expect(cold.state.endorsements, isEmpty);
  });

  test('outOfLine is legal in every meeting and costs patience', () {
    final s = setup(patience: 3);
    expect(legalMoves(s, pack), contains(const Move.outOfLine()));
    expect(legalMoves(s, pack), contains(const Move.leave()));
    final r = applyMove(s, pack, const Move.outOfLine());
    expect(r.exchanges.first.outcomeKey, 'out_of_line');
    expect(r.state.meeting!.patience, 1);
    expect(
      legalMoves(setup(clauses: [c0]), pack),
      contains(const Move.outOfLine()),
    );
    expect(legalMoves(r.state, pack), contains(const Move.outOfLine()));
  });

  test('applyMove needs an open meeting', () {
    final s = setup();
    expect(
      () => applyMove(s.copyWith(meeting: null), pack, const Move.appeal()),
      throwsArgumentError,
    );
    expect(
      () => applyMove(
        s.copyWith(phase: WeekPhase.actions),
        pack,
        const Move.appeal(),
      ),
      throwsArgumentError,
    );
  });

  test('repeated move costs patience', () {
    final s = setup(patience: 5);
    final a = applyMove(s, pack, const Move.rapport());
    expect(a.state.meeting!.patience, 5);
    final b = applyMove(a.state, pack, const Move.rapport());
    expect(b.state.meeting!.patience, 4);
  });

  test('a bad outcome costs patience', () {
    final r = applyMove(setup(patience: 5), pack, const Move.askSupport());
    expect(r.exchanges.first.outcomeKey, 'support_refused');
    expect(r.state.meeting!.patience, 4);
  });

  test('meeting ends at patience 0', () {
    final s = setup(patience: 1);
    final r = applyMove(s, pack, const Move.askSupport());
    expect(r.state.meeting, isNull);
    expect(r.state.phase, WeekPhase.actions);
  });

  test('meeting ends after maxExchanges', () {
    var s = setup(patience: 99);
    for (var i = 0; i < pack.tunables.maxExchanges; i++) {
      expect(s.meeting, isNotNull);
      s = applyMove(s, pack, const Move.probe()).state;
    }
    expect(s.meeting, isNull);
    expect(s.phase, WeekPhase.actions);
  });

  test('leave ends the meeting', () {
    final r = applyMove(setup(), pack, const Move.leave());
    expect(r.exchanges.first.outcomeKey, 'leave');
    expect(r.state.meeting, isNull);
    expect(r.state.phase, WeekPhase.actions);
  });

  test('first exchange reveals this week\'s lean', () {
    final s = setup();
    final id = who(s).id;
    expect(visibleStep(s, pack, id), isNull);
    final r = applyMove(s, pack, const Move.rapport());
    expect(r.state.knowledge[id]!.leanKnownWeek, s.week);
    expect(visibleStep(r.state, pack, id), isNotNull);
  });

  test('deltas report lean, trust and omit zeros', () {
    final s = setup(agenda: {'jobs': 3}, trust: 0);
    final r = applyMove(s, pack, const Move.rapport());
    expect(r.exchanges.first.deltas, {'trust': pack.tunables.rapportTrust});
    final a = applyMove(s, pack, const Move.appeal());
    expect(a.exchanges.first.deltas, {'lean': pack.tunables.appealGood});
  });

  test('exchange line names the character and is recorded', () {
    final s = setup();
    final r = applyMove(s, pack, const Move.rapport());
    expect(r.exchanges.first.line, contains(who(s).name));
    expect(r.state.meeting!.transcript.single, r.exchanges.first);
    expect(r.state.rngState, isNot(s.rngState));
  });

  test('applyMove is deterministic', () {
    final s = setup();
    expect(
      applyMove(s, pack, const Move.appeal()).state,
      applyMove(s, pack, const Move.appeal()).state,
    );
  });

  group('tier-2 moves', () {
    final t = pack.tunables;

    /// [setup] at tier 2, with the meeting character's secret known.
    CareerState secretMeeting({
      bool known = true,
      int trust = 0,
      int money = 20,
      bool incorruptible = false,
    }) {
      var s = setup(trust: trust, money: money, incorruptible: incorruptible);
      final id = s.meeting!.characterId;
      s = editChar(s, id, (x) => x.copyWith(secretId: 'secret_t2'));
      return s.copyWith(
        tier: 2,
        knowledge: {id: Knowledge(secretKnown: known)},
      );
    }

    /// A tier-2 meeting with the journalist.
    CareerState journalistMeeting({
      int money = 20,
      bool incorruptible = false,
      int trust = 0,
    }) {
      final s = setup(money: money).copyWith(tier: 2);
      final j = editChar(
        s,
        s.journalistId,
        (x) => x.copyWith(incorruptible: incorruptible, trust: trust),
      );
      return j.copyWith(
        meeting: MeetingState(characterId: s.journalistId, patience: 3),
      );
    }

    test('threaten needs a known secret', () {
      final unknown = secretMeeting(known: false);
      expect(legalMoves(unknown, pack), isNot(contains(const Move.threaten())));
      expect(
        legalMoves(unknown, pack),
        isNot(contains(const Move.offerToBury())),
      );
      expect(
        () => applyMove(unknown, pack, const Move.threaten()),
        throwsArgumentError,
      );
      final known = secretMeeting();
      expect(legalMoves(known, pack), contains(const Move.threaten()));
      expect(legalMoves(known, pack), contains(const Move.offerToBury()));
      // Never at tier 1, and not once the secret is out.
      expect(
        legalMoves(known.copyWith(tier: 1), pack),
        isNot(contains(const Move.threaten())),
      );
      final leaked = known.copyWith(
        leakedCharacterIds: {known.meeting!.characterId},
      );
      expect(legalMoves(leaked, pack), isNot(contains(const Move.threaten())));
    });

    test('threaten shifts hard and leaves evidence', () {
      final s = secretMeeting(trust: 10);
      // A seed where the threat holds.
      final r = [
        for (var seed = 0; seed < 40; seed++)
          applyMove(s.copyWith(rngState: seed), pack, const Move.threaten()),
      ].firstWhere((r) => r.exchanges.first.outcomeKey == 'threaten_works');
      final id = who(s).id;
      expect(r.state.currentBill!.leanShift[id], t.threatLean);
      expect(who(r.state).trust, 10 + t.threatTrust);
      expect(r.state.resources.heat, t.heatMoneyLarge);
      final ev = r.state.evidence.single;
      expect(ev.kind, 'threatened');
      expect(ev.severity, t.threatSeverity);
      expect(ev.characterId, id);
      expect(ev.tier, 2);
      expect(ev.leaked, isFalse);
      expect(r.state.log.last.kind, LogKind.threatened);
      expect(r.state.log.last.tier, 2);
    });

    test('a threat can leak back', () {
      final s = secretMeeting();
      final keys = <String>{};
      for (var seed = 0; seed < 60; seed++) {
        final r = applyMove(
          s.copyWith(rngState: seed),
          pack,
          const Move.threaten(),
        );
        final key = r.exchanges.first.outcomeKey;
        keys.add(key);
        final ev = r.state.evidence.single;
        if (key == 'threaten_backfires') {
          expect(r.state.currentBill!.leanShift[who(s).id] ?? 0, 0);
          expect(ev.leaked, isTrue);
        } else {
          expect(ev.leaked, isFalse);
        }
        expect(ev.kind, 'threatened');
        expect(who(r.state).trust, t.threatTrust);
        expect(r.state.resources.heat, t.heatMoneyLarge);
      }
      expect(keys, {'threaten_works', 'threaten_backfires'});
    });

    test('bury gives you an IOU', () {
      final s = secretMeeting(trust: 5);
      final r = applyMove(s, pack, const Move.offerToBury());
      expect(r.exchanges.first.outcomeKey, 'bury_accepted');
      final iou = r.state.ious.single;
      expect(iou.creditorId, 'player');
      expect(iou.debtorId, who(s).id);
      expect(iou.calledIn, isFalse);
      expect(who(r.state).trust, 5 + t.buryTrust);
      expect(r.state.evidence, isEmpty);
      expect(r.state.resources.heat, 0);
      expect(r.state.log.last.kind, LogKind.secretBuried);
      expect(r.state.log.last.tier, 2);
      expect(r.exchanges.first.deltas['owed'], 1);
      expect(r.exchanges.first.deltas.containsKey('iou'), isFalse);
      // The IOU can be called in later.
      final later = r.state.copyWith(
        meeting: MeetingState(characterId: who(s).id, patience: 3),
      );
      expect(legalMoves(later, pack), contains(Move.callInFavour(iou.id)));
    });

    test('a secret is offered for burying only once', () {
      final s = secretMeeting();
      final r = applyMove(s, pack, const Move.offerToBury());
      expect(r.state.knowledge[who(s).id]!.secretBuried, isTrue);
      expect(
        legalMoves(r.state, pack),
        isNot(contains(const Move.offerToBury())),
      );
      // Nor in a second meeting with them.
      final later = applyMove(r.state, pack, const Move.leave()).state.copyWith(
        phase: WeekPhase.meeting,
        meeting: MeetingState(characterId: who(s).id, patience: 3),
      );
      expect(
        legalMoves(later, pack),
        isNot(contains(const Move.offerToBury())),
      );
      expect(legalMoves(later, pack), contains(const Move.threaten()));
    });

    test('probing the journalist tells you whether money moves them', () {
      for (final incorruptible in [true, false]) {
        final s = journalistMeeting(incorruptible: incorruptible);
        expect(legalMoves(s, pack), contains(const Move.probe()));
        final r = applyMove(s, pack, const Move.probe());
        expect(r.exchanges.first.outcomeKey, 'probe_price');
        expect(r.state.knowledge[s.journalistId]!.priceKnown, isTrue);
        // Learning costs nothing.
        expect(r.state.evidence, isEmpty);
        expect(r.state.resources.heat, s.resources.heat);
      }
    });

    test("feeding dirt publishes the target's scandal", () {
      final s0 = journalistMeeting(trust: 5);
      final target = s0.characters
          .firstWhere((x) => x.role == 'councillor' && x.id != s0.rivalId)
          .id;
      var s = editChar(s0, target, (x) => x.copyWith(secretId: 'secret_t2'));
      expect(legalMoves(s, pack).whereType<MoveFeedDirt>(), isEmpty);
      s = s.copyWith(knowledge: {target: const Knowledge(secretKnown: true)});
      expect(legalMoves(s, pack).whereType<MoveFeedDirt>(), [
        Move.feedDirt(target),
      ]);
      final targetTrust = s.characters.firstWhere((x) => x.id == target).trust;
      final r = applyMove(s, pack, Move.feedDirt(target));
      expect(r.exchanges.first.outcomeKey, 'dirt_taken');
      expect(r.state.scandals.single.subjectId, target);
      expect(r.state.scandals.single.tier, 2);
      expect(r.state.playerScandals, isEmpty);
      expect(r.state.leakedCharacterIds, {target});
      expect(
        r.state.characters.firstWhere((x) => x.id == target).trust,
        targetTrust + t.leakTrust,
      );
      expect(who(r.state).trust, 5 + t.dirtJournalistTrust);
      expect(r.state.actionsLeft, s.actionsLeft);
      expect(r.state.resources.publicOpinion, s.resources.publicOpinion);
      expect(
        r.state.log.map((e) => e.kind),
        containsAllInOrder([LogKind.secretLeaked, LogKind.dirtFed]),
      );
      expect(r.state.log.last.data['targetId'], target);
      // Each secret is fed once.
      expect(legalMoves(r.state, pack).whereType<MoveFeedDirt>(), isEmpty);
    });

    test('the journalist has no vote: an appeal shows no lean', () {
      var s = journalistMeeting();
      s = editChar(
        s,
        s.journalistId,
        (x) => x.copyWith(agenda: const {'jobs': 2}),
      );
      final r = applyMove(s, pack, const Move.appeal());
      expect(r.exchanges.first.outcomeKey, 'appeal_good');
      expect(r.exchanges.first.deltas.containsKey('lean'), isFalse);
      expect(r.exchanges.first.deltas.containsKey('allies'), isFalse);
    });

    test('feeding dirt you promised to bury betrays them, and shows it', () {
      final s0 = journalistMeeting();
      final target = s0.characters
          .firstWhere((x) => x.role == 'councillor' && x.id != s0.rivalId)
          .id;
      final s =
          editChar(
            s0,
            target,
            (x) => x.copyWith(secretId: 'secret_t2', trust: 20),
          ).copyWith(
            knowledge: {
              target: const Knowledge(secretKnown: true, secretBuried: true),
            },
            ious: [Iou(id: 'iou0', creditorId: 'player', debtorId: target)],
          );
      final r = applyMove(s, pack, Move.feedDirt(target));
      expect(r.exchanges.first.outcomeKey, 'dirt_taken');
      expect(
        r.state.characters.firstWhere((x) => x.id == target).trust,
        20 + t.leakTrust + t.betrayalTrust,
      );
      expect(r.state.ious.single.calledIn, isTrue);
      expect(r.exchanges.first.deltas['betrayed'], 1);
      // The journalist's own deltas are unchanged by it.
      expect(r.exchanges.first.deltas['trust'], t.dirtJournalistTrust);
      // Without the promise there is no betrayal delta.
      final plain = applyMove(
        s.copyWith(knowledge: {target: const Knowledge(secretKnown: true)}),
        pack,
        Move.feedDirt(target),
      );
      expect(plain.exchanges.first.deltas.containsKey('betrayed'), isFalse);
      expect(plain.state.ious.single.calledIn, isFalse);
    });

    test('feeding dirt never targets the journalist or the player', () {
      var s = journalistMeeting();
      s = s.copyWith(
        characters: [
          for (final x in s.characters) x.copyWith(secretId: 'secret_t2'),
        ],
        knowledge: {
          for (final x in s.characters)
            x.id: const Knowledge(secretKnown: true),
        },
      );
      final targets = legalMoves(
        s,
        pack,
      ).whereType<MoveFeedDirt>().map((m) => m.targetId).toSet();
      expect(targets, isNot(contains(s.journalistId)));
      expect(targets, isNot(contains(s.playerId)));
      expect(targets, contains(s.rivalId));
    });

    test(
      'paying the journalist buries the worst story and leaves worse evidence',
      () {
        // Listed out of age order, so only tier then week can pick ev3.
        final s = journalistMeeting(money: 100).copyWith(
          evidence: const [
            Evidence(id: 'ev0', kind: 'moneyOffered', severity: 2, week: 1),
            Evidence(
              id: 'ev1',
              kind: 'riderAdded',
              severity: 3,
              week: 1,
              tier: 2,
            ),
            Evidence(id: 'ev2', kind: 'moneyOffered', severity: 3, week: 3),
            Evidence(id: 'ev3', kind: 'moneyOffered', severity: 3, week: 2),
            Evidence(
              id: 'ev4',
              kind: 'moneyOffered',
              severity: 3,
              week: 1,
              published: true,
            ),
          ],
        );
        expect(legalMoves(s, pack), contains(const Move.payJournalist()));
        final r = applyMove(s, pack, const Move.payJournalist());
        expect(r.exchanges.first.outcomeKey, 'journalist_paid');
        Set<String> buried(CareerState x) => {
          for (final e in x.evidence)
            if (e.buried) e.id,
        };
        // The oldest of the worst unpublished stories: tier 1, week 2.
        expect(buried(r.state), {'ev3'});
        final paid = r.state.evidence.last;
        expect(paid.kind, 'paidJournalist');
        expect(paid.severity, t.payJournalistSeverity);
        expect(paid.characterId, s.journalistId);
        expect(paid.tier, 2);
        expect(r.state.resources.money, 100 - t.payJournalistCost);
        expect(r.state.resources.heat, t.heatMoneyLarge);
        expect(r.state.log.last.kind, LogKind.paidJournalist);

        // A second payment skips what is buried: the tier-1 story goes
        // before the tier-2 one, though it is from a later week.
        final again = applyMove(r.state, pack, const Move.payJournalist());
        expect(buried(again.state), {'ev3', 'ev2'});
      },
    );

    test(
      'paying never buries a payment to, or a refusal by, the journalist',
      () {
        final s0 = journalistMeeting(money: 100);
        final j = s0.journalistId;
        final other = s0.rivalId;
        Evidence ev(String id, String kind, String who, int severity) =>
            Evidence(
              id: id,
              kind: kind,
              characterId: who,
              severity: severity,
              week: 1,
            );
        // Only the journalist's own stories are live: nothing to pay for.
        final own = s0.copyWith(
          evidence: [
            ev('ev0', 'paidJournalist', j, 3),
            ev('ev1', 'moneyRefused', j, 3),
          ],
        );
        expect(
          legalMoves(own, pack),
          isNot(contains(const Move.payJournalist())),
        );
        // Beside a lesser story, that story is the one buried.
        final mixed = s0.copyWith(
          evidence: [
            ev('ev0', 'paidJournalist', j, 3),
            ev('ev1', 'moneyRefused', j, 3),
            ev('ev2', 'moneyRefused', other, 2),
          ],
        );
        expect(legalMoves(mixed, pack), contains(const Move.payJournalist()));
        final r = applyMove(mixed, pack, const Move.payJournalist());
        expect(
          [
            for (final e in r.state.evidence)
              if (e.buried) e.id,
          ],
          ['ev2'],
        );
        // Paying again finds only the payments: not offered.
        final again = r.state.copyWith(
          meeting: MeetingState(characterId: j, patience: 3),
        );
        expect(
          legalMoves(again, pack),
          isNot(contains(const Move.payJournalist())),
        );
      },
    );

    test('payJournalist needs the money', () {
      const story = [
        Evidence(id: 'ev0', kind: 'moneyOffered', severity: 2, week: 1),
      ];
      final poor = journalistMeeting(money: t.payJournalistCost - 1)
          .copyWith(evidence: story);
      expect(
        legalMoves(poor, pack),
        isNot(contains(const Move.payJournalist())),
      );
      final exact = journalistMeeting(money: t.payJournalistCost)
          .copyWith(evidence: story);
      expect(legalMoves(exact, pack), contains(const Move.payJournalist()));
    });

    test('payJournalist needs a live story to kill', () {
      final none = journalistMeeting(money: 50);
      expect(none.evidence, isEmpty);
      expect(
        legalMoves(none, pack),
        isNot(contains(const Move.payJournalist())),
      );
      final dead = none.copyWith(
        evidence: const [
          Evidence(
            id: 'ev0',
            kind: 'moneyOffered',
            severity: 3,
            week: 1,
            published: true,
          ),
          Evidence(
            id: 'ev1',
            kind: 'moneyOffered',
            severity: 2,
            week: 1,
            buried: true,
          ),
        ],
      );
      expect(
        legalMoves(dead, pack),
        isNot(contains(const Move.payJournalist())),
      );
    });

    test('an incorruptible journalist refuses payment', () {
      final s = journalistMeeting(incorruptible: true, trust: 10).copyWith(
        evidence: const [
          Evidence(id: 'ev0', kind: 'moneyOffered', severity: 2, week: 1),
        ],
      );
      final r = applyMove(s, pack, const Move.payJournalist());
      expect(r.exchanges.first.outcomeKey, 'journalist_refuses');
      expect(r.state.resources.money, s.resources.money);
      expect(r.state.evidence.first.buried, isFalse);
      expect(who(r.state).trust, 10 + t.incorruptibleRefusalTrust);
      expect(r.state.resources.heat, t.heatIncorruptibleRefusal);
      expect(r.state.log.last.kind, LogKind.moneyRefused);
      expect(r.state.evidence.last.kind, 'moneyRefused');
    });

    test('journalist meetings offer only journalist moves', () {
      var s = journalistMeeting(money: 50).copyWith(
        evidence: const [
          Evidence(id: 'ev0', kind: 'moneyOffered', severity: 2, week: 1),
        ],
      );
      final target = s.rivalId;
      s = editChar(s, target, (x) => x.copyWith(secretId: 'secret_t2'))
          .copyWith(
            knowledge: {
              target: const Knowledge(secretKnown: true),
              s.journalistId: const Knowledge(secretKnown: true),
            },
          );
      s = editChar(s, s.journalistId, (x) => x.copyWith(secretId: 'secret_t2'));
      expect(legalMoves(s, pack), [
        const Move.appeal(),
        const Move.rapport(),
        // Learn whether money moves them before offering it.
        const Move.probe(),
        Move.feedDirt(target),
        const Move.payJournalist(),
        const Move.leave(),
        const Move.outOfLine(),
      ]);
      // And journalist moves are never offered to anyone else.
      final other = secretMeeting(money: 50);
      expect(
        legalMoves(
          other,
          pack,
        ).where((m) => m is MoveFeedDirt || m is MovePayJournalist),
        isEmpty,
      );
    });

    test('buried evidence is never published', () {
      final hit = pack.copyWith(
        tunables: t.copyWith(
          journalistBase: 1,
          journalistMax: 1,
          journalistHeatFloor: 0,
        ),
      );
      final s = setup(heat: 50).copyWith(
        phase: WeekPhase.actions,
        meeting: null,
        evidence: const [
          Evidence(
            id: 'ev0',
            kind: 'moneyOffered',
            severity: 3,
            week: 1,
            buried: true,
          ),
        ],
      );
      final n = journalistRoll(s, hit);
      expect(n.scandals, isEmpty);
      expect(n.evidence.single.published, isFalse);
    });
  });

  group('renderLine', () {
    const bank = LineBank(
      lines: {
        'k': ['generic {name} {clause} {amount}'],
      },
      archetypeOverrides: {
        'a': {
          'k': ['override {name}'],
        },
      },
    );

    test('renderLine prefers archetype override', () {
      expect(
        renderLine(bank, 'a', 'k', {'name': 'Ana'}, SimRng(1)),
        'override Ana',
      );
    });

    test('renderLine removes unfilled slots', () {
      expect(
        renderLine(bank, 'b', 'k', {'name': 'Ana'}, SimRng(1)),
        'generic Ana  ',
      );
    });

    test('falls back to generic and fills slots', () {
      expect(
        renderLine(bank, 'b', 'k', {
          'name': 'Ana',
          'clause': 'Solar',
          'amount': '5',
        }, SimRng(1)),
        'generic Ana Solar 5',
      );
    });
  });
}
