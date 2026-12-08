import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/rules/dig.dart';
import 'package:sustainaville/sim/rules/election.dart';
import 'package:sustainaville/sim/rules/journalist.dart';
import 'package:sustainaville/sim/rules/meeting.dart';
import 'package:sustainaville/sim/rules/promotion.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import 'fixture.dart';

void main() {
  final pack = loadFixturePack();
  final t = pack.tunables;

  CareerState tier1(int seed) => generateCareer(content: pack, seed: seed);

  /// A tier-2 career in the actions phase with money to spend.
  CareerState tier2(int seed, {int money = 20}) {
    var s = tier1(seed)
        .copyWith(phase: WeekPhase.promotion, tierScores: const [50.0]);
    s = reduce(s, pack, const PlayerAction.promote());
    s = reduce(s, pack, const PlayerAction.startWeek());
    return s.copyWith(resources: s.resources.copyWith(money: money));
  }

  CareerState withSecret(CareerState s, String id, {String? secret}) =>
      s.copyWith(
        characters: [
          for (final ch in s.characters)
            ch.id == id ? ch.copyWith(secretId: secret) : ch,
        ],
      );

  List<PlayerAction> digs(CareerState s) => [
    for (final a in legalActions(s, pack))
      if (a is Dig) a,
  ];

  test('dig is not offered at tier 1', () {
    var s = reduce(tier1(1), pack, const PlayerAction.startWeek());
    s = s.copyWith(resources: s.resources.copyWith(money: 50));
    expect(s.tier, 1);
    expect(legalActions(s, pack).where((a) => a is Dig || a is Leak), isEmpty);
  });

  test('dig is offered per affordable spend for each eligible target', () {
    final s = tier2(1);
    expect(s.tier, 2);
    final targets = {for (final a in digs(s)) (a as Dig).characterId};
    expect(targets, isNot(contains(s.playerId)));
    expect(targets, contains(s.rivalId));
    expect(targets, contains(s.chiefId));
    expect(targets, contains(s.journalistId));
    for (final id in targets) {
      expect(
        digs(s)
            .where((a) => (a as Dig).characterId == id)
            .map((a) => (a as Dig).spend),
        [0, 5, 10],
      );
    }
    final poor = s.copyWith(resources: s.resources.copyWith(money: 5));
    expect(digs(poor).map((a) => (a as Dig).spend).toSet(), {0, 5});
  });

  test('dig, leak and fed dirt never reach a retired character', () {
    var s = tier2(1, money: 50);
    final retiredId = s.retiredIds.first;
    expect(s.characters.firstWhere((x) => x.id == retiredId).role, 'retired');
    // Even with a secret the player already knows, and one not yet found.
    final known = withSecret(s, retiredId, secret: pack.secrets.first.id)
        .copyWith(
          knowledge: {
            ...s.knowledge,
            retiredId: const Knowledge(secretKnown: true),
          },
        );
    final unknown = withSecret(s, retiredId, secret: pack.secrets.first.id);
    for (final x in [known, unknown]) {
      final targets = {
        for (final a in legalActions(x, pack))
          if (a is Dig) a.characterId else if (a is Leak) a.characterId,
      };
      expect(targets, isNot(contains(retiredId)));
      expect(targets, isNotEmpty);
    }
    final retired = known.characters.firstWhere((x) => x.id == retiredId);
    expect(canLeak(known, retired), isFalse);
    expect(
      () => reduce(known, pack, PlayerAction.leak(retiredId)),
      throwsA(isA<IllegalAction>()),
    );
    expect(
      () => reduce(unknown, pack, PlayerAction.dig(retiredId, 0)),
      throwsA(isA<IllegalAction>()),
    );
    // The journalist is not offered their dirt either.
    s = reduce(known, pack, PlayerAction.meet(known.journalistId));
    expect(
      legalMoves(s, pack).whereType<MoveFeedDirt>().map((m) => m.targetId),
      isNot(contains(retiredId)),
    );
  });

  test('dig at 0 money is still legal with spend 0', () {
    final s = tier2(1, money: 0);
    final d = digs(s);
    expect(d, isNotEmpty);
    expect(d.every((a) => (a as Dig).spend == 0), isTrue);
    final n = reduce(s, pack, d.first);
    expect(n.actionsLeft, s.actionsLeft - 1);
    expect(n.resources.money, 0);
  });

  test('dig chance follows spend, tier and ties', () {
    final s = tier2(1);
    final id = s.rivalId;
    // Nobody else is tied to the target yet.
    final clean = s.copyWith(
      characters: [
        for (final ch in s.characters)
          ch.copyWith(trust: 0, factionId: null, partyId: null),
      ],
    );
    double chance(CareerState x, int spend) => digChance(x, pack, id, spend);
    expect(chance(clean, 0), closeTo(t.digBaseChance, 1e-9));
    expect(
      chance(clean, 5),
      closeTo(t.digBaseChance + 5 * t.digPerMoney, 1e-9),
    );
    expect(chance(clean, 10), lessThanOrEqualTo(t.digMaxChance));
    final t3 = clean.copyWith(tier: 3);
    expect(chance(t3, 0), closeTo(t.digBaseChance - t.digTierPenalty, 1e-9));
    // A trusted faction-mate helps; a distrusted one does not.
    final other = clean.characters.firstWhere(
      (x) => x.id != id && x.id != clean.playerId,
    );
    CareerState tied(int trust) => clean.copyWith(
      characters: [
        for (final ch in clean.characters)
          if (ch.id == id)
            ch.copyWith(factionId: 'f')
          else if (ch.id == other.id)
            ch.copyWith(factionId: 'f', trust: trust)
          else
            ch,
      ],
    );
    expect(chance(tied(30), 0), closeTo(t.digBaseChance + t.digTieBonus, 1e-9));
    expect(chance(tied(29), 0), closeTo(t.digBaseChance, 1e-9));
    expect(chance(tied(30).copyWith(tier: 8), 0), 0.0);
  });

  test('a found secret is known only to the player', () {
    final id = tier2(1).rivalId;
    final base = withSecret(tier2(1), id, secret: 'secret_t2');
    final rich = base.copyWith(
      characters: [
        for (final ch in base.characters)
          ch.copyWith(factionId: null, partyId: null),
      ],
    );
    var found = 0;
    for (var seed = 0; seed < 60; seed++) {
      final s = rich.copyWith(rngState: seed * 7919 + 1);
      final n = reduce(s, pack, PlayerAction.dig(id, 10));
      final hit = n.knowledge[id]?.secretKnown ?? false;
      expect(n.log.last.kind, hit ? LogKind.dug : LogKind.digFailed);
      expect(n.log.last.tier, 2);
      expect(n.evidence, s.evidence);
      expect(n.scandals, s.scandals);
      expect(n.resources.money, s.resources.money - 10);
      expect(n.actionsLeft, s.actionsLeft - 1);
      // Nobody else learns it, and nothing is published.
      expect(n.leakedCharacterIds, isEmpty);
      for (final e in n.knowledge.entries) {
        if (e.key != id) {
          expect(e.value.secretKnown, s.knowledge[e.key]?.secretKnown ?? false);
        }
      }
      if (hit) found++;
    }
    expect(found, inInclusiveRange(10, 59));
  });

  test('no secret always fails', () {
    final id = tier2(1).rivalId;
    final s = withSecret(tier2(1), id);
    for (var seed = 0; seed < 40; seed++) {
      final n = reduce(
        s.copyWith(rngState: seed + 1),
        pack,
        PlayerAction.dig(id, 10),
      );
      expect(n.knowledge[id]?.secretKnown ?? false, isFalse);
      expect(n.log.last.kind, LogKind.digFailed);
    }
  });

  test(
    'a known secret is leaked once, as a scandal that is not the player\'s',
    () {
      final s0 = tier2(1);
      final id = s0.characters
          .firstWhere((x) => x.role == 'councillor' && x.id != s0.rivalId)
          .id;
      var s = withSecret(s0, id, secret: 'secret_t2');
      expect(legalActions(s, pack).whereType<Leak>(), isEmpty);
      s = s.copyWith(knowledge: {id: const Knowledge(secretKnown: true)});
      expect(legalActions(s, pack).whereType<Leak>(), [PlayerAction.leak(id)]);
      expect(digs(s).where((a) => (a as Dig).characterId == id), isEmpty);
      final before = s.characters.firstWhere((x) => x.id == id).trust;
      final n = reduce(s, pack, PlayerAction.leak(id));
      expect(n.actionsLeft, s.actionsLeft - 1);
      expect(n.leakedCharacterIds, {id});
      expect(n.scandals.single.subjectId, id);
      expect(n.scandals.single.tier, 2);
      expect(n.playerScandals, isEmpty);
      expect(
        n.characters.firstWhere((x) => x.id == id).trust,
        (before + t.leakTrust).clamp(-100, 100),
      );
      expect(
        n.resources.publicOpinion,
        (s.resources.publicOpinion + t.leakOpinion).clamp(0, 100),
      );
      expect(n.log.last.kind, LogKind.secretLeaked);
      expect(n.log.last.tier, 2);
      expect(n.rivalDestroyed, isFalse);
      expect(n.phase, s.phase);
      expect(legalActions(n, pack).whereType<Leak>(), isEmpty);
      // Not the player's disgrace or election term.
      expect(
        electionResult(n, pack).breakdown['scandals'],
        electionResult(s, pack).breakdown['scandals'],
      );
    },
  );

  group('leaking a secret you promised to bury', () {
    /// A tier-2 career where the player knows [id]'s secret and buried it
    /// in a meeting: [id] owes the player the bury IOU (`iou_b`).
    (CareerState, String) buried({bool called = false}) {
      final s0 = tier2(1);
      final id = s0.characters
          .firstWhere((x) => x.role == 'councillor' && x.id != s0.rivalId)
          .id;
      final s = withSecret(s0, id, secret: 'secret_t2').copyWith(
        knowledge: {id: const Knowledge(secretKnown: true, secretBuried: true)},
        ious: [
          Iou(id: 'iou_x', creditorId: id, debtorId: 'player'),
          Iou(
            id: 'iou_b',
            creditorId: 'player',
            debtorId: id,
            calledIn: called,
          ),
        ],
      );
      return (s, id);
    }

    int trust(CareerState s, String id) =>
        s.characters.firstWhere((x) => x.id == id).trust;

    test('is allowed, but cancels their IOU and costs extra trust', () {
      final (s, id) = buried();
      expect(legalActions(s, pack), contains(PlayerAction.leak(id)));
      final n = reduce(s, pack, PlayerAction.leak(id));
      expect(n.leakedCharacterIds, {id});
      expect(
        trust(n, id),
        (trust(s, id) + t.leakTrust + t.betrayalTrust).clamp(-100, 100),
      );
      // The bury IOU is gone; what the player owes them stands.
      final iou = n.ious.firstWhere((i) => i.id == 'iou_b');
      expect(iou.calledIn, isTrue);
      expect(n.ious.firstWhere((i) => i.id == 'iou_x').calledIn, isFalse);
      final entry = n.log.lastWhere((e) => e.kind == LogKind.secretLeaked);
      expect(entry.data['betrayed'], isTrue);
      expect(entry.data['iouId'], 'iou_b');
      // Nor can it be called in later.
      final later = n.copyWith(
        phase: WeekPhase.meeting,
        meeting: MeetingState(characterId: id, patience: 3),
      );
      expect(legalMoves(later, pack).whereType<MoveCallInFavour>(), isEmpty);
    });

    test('a called-in bury IOU leaves only the trust cost', () {
      final (s, id) = buried(called: true);
      final n = reduce(s, pack, PlayerAction.leak(id));
      expect(
        trust(n, id),
        (trust(s, id) + t.leakTrust + t.betrayalTrust).clamp(-100, 100),
      );
      final entry = n.log.lastWhere((e) => e.kind == LogKind.secretLeaked);
      expect(entry.data['betrayed'], isTrue);
      expect(entry.data.containsKey('iouId'), isFalse);
    });

    test('a secret never buried costs only leakTrust', () {
      final (b, id) = buried();
      final s = b.copyWith(knowledge: {id: const Knowledge(secretKnown: true)});
      final n = reduce(s, pack, PlayerAction.leak(id));
      expect(trust(n, id), trust(s, id) + t.leakTrust);
      expect(n.ious, s.ious);
      final entry = n.log.lastWhere((e) => e.kind == LogKind.secretLeaked);
      expect(entry.data.containsKey('betrayed'), isFalse);
    });
  });

  test('leaking the rival\'s big secret destroys them', () {
    final s0 = tier2(1);
    final rid = s0.rivalId;
    var s = withSecret(
      s0,
      rid,
      secret: 'secret_t3',
    ).copyWith(knowledge: {rid: const Knowledge(secretKnown: true)});
    final n = reduce(s, pack, PlayerAction.leak(rid));
    expect(n.rivalDestroyed, isTrue);
    expect(n.log.where((x) => x.kind == LogKind.rivalDestroyed), hasLength(1));
    // They keep their seat for the tier.
    expect(n.characters.firstWhere((x) => x.id == rid).role, 'councillor');
    // A small secret does not destroy.
    final small = withSecret(
      s0,
      rid,
      secret: 'secret_t2',
    ).copyWith(knowledge: {rid: const Knowledge(secretKnown: true)});
    expect(reduce(small, pack, PlayerAction.leak(rid)).rivalDestroyed, isFalse);
    // At promotion the rival is replaced.
    final next = promoteCareer(n.copyWith(tierScores: const [50, 50]), pack);
    expect(next.rivalId, isNot(rid));
    expect(next.characters.firstWhere((x) => x.id == rid).role, 'retired');
  });

  test('publishSecret twice logs the rival\'s destruction once', () {
    final s0 = tier2(1);
    final rid = s0.rivalId;
    final s = withSecret(s0, rid, secret: 'secret_t3');
    final n = publishSecret(publishSecret(s, pack, rid), pack, rid);
    expect(n.log.where((x) => x.kind == LogKind.rivalDestroyed), hasLength(1));
  });

  test('two characters sharing one secret can both be leaked', () {
    final s0 = tier2(1);
    final ids = [
      for (final x in s0.characters)
        if (x.role == 'councillor') x.id,
    ].take(2).toList();
    var s = s0.copyWith(
      characters: [
        for (final ch in s0.characters)
          ids.contains(ch.id) ? ch.copyWith(secretId: 'secret_t2') : ch,
      ],
      knowledge: {for (final id in ids) id: const Knowledge(secretKnown: true)},
    );
    for (final id in ids) {
      expect(legalActions(s, pack), contains(PlayerAction.leak(id)));
      s = reduce(s, pack, PlayerAction.leak(id));
    }
    expect(s.leakedCharacterIds, ids.toSet());
    expect(s.scandals.map((x) => x.subjectId), ids);
    // Publishing again changes nothing.
    expect(publishSecret(s, pack, ids.first), s);
  });

  test('disgrace total ignores scandals about others', () {
    final s0 = tier2(1);
    final hit = pack.copyWith(
      tunables: t.copyWith(
        journalistBase: 1,
        journalistMax: 1,
        journalistHeatFloor: 0,
      ),
    );
    final s = s0.copyWith(
      resources: s0.resources.copyWith(heat: 50),
      evidence: const [
        Evidence(id: 'e', kind: 'dirtyDonation', severity: 1, week: 1),
      ],
      scandals: [
        Scandal(
          evidenceId: 'x',
          severity: t.disgraceSeverity,
          week: 1,
          tier: 2,
          subjectId: s0.rivalId,
        ),
      ],
    );
    final n = journalistRoll(s, hit);
    expect(n.scandals, hasLength(2));
    expect(n.ending, isNull);
    expect(n.playerScandals, hasLength(1));
  });

  test('dig is deterministic and advances the dice', () {
    final s = tier2(1);
    final id = s.rivalId;
    final a = reduce(s, pack, PlayerAction.dig(id, 5));
    final b = reduce(s, pack, PlayerAction.dig(id, 5));
    expect(a, b);
    expect(a.rngState, isNot(s.rngState));
  });
}
