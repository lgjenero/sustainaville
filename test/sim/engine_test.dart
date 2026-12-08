import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/tunables.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/model/world.dart';
import 'package:sustainaville/sim/rng.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import 'fixture.dart';

void main() {
  final pack = loadFixturePack();

  CareerState career(int seed) => generateCareer(content: pack, seed: seed);

  List<String> councillorIds(CareerState s) => [
    for (final c in s.characters)
      if (c.role == 'councillor') c.id,
  ];

  CareerState step(CareerState s, PlayerAction a) => reduce(s, pack, a);

  /// Meets [id] and leaves at once.
  CareerState meetAndLeave(CareerState s, String id) {
    s = step(s, PlayerAction.meet(id));
    return step(s, const PlayerAction.move(Move.leave()));
  }

  test('full scripted career reaches an ending', () {
    var s = career(1);
    final weeks = pack.tunables.weeksTier1;
    for (var w = 1; w <= weeks && s.phase != WeekPhase.ended; w++) {
      expect(s.phase, WeekPhase.briefing);
      expect(s.week, w);
      s = step(s, const PlayerAction.startWeek());
      expect(s.currentBill, isNotNull);
      expect(s.actionsLeft, pack.tunables.actionsPerWeek);
      s = step(s, PlayerAction.meet(councillorIds(s).first));
      expect(s.phase, WeekPhase.meeting);
      for (final m in const [Move.rapport(), Move.appeal(), Move.leave()]) {
        if (s.phase != WeekPhase.meeting) break;
        s = step(s, PlayerAction.move(m));
      }
      expect(s.phase, WeekPhase.actions);
      expect(s.lastMeeting, isNotNull);
      s = step(s, const PlayerAction.toVote());
      s = step(s, const PlayerAction.castVote(true));
      expect(s.playerVote!['player'], isTrue);
      expect(s.playerVote!.length, 5);
      if (s.phase == WeekPhase.ended) break;
      expect(s.phase, WeekPhase.recap);
      s = step(s, const PlayerAction.nextWeek());
    }
    if (s.phase == WeekPhase.election) {
      s = step(s, const PlayerAction.holdElection());
      expect(s.resources.money, 0);
    }
    expect(s.phase, WeekPhase.ended);
    expect(s.ending, isNotNull);
    expect(s.finalScore, isNotNull);
    expect(s.passedBills.length + s.failedBills.length, weeks);
    expect(legalActions(s, pack), isEmpty);
  });

  group('record term', () {
    CareerState atVote(String sponsor, int lean) {
      final s = step(career(1), const PlayerAction.startWeek());
      return s.copyWith(
        phase: WeekPhase.vote,
        currentBill: s.currentBill!.copyWith(
          sponsor: sponsor,
          leanShift: {for (final id in councillorIds(s)) id: lean},
        ),
      );
    }

    test('the player passing their bill raises opinion', () {
      final s = atVote('player', 100);
      final n = step(s, const PlayerAction.castVote(true));
      expect(n.passedBills.last.sponsor, 'player');
      expect(
        n.resources.publicOpinion,
        s.resources.publicOpinion + pack.tunables.billPassedOpinion,
      );
    });

    test('the player failing their bill lowers opinion', () {
      final s = atVote('player', -100);
      final n = step(s, const PlayerAction.castVote(true));
      expect(n.failedBills.last.sponsor, 'player');
      expect(
        n.resources.publicOpinion,
        s.resources.publicOpinion - pack.tunables.billFailedOpinion,
      );
    });

    test('the bill log carries the record-term opinion change', () {
      final passed = step(
        atVote('player', 100),
        const PlayerAction.castVote(true),
      );
      final pLog = passed.log.lastWhere((e) => e.kind == LogKind.billPassed);
      expect(pLog.data['opinionDelta'], pack.tunables.billPassedOpinion);

      final failed = step(
        atVote('player', -100),
        const PlayerAction.castVote(true),
      );
      final fLog = failed.log.lastWhere((e) => e.kind == LogKind.billFailed);
      expect(fLog.data['opinionDelta'], -pack.tunables.billFailedOpinion);

      final rival = step(
        atVote('rival', 100),
        const PlayerAction.castVote(true),
      );
      final rLog = rival.log.lastWhere((e) => e.kind == LogKind.billPassed);
      expect(rLog.data.containsKey('opinionDelta'), isFalse);
    });

    test('other sponsors leave opinion alone', () {
      for (final sponsor in ['rival', 'crisis']) {
        for (final lean in [100, -100]) {
          final s = atVote(sponsor, lean);
          final n = step(s, const PlayerAction.castVote(true));
          expect(n.resources.publicOpinion, s.resources.publicOpinion);
        }
      }
    });
  });

  test('illegal action throws', () {
    final s = career(1);
    expect(
      () => step(s, const PlayerAction.toVote()),
      throwsA(isA<IllegalAction>()),
    );
    expect(
      () => step(s, const PlayerAction.castVote(true)),
      throwsA(isA<IllegalAction>()),
    );
    final a = step(s, const PlayerAction.startWeek());
    expect(
      () => step(a, PlayerAction.meet(a.journalistId)),
      throwsA(isA<IllegalAction>()),
    );
    expect(
      () => step(a, const PlayerAction.move(Move.leave())),
      throwsA(isA<IllegalAction>()),
    );
  });

  test('actions run out then only toVote', () {
    var s = step(career(1), const PlayerAction.startWeek());
    final id = councillorIds(s).first;
    for (var i = 0; i < pack.tunables.actionsPerWeek; i++) {
      expect(legalActions(s, pack), contains(PlayerAction.meet(id)));
      s = meetAndLeave(s, id); // re-meeting the same person is allowed
    }
    expect(s.actionsLeft, 0);
    expect(legalActions(s, pack), [const PlayerAction.toVote()]);
  });

  test('fundraise and goPublic cost an action; donors give once', () {
    var s = step(career(1), const PlayerAction.startWeek());
    final donorId = pack.donors.first.id;
    final money = s.resources.money;
    s = step(s, PlayerAction.fundraise(donorId));
    expect(s.actionsLeft, pack.tunables.actionsPerWeek - 1);
    expect(s.resources.money, money + pack.donors.first.amount);
    expect(s.donorsTapped, {donorId});
    expect(
      legalActions(s, pack),
      isNot(contains(PlayerAction.fundraise(donorId))),
    );
    final camp = pack.campaigns.first;
    s = step(s, PlayerAction.goPublic(camp.id));
    expect(s.actionsLeft, pack.tunables.actionsPerWeek - 2);
    final broke = s.copyWith(resources: s.resources.copyWith(money: 0));
    expect(legalActions(broke, pack).whereType<GoPublic>(), isEmpty);
  });

  test('passed bill changes the world', () {
    var s = step(career(1), const PlayerAction.startWeek());
    s = step(s, const PlayerAction.toVote());
    final bill = s.currentBill!;
    // Every voter strongly yes.
    s = s.copyWith(
      currentBill: bill.copyWith(
        leanShift: {for (final id in councillorIds(s)) id: 500},
      ),
    );
    final deltas = <Stat, double>{};
    for (final id in [...bill.clauseIds, ...bill.riderClauseIds]) {
      pack.clause(id).effects.forEach((k, v) {
        deltas[k] = (deltas[k] ?? 0) + v;
      });
    }
    final before = s.world;
    s = step(s, const PlayerAction.castVote(true));
    expect(s.world, before.apply(deltas));
    expect(deltas, isNotEmpty);
    expect(s.world, isNot(before));
    expect(s.passedBills.single.id, bill.id);
    expect(s.log.any((e) => e.kind == LogKind.billPassed), isTrue);
    expect(s.playerVote!.values.every((v) => v), isTrue);
  });

  test('failed bill leaves the world alone', () {
    var s = step(career(1), const PlayerAction.startWeek());
    s = step(s, const PlayerAction.toVote());
    s = s.copyWith(
      currentBill: s.currentBill!.copyWith(
        leanShift: {for (final id in councillorIds(s)) id: -500},
      ),
    );
    final before = s.world;
    s = step(s, const PlayerAction.castVote(true));
    expect(s.world, before);
    expect(s.failedBills.single.id, 'bill_w1');
    expect(s.log.any((e) => e.kind == LogKind.billFailed), isTrue);
  });

  List<PlayerAction> randomWalk(int seed, {int maxSteps = 400}) {
    final rng = SimRng(seed);
    var s = career(seed);
    final actions = <PlayerAction>[];
    for (var i = 0; i < maxSteps; i++) {
      final legal = legalActions(s, pack);
      if (s.phase == WeekPhase.ended) {
        expect(legal, isEmpty);
        return actions;
      }
      expect(legal, isNotEmpty, reason: 'seed $seed step $i ${s.phase}');
      // The empty draft only says drafting is possible; it is never played.
      final a = rng.pick([
        for (final x in legal)
          if (!(x is Draft && x.clauseIds.isEmpty)) x,
      ]);
      actions.add(a);
      s = reduce(s, pack, a);
    }
    fail('seed $seed did not end within $maxSteps steps');
  }

  test('an M1 save opened mid-meeting never reuses its meeting number, and '
      'the dice are untouched', () {
    var s = step(career(3), const PlayerAction.startWeek());
    final ids = councillorIds(s);
    s = meetAndLeave(s, ids[0]);
    s = step(s, PlayerAction.meet(ids[1]));
    expect(s.meeting!.ordinal, 1);

    // As M1 saved it: no meeting numbers at all.
    final json = jsonDecode(jsonEncode(s.toJson())) as Map<String, dynamic>;
    json.remove('meetingsStarted');
    (json['meeting'] as Map).remove('ordinal');
    final m1 = CareerState.fromJson(json);
    expect(m1.meeting!.ordinal, 0);
    expect(m1.meetingsStarted, 0);

    // The old meeting goes on (its lines are keyed by ordinal 0), ends, and
    // the next week's first meeting must not be 0 again.
    CareerState onward(CareerState x) {
      x = step(x, const PlayerAction.move(Move.rapport()));
      x = step(x, const PlayerAction.move(Move.leave()));
      x = step(x, const PlayerAction.toVote());
      x = step(x, const PlayerAction.castVote(true));
      x = step(x, const PlayerAction.nextWeek());
      x = step(x, const PlayerAction.startWeek());
      return step(x, PlayerAction.meet(ids[2]));
    }

    final fromM1 = onward(m1);
    expect(fromM1.meeting!.ordinal, isNot(0));
    expect(fromM1.meetingsStarted, greaterThan(fromM1.meeting!.ordinal));
    expect(fromM1.rngState, onward(s).rngState, reason: 'RNG untouched');
  });

  test('deterministic replay', () {
    final actions = randomWalk(7);
    CareerState play() {
      var s = career(7);
      for (final a in actions) {
        s = reduce(s, pack, a);
      }
      return s;
    }

    final a = play();
    final b = play();
    expect(a.phase, WeekPhase.ended);
    expect(b, a);
    // Actions survive a JSON round trip.
    expect([
      for (final x in actions) PlayerAction.fromJson(x.toJson()),
    ], actions);
  });

  test('legalActions never empty until career ends', () {
    for (var seed = 0; seed < 500; seed++) {
      randomWalk(seed);
    }
  });

  test('codex unlocks on every ending including disgrace', () {
    final base = career(1);
    final election = base.copyWith(
      phase: WeekPhase.election,
      week: pack.tunables.weeksTier1,
      log: const [LogEntry(kind: LogKind.billPassed, week: 1)],
    );
    for (final (tier, opinion, ending) in [
      (3, 100, Ending.completed),
      (1, 0, Ending.votedOut),
    ]) {
      final s = reduce(
        election.copyWith(
          tier: tier,
          week: pack.tunables.weeksFor(tier),
          resources: election.resources.copyWith(publicOpinion: opinion),
        ),
        pack,
        const PlayerAction.holdElection(),
      );
      expect(s.ending, ending);
      expect(s.phase, WeekPhase.ended);
      expect(s.codexUnlocked, ['cap_and_trade']);
      expect(
        s.log.last.kind,
        ending == Ending.completed ? LogKind.electionWon : LogKind.electionLost,
      );
    }

    // A tier-1 win is not an ending: no Codex yet.
    final won = reduce(
      election.copyWith(
        resources: election.resources.copyWith(publicOpinion: 100),
      ),
      pack,
      const PlayerAction.holdElection(),
    );
    expect(won.ending, isNull);
    expect(won.phase, WeekPhase.promotion);
    expect(won.codexUnlocked, isEmpty);

    // Disgrace: the journalist always publishes, and one story is enough.
    final sure = pack.copyWith(
      tunables: pack.tunables.copyWith(
        journalistBase: 1,
        journalistMax: 1,
        journalistHeatFloor: 0,
      ),
    );
    var s = reduce(base, sure, const PlayerAction.startWeek());
    s = reduce(s, sure, const PlayerAction.toVote());
    s = s.copyWith(
      resources: s.resources.copyWith(heat: 80),
      evidence: [
        Evidence(
          id: 'ev0',
          kind: 'dirtyDonation',
          severity: sure.tunables.disgraceSeverity,
          week: 1,
        ),
      ],
      log: [
        ...s.log,
        const LogEntry(kind: LogKind.donorStrings, week: 1),
      ],
    );
    s = reduce(s, sure, const PlayerAction.castVote(false));
    expect(s.ending, Ending.disgraced);
    expect(s.phase, WeekPhase.ended);
    expect(s.finalScore, isNotNull);
    expect(s.codexUnlocked, contains('lobbying'));
    expect(legalActions(s, sure), isEmpty);
  });
}
