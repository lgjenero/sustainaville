import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/tunables.dart';
import 'package:sustainaville/sim/content/validate.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/rules/actions.dart';
import 'package:sustainaville/sim/rules/meeting.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import 'fixture.dart';

void main() {
  final pack = loadFixturePack();
  final t = pack.tunables;

  CareerState climb(CareerState s) {
    s = reduce(
      s.copyWith(
        phase: WeekPhase.election,
        week: t.weeksFor(s.tier),
        resources: s.resources.copyWith(publicOpinion: 100),
      ),
      pack,
      const PlayerAction.holdElection(),
    );
    return reduce(s, pack, const PlayerAction.promote());
  }

  /// A tier-3 career at week 1's action phase with one baron of [trust].
  CareerState atTier3({int trust = 0, int opinion = 50, int money = 20}) {
    var s = climb(climb(generateCareer(content: pack, seed: 3)));
    s = reduce(s, pack, const PlayerAction.startWeek());
    return s.copyWith(
      resources: s.resources.copyWith(publicOpinion: opinion, money: money),
      characters: [
        for (final c in s.characters)
          c.role == 'media' ? c.copyWith(trust: trust) : c,
      ],
    );
  }

  ContentPack withTv() => pack.copyWith(
    campaigns: [
      ...pack.campaigns,
      const CampaignDef(
        id: 'tv_spot',
        title: 'TV spot',
        cost: 2,
        tiers: [3],
        opinionDelta: 4,
        tv: true,
      ),
    ],
  );

  bool hasGoPublic(CareerState s, ContentPack c, String id) =>
      legalActions(s, c).any((a) => a is GoPublic && a.campaignId == id);

  test('a friendly baron boosts campaigns', () {
    final friendly = atTier3(trust: t.mediaFriendlyTrust);
    final cool = atTier3(trust: t.mediaFriendlyTrust - 1);
    const id = 'town_hall_t3';
    final base = campaignGain(cool, pack, id);
    expect(base, 3);
    expect(t.mediaCampaignBoost, 1.5);
    expect(campaignGain(friendly, pack, id), 5);
    final n = reduce(friendly, pack, const PlayerAction.goPublic(id));
    expect(
      n.resources.publicOpinion,
      friendly.resources.publicOpinion + campaignGain(friendly, pack, id),
    );
  });

  test('TV needs a friendly baron', () {
    final c = withTv();
    expect(hasGoPublic(atTier3(trust: 0), c, 'tv_spot'), isFalse);
    expect(hasGoPublic(atTier3(trust: -50), c, 'tv_spot'), isFalse);
    final friendly = atTier3(trust: t.mediaFriendlyTrust);
    expect(hasGoPublic(friendly, c, 'tv_spot'), isTrue);
    expect(hasGoPublic(friendly, c, 'town_hall_t3'), isTrue);
    expect(
      () => reduce(atTier3(), c, const PlayerAction.goPublic('tv_spot')),
      throwsA(anything),
    );
  });

  test('a hostile baron drags opinion weekly', () {
    final s = atTier3(trust: -t.mediaFriendlyTrust)
        .copyWith(phase: WeekPhase.actions);
    final n = reduce(
      s.copyWith(phase: WeekPhase.recap),
      pack,
      const PlayerAction.nextWeek(),
    );
    expect(
      n.resources.publicOpinion,
      s.resources.publicOpinion + t.mediaHostileOpinion,
    );
    expect(n.log.last.kind, LogKind.papersDrift);
    expect(n.log.last.data['amount'], t.mediaHostileOpinion);
    // A merely cool baron does not.
    final calm = atTier3(trust: -t.mediaFriendlyTrust + 1);
    final m = reduce(
      calm.copyWith(phase: WeekPhase.recap),
      pack,
      const PlayerAction.nextWeek(),
    );
    expect(m.resources.publicOpinion, calm.resources.publicOpinion);
    expect(m.log.any((e) => e.kind == LogKind.papersDrift), isFalse);
  });

  test('barons only at tier 3', () {
    final s = atTier3();
    final baron = s.characters.firstWhere((c) => c.role == 'media');
    expect(legalActions(s, pack), contains(PlayerAction.meet(baron.id)));
    final low = s.copyWith(tier: 2);
    expect(
      legalActions(low, pack),
      isNot(contains(PlayerAction.meet(baron.id))),
    );
    // Tier 1 and 2 pools hold no baron.
    for (final tier in [1, 2]) {
      var c = generateCareer(content: pack, seed: 3);
      if (tier == 2) c = climb(c);
      expect(c.characters.where((x) => x.role == 'media'), isEmpty);
    }
  });

  test('a baron meeting offers only the baron move set', () {
    var s = atTier3();
    final baron = s.characters.firstWhere((c) => c.role == 'media');
    s = reduce(s, pack, PlayerAction.meet(baron.id));
    final moves = [for (final a in legalActions(s, pack)) (a as MakeMove).move];
    for (final m in moves) {
      expect(
        m is MoveAppeal ||
            m is MoveRapport ||
            m is MoveProbe ||
            m is MoveOfferRider ||
            m is MoveCallInFavour ||
            m is MovePromiseFavour ||
            m is MoveOfferMoney ||
            m is MoveThreaten ||
            m is MoveOfferToBury ||
            m is MoveLeave ||
            m is MoveOutOfLine,
        isTrue,
        reason: '$m',
      );
    }
    expect(moves, contains(const Move.rapport()));
    expect(moves, contains(const Move.promiseFavour()));
    expect(moves, contains(const Move.leave()));
  });

  test('a baron has no vote: no lean delta, allies only if they vote', () {
    var s = atTier3();
    final baron = s.characters.firstWhere((c) => c.role == 'media');
    s = reduce(s, pack, PlayerAction.meet(baron.id));
    final r = applyMove(s, pack, const Move.promiseFavour());
    final deltas = r.exchanges.first.deltas;
    expect(deltas['iou'], 1);
    expect(deltas.containsKey('lean'), isFalse);
    expect(deltas.containsKey('allies'), isFalse);
    // A baron tied to a faction moves its voting members, and says so.
    final councillor = s.characters.firstWhere((c) => c.role == 'councillor');
    final tied = s.copyWith(
      characters: [
        for (final c in s.characters)
          c.copyWith(
            factionId: c.id == baron.id || c.id == councillor.id
                ? 'builders'
                : null,
          ),
      ],
    );
    final share = (t.favourPromisedLean * t.allyShare).round();
    final rt = applyMove(tied, pack, const Move.promiseFavour());
    expect(rt.exchanges.first.deltas.containsKey('lean'), isFalse);
    expect(rt.exchanges.first.deltas['allies'], share);
    expect(rt.state.currentBill!.leanShift[councillor.id], share);
    // Allies who do not vote (another baron, a donor) do not count.
    final noVoters = s.copyWith(
      characters: [
        for (final c in s.characters)
          c.copyWith(
            factionId: c.id == baron.id || c.role == 'donor'
                ? 'builders'
                : null,
          ),
      ],
    );
    final rn = applyMove(noVoters, pack, const Move.promiseFavour());
    expect(rn.exchanges.first.deltas.containsKey('allies'), isFalse);
  });

  test('meeting a baron price earns trust, once', () {
    var s = atTier3();
    final baron = s.characters.firstWhere((c) => c.role == 'media');
    s = s.copyWith(
      characters: [
        for (final c in s.characters)
          c.id == baron.id
              ? c.copyWith(
                  incorruptible: false,
                  price: const PriceDef(kind: 'money', amount: 1),
                )
              : c,
      ],
    );
    s = reduce(s, pack, PlayerAction.meet(baron.id));
    s = reduce(s, pack, const PlayerAction.move(Move.offerMoney('small')));
    final after = s.characters.firstWhere((c) => c.id == baron.id);
    expect(s.currentBill!.priceMetFor, contains(baron.id));
    expect(after.trust - baron.trust, greaterThanOrEqualTo(t.mediaPriceTrust));
    final again = reduce(
      s,
      pack,
      const PlayerAction.move(Move.offerMoney('small')),
    );
    final twice = again.characters.firstWhere((c) => c.id == baron.id);
    expect(twice.trust - after.trust, lessThan(t.mediaPriceTrust));
  });

  test('no drift, and no log, when opinion is already 0', () {
    final s = atTier3(trust: -t.mediaFriendlyTrust, opinion: 0);
    final n = reduce(
      s.copyWith(phase: WeekPhase.recap),
      pack,
      const PlayerAction.nextWeek(),
    );
    expect(n.resources.publicOpinion, 0);
    expect(n.log.any((e) => e.kind == LogKind.papersDrift), isFalse);
  });

  test('a media archetype cannot ask for clause prices', () {
    for (final kind in ['cutClauseTag', 'addClauseTag']) {
      final bad = pack.copyWith(
        archetypes: [
          for (final a in pack.archetypes)
            a.role == 'media'
                ? a.copyWith(
                    prices: [PriceDef(kind: kind, tag: 'jobs')],
                  )
                : a,
        ],
      );
      expect(
        validateContent(bad).join('\n'),
        contains('is media and cannot have a $kind price'),
      );
    }
    expect(validateContent(pack), isEmpty);
  });
}
