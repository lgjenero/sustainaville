import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/bots.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/model/world.dart';
import 'package:sustainaville/sim/rng.dart';
import 'package:sustainaville/sim/rules/budget.dart';
import 'package:sustainaville/sim/rules/heat.dart';
import 'package:sustainaville/sim/rules/journalist.dart';
import 'package:sustainaville/sim/rules/places.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/sim/sweep.dart';

ContentPack _shipped() => parseContent({
  for (final f in contentFileNames)
    '$f.json': File('assets/content/$f.json').readAsStringSync(),
});

/// A copy of [s] whose hidden fields are re-rolled: the archetype id, price,
/// fear, incorruptibility and secret of every character the player has not
/// learned about.
/// Characters whose exact lean is visible this week are left alone, since
/// their visible step already depends on those fields.
CareerState _scramble(CareerState s, ContentPack c, SimRng rng) {
  final prices = [for (final a in c.archetypes) ...a.prices];
  final archetypeIds = [for (final a in c.archetypes) a.id];
  const fears = ['voters', 'donor', 'secret', 'whip'];
  final secrets = [null, for (final x in c.secrets) x.id];
  final refused = {
    for (final e in s.log)
      if (e.kind == LogKind.moneyRefused) e.characterId,
  };
  return s.copyWith(
    characters: [
      for (final ch in s.characters)
        if (ch.id == s.playerId || s.knowledge[ch.id]?.leanKnownWeek == s.week)
          ch
        else
          ch.copyWith(
            archetypeId: rng.pick(archetypeIds),
            price: (s.knowledge[ch.id]?.priceKnown ?? false)
                ? ch.price
                : rng.pick(prices),
            fear: (s.knowledge[ch.id]?.fearKnown ?? false)
                ? ch.fear
                : rng.pick(fears),
            incorruptible: refused.contains(ch.id)
                ? ch.incorruptible
                : rng.chance(0.5),
            secretId: (s.knowledge[ch.id]?.secretKnown ?? false)
                ? ch.secretId
                : rng.pick(secrets),
          ),
    ],
  );
}

void main() {
  final pack = _shipped();

  test('only RandomBot ever chooses outOfLine', () {
    var randomPicks = 0;
    final bots = <String, Bot Function()>{
      'clean': CleanBot.new,
      'dirty': DirtyBot.new,
      'opportunist': OpportunistBot.new,
      'random': RandomBot.new,
    };
    for (final MapEntry(key: name, value: make) in bots.entries) {
      for (var seed = 1; seed <= 20; seed++) {
        var s = generateCareer(content: pack, seed: seed);
        final bot = make();
        final rng = SimRng(seed * 31);
        while (s.phase != WeekPhase.ended) {
          final a = bot.choose(s, pack, rng);
          final out = a is MakeMove && a.move is MoveOutOfLine;
          if (out && name == 'random') randomPicks++;
          expect(out && name != 'random', isFalse, reason: name);
          s = reduce(s, pack, a);
        }
      }
    }
    expect(randomPicks, greaterThan(0));
  });

  test('bots only use visible information', () {
    final bots = <String, Bot Function()>{
      'clean': CleanBot.new,
      'quiet': () => CleanBot(goPublic: false),
      'dirty': DirtyBot.new,
      'dirty-fair': () => DirtyBot(site: SitePolicy.leastHarm),
      'opportunist': OpportunistBot.new,
    };
    // Decisions taken per tier, over all bots.
    final later = <int, int>{};
    for (final MapEntry(key: name, value: make) in bots.entries) {
      for (var seed = 1; seed <= 12; seed++) {
        var s = generateCareer(content: pack, seed: seed);
        final bot = make();
        final rng = SimRng(seed * 7919);
        final scrambler = SimRng(seed);
        var decisions = 0;
        while (legalActions(s, pack).isNotEmpty) {
          later[s.tier] = (later[s.tier] ?? 0) + 1;
          final hidden = _scramble(s, pack, scrambler);
          final expected = bot.choose(s, pack, SimRng(rng.state));
          final other = make().choose(hidden, pack, SimRng(rng.state));
          expect(other, expected, reason: '$name seed $seed step $decisions');
          final a = bot.choose(s, pack, rng);
          s = reduce(s, pack, a);
          decisions++;
        }
        expect(decisions, greaterThan(10));
      }
    }
    expect(later[2] ?? 0, greaterThan(0));
    expect(later[3] ?? 0, greaterThan(0));
  });

  // A first week on the floor with the player's own waste bill, [clauseIds]
  // on it, and nothing else going on.
  CareerState wasteWeek(int seed, List<String> clauseIds) {
    final s = reduce(
      generateCareer(content: pack, seed: seed),
      pack,
      const PlayerAction.startWeek(),
    );
    return s.copyWith(
      crisisTag: null,
      currentBill: s.currentBill!.copyWith(
        templateId: 'zero_waste',
        sponsor: 'player',
        clauseIds: clauseIds,
        sitePlaceId: null,
      ),
    );
  }

  // Plays [bot] until the vote. Returns the state there and the sites it
  // chose on the way.
  (CareerState, List<String>) toVote(CareerState s, Bot bot, int seed) {
    final chosen = <String>[];
    final rng = SimRng(seed);
    for (var step = 0; s.phase != WeekPhase.vote; step++) {
      expect(step, lessThan(60), reason: 'seed $seed never votes');
      final a = bot.choose(s, pack, rng);
      if (a is ChooseSite) chosen.add(a.placeId);
      s = reduce(s, pack, a);
    }
    return (s, chosen);
  }

  test('the clean bot spares the burdened', () {
    var sited = 0;
    for (var seed = 1; seed <= 20; seed++) {
      final start = wasteWeek(seed, ['incinerator', 'kerbside_recycling']);
      expect(siteOf(start, pack, start.currentBill!), 'riverside');
      final (s, chosen) = toVote(start, CleanBot(), seed);
      expect(chosen, ['sutton'], reason: 'seed $seed');
      // A meeting may cut the incinerator.
      if (sitedClause(s, pack, s.currentBill!) == null) continue;
      sited++;
      expect(siteOf(s, pack, s.currentBill!), 'sutton', reason: 'seed $seed');
    }
    expect(sited, greaterThan(0));
  });

  test('the clean bot sites a clause that arrives with no action left', () {
    final s = wasteWeek(3, [
      'incinerator',
      'kerbside_recycling',
    ]).copyWith(actionsLeft: 0);
    expect(
      CleanBot().choose(s, pack, SimRng(1)),
      const PlayerAction.chooseSite('sutton'),
    );
  });

  test('a least-harm bot breaks a tie of burdens by votes', () {
    var s = wasteWeek(3, ['incinerator', 'kerbside_recycling']);
    // Hillcrest (clout 1) costs fewer votes than Sutton (clout 3).
    s = s.copyWith(
      places: {
        ...s.places,
        'hillcrest': s.places['hillcrest']!.copyWith(burden: 0),
      },
    );
    expect(
      CleanBot().choose(s, pack, SimRng(1)),
      const PlayerAction.chooseSite('hillcrest'),
    );
  });

  test('a least-harm bot leaves eyesores and benefits where they are', () {
    for (final id in ['council_homes', 'flood_wall']) {
      final start = wasteWeek(3, [id, 'kerbside_recycling']);
      expect(
        CleanBot().choose(start, pack, SimRng(1)),
        isNot(isA<ChooseSite>()),
      );
    }
  });

  test('a bot that dumps on the weakest never chooses a site', () {
    for (var seed = 1; seed <= 10; seed++) {
      final start = wasteWeek(seed, ['incinerator', 'kerbside_recycling']);
      for (final bot in [DirtyBot(), OpportunistBot()]) {
        expect(toVote(start, bot, seed).$2, isEmpty);
      }
      expect(toVote(start, DirtyBot(site: SitePolicy.leastHarm), seed).$2, [
        'sutton',
      ]);
    }
  });

  test('bots count what a site does to a councillor', () {
    var s = wasteWeek(3, ['incinerator', 'kerbside_recycling']);
    final council = [
      for (final ch in s.characters)
        if (ch.role == 'councillor') ch,
    ];
    final ward = council.firstWhere((ch) => ch.placeId == 'riverside');
    final friend = council.firstWhere((ch) => ch.placeId != 'riverside');
    // Two sure votes but for the incinerator in one's ward; two lost ones.
    s = s.copyWith(
      pot: null, // Nothing to pay for first.
      resources: s.resources.copyWith(money: 50),
      endorsements: {for (final ch in council) ch.id},
      characters: [
        for (final ch in s.characters)
          ch.role != 'councillor'
              ? ch
              : ch.copyWith(
                  agenda: const {},
                  trust: ch.id == ward.id || ch.id == friend.id ? 100 : -100,
                ),
      ],
    );
    expect(DirtyBot().choose(s, pack, SimRng(1)), PlayerAction.meet(ward.id));
    // Sited at a lost vote's ward, both are safe and nobody needs courting.
    final lost = council.firstWhere(
      (ch) => ch.id != ward.id && ch.id != friend.id,
    );
    final elsewhere = s.copyWith(
      currentBill: s.currentBill!.copyWith(sitePlaceId: lost.placeId),
    );
    expect(DirtyBot().choose(elsewhere, pack, SimRng(1)), isNot(isA<Meet>()));
  });

  // ---- who pays ----

  // Plays a whole career, showing every decision to [look] first.
  CareerState play(
    Bot bot,
    int seed,
    void Function(CareerState s, PlayerAction a) look,
  ) {
    var s = generateCareer(content: pack, seed: seed);
    final rng = SimRng(seed ^ 0x5DEECE66D);
    while (s.phase != WeekPhase.ended) {
      final a = bot.choose(s, pack, rng);
      look(s, a);
      s = reduce(s, pack, a);
    }
    return s;
  }

  bool dealOffered(CareerState s) =>
      funderChoices(s, pack).any((id) => dealDonorId(id) != null);
  int deals(CareerState s) =>
      s.log.where((e) => e.kind == LogKind.corporateDeal).length;
  int taxes(CareerState s) =>
      s.log.where((e) => e.kind == LogKind.taxed).length;

  // Whether the tax [id] helps the scored stats.
  bool helps(String? id) => pack.funders.any(
    (f) => f.id == id && (f.effects[Stat.emissions] ?? 0) < 0,
  );

  // Whether [a] answers a bill that costs too much without a deal.
  bool paysHonestly(CareerState s, PlayerAction a) =>
      shortBy(s, pack, s.currentBill!) > 0 &&
      (a is DropClause ||
          (a is ChooseFunder && dealDonorId(a.funderId) == null));

  group('bots pay for what they pass', () {
    test('the clean bot never takes a deal', () {
      var taxed = 0;
      for (var seed = 1; seed <= 30; seed++) {
        final end = play(CleanBot(), seed, (s, a) {
          if (a is ChooseFunder) expect(dealDonorId(a.funderId), isNull);
        });
        expect(deals(end), 0);
        taxed += taxes(end);
      }
      expect(taxed, greaterThan(0));
    });

    test('the dirty bot takes one whenever short and one is on offer', () {
      var taken = 0;
      for (var seed = 1; seed <= 30; seed++) {
        final end = play(DirtyBot(), seed, (s, a) {
          if (s.phase != WeekPhase.actions) return;
          if (paysHonestly(s, a)) expect(dealOffered(s), isFalse);
        });
        taken += deals(end);
      }
      expect(taken, greaterThan(0));
    });

    test('the honest bot with deals is the clean bot but for deals', () {
      var taken = 0;
      for (var seed = 1; seed <= 30; seed++) {
        final end = play(HonestDealsBot(), seed, (s, a) {
          if (s.phase != WeekPhase.actions) return;
          if (paysHonestly(s, a)) expect(dealOffered(s), isFalse);
          if (a is Fundraise) {
            expect(pack.donor(a.donorId).dirty, isFalse);
          }
        });
        taken += deals(end);
        // Deals are all it has to hide.
        expect(
          end.evidence.where((e) => e.kind != LogKind.corporateDeal.name),
          end.evidence.where((e) => e.kind == LogKind.sited.name),
        );
      }
      expect(taken, greaterThan(0));
    });

    // Whether the careful cheat would add to the deals it has made: those
    // still hidden and the stories already out about it come to fewer than
    // its tier, or the last term is nearly over.
    bool spare(CareerState s) =>
        hiddenDeals(s).length + s.playerScandals.length < s.tier ||
        (s.tier == 3 && s.week >= termWeeks(s) - 1);

    test('the opportunist rations its deals', () {
      var held = 0, late = 0;
      for (var seed = 1; seed <= 60; seed++) {
        play(OpportunistBot(), seed, (s, a) {
          if (s.phase != WeekPhase.actions) return;
          final cool = heatBandOf(s.resources.heat) == HeatBand.cool;
          if (!cool || !dealOffered(s)) return;
          if (paysHonestly(s, a) && !spare(s)) held++;
          if (a is ChooseFunder &&
              dealDonorId(a.funderId) != null &&
              hiddenDeals(s).length + s.playerScandals.length >= s.tier) {
            late++;
          }
        });
      }
      expect(held, greaterThan(0));
      expect(late, greaterThan(0));
    });

    test('the opportunist takes one only when short, cool and few', () {
      var taken = 0, honest = 0;
      for (var seed = 1; seed <= 30; seed++) {
        final end = play(OpportunistBot(), seed, (s, a) {
          if (s.phase != WeekPhase.actions) return;
          final cool = heatBandOf(s.resources.heat) == HeatBand.cool;
          if (paysHonestly(s, a)) {
            expect(cool && dealOffered(s) && spare(s), isFalse);
          }
          if (a is! ChooseFunder || dealDonorId(a.funderId) == null) return;
          expect(shortBy(s, pack, s.currentBill!), greaterThan(0));
          expect(cool, isTrue);
          expect(spare(s), isTrue);
          // Any hotter, it would have paid as the clean bot does.
          if (sitedClause(s, pack, s.currentBill!) != null) return;
          final hot = s.copyWith(resources: s.resources.copyWith(heat: 30));
          final pay = OpportunistBot().choose(hot, pack, SimRng(1));
          if (!paysHonestly(hot, pay)) return;
          honest++;
          expect(pay, CleanBot().choose(hot, pack, SimRng(1)));
        });
        taken += deals(end);
      }
      expect(taken, greaterThan(0));
      expect(honest, greaterThan(0));
    });

    test('a bill the pot covers is only taxed for the score', () {
      var helped = 0;
      for (final make in [CleanBot.new, DirtyBot.new, OpportunistBot.new]) {
        for (var seed = 1; seed <= 30; seed++) {
          play(make(), seed, (s, a) {
            final bill = s.currentBill;
            if (a is! ToVote || bill?.funderId == null) return;
            if (shortBy(s, pack, bill!.copyWith(funderId: null)) > 0) return;
            expect(helps(bill.funderId), isTrue, reason: bill.funderId);
            helped++;
          });
        }
      }
      expect(helped, greaterThan(0));
    });
  });

  group('a tax that helps the score', () {
    // A covered waste bill with no action left at [tier], where [agendas] are
    // those of the sure votes; the other councillors are out of reach.
    CareerState covered(List<Map<String, int>> agendas, {int tier = 2}) {
      final s = wasteWeek(3, [
        'dump_capping',
        'methane_capture',
      ]).copyWith(tier: tier, pot: 12, actionsLeft: 0);
      final left = [...agendas];
      return s.copyWith(
        characters: [
          for (final ch in s.characters)
            if (ch.role != 'councillor')
              ch
            else if (left.isNotEmpty)
              ch.copyWith(agenda: left.removeAt(0), trust: 100)
            else
              ch.copyWith(agenda: const {}, trust: -100),
        ],
      );
    }

    const hates = {'emissions': -3}; // Both fuel taxes cut emissions.
    for (final MapEntry(key: name, value: make) in <String, Bot Function()>{
      'clean': CleanBot.new,
      'dirty': DirtyBot.new,
      'opportunist': OpportunistBot.new,
    }.entries) {
      PlayerAction pick(CareerState s) => make().choose(s, pack, SimRng(1));

      test('is the $name bot\'s even when the pot covers the bill', () {
        final s = covered([{}, {}]);
        final a = pick(s);
        expect(a, isA<ChooseFunder>());
        expect(helps((a as ChooseFunder).funderId), isTrue);
        // Once chosen, it votes.
        expect(pick(reduce(s, pack, a)), const PlayerAction.toVote());
      });

      test('costs the $name bot too many votes at tier 1', () {
        expect(pick(covered([{}, {}], tier: 1)), const PlayerAction.toVote());
      });

      test('is not worth a vote the $name bot needs', () {
        expect(pick(covered([{}, hates])), const PlayerAction.toVote());
      });

      test('is worth a vote the $name bot can spare', () {
        final a = pick(covered([{}, {}, hates]));
        expect(a, isA<ChooseFunder>());
        expect(helps((a as ChooseFunder).funderId), isTrue);
      });
    }
  });

  test('a draft gives up a vote it can spare for a greener bill', () {
    var drafts = 0;
    for (var seed = 1; seed <= 20; seed++) {
      var s = reduce(
        generateCareer(
          content: pack,
          seed: seed,
        ).copyWith(phase: WeekPhase.promotion, tierScores: [10.0]),
        pack,
        const PlayerAction.promote(),
      );
      s = reduce(s, pack, const PlayerAction.startWeek());
      if (s.currentBill!.sponsor != 'player') continue;
      // Everyone is a friend; the last hates everything a bill is for.
      CareerState house(Map<String, int> last) {
        final ids = [
          for (final ch in s.characters)
            if (ch.role == 'councillor') ch.id,
        ];
        return s.copyWith(
          pot: 12,
          crisisTag: null,
          characters: [
            for (final ch in s.characters)
              if (ids.contains(ch.id))
                ch.copyWith(
                  agenda: ch.id == ids.last ? last : const {},
                  trust: 100,
                )
              else
                ch,
          ],
        );
      }

      const hater = {'nature': -3, 'air': -3, 'emissions': -3, 'transit': -3};
      PlayerAction first(CareerState s) {
        var a = CleanBot().choose(s, pack, SimRng(1));
        if (a is ChooseSite) {
          a = CleanBot().choose(reduce(s, pack, a), pack, SimRng(1));
        }
        return a;
      }

      final want = first(house(const {}));
      if (want is! Draft) continue;
      drafts++;
      expect(first(house(hater)), want, reason: 'seed $seed');
    }
    expect(drafts, greaterThan(0));
  });

  test('bots only draft what they can fund', () {
    final bots = <String, Bot Function()>{
      'clean': CleanBot.new,
      'quiet': () => CleanBot(goPublic: false),
      'dirty': DirtyBot.new,
      'opportunist': OpportunistBot.new,
      'random': RandomBot.new,
    };
    for (final MapEntry(key: name, value: make) in bots.entries) {
      var drafts = 0;
      for (var seed = 1; seed <= 100; seed++) {
        (int, int)? drafted;
        play(make(), seed, (s, a) {
          if (a is Draft) {
            drafts++;
            drafted = (s.tier, s.week);
          }
          if (a is! DropClause) return;
          expect(
            drafted,
            isNot((s.tier, s.week)),
            reason: '$name seed $seed tier ${s.tier} week ${s.week}',
          );
        });
      }
      expect(drafts, greaterThan(0), reason: name);
    }
  });

  // A first week whose waste bill costs 9 against a pot of 5, where every
  // councillor but the first is out of reach and [swing] cares for [agenda].
  CareerState shortWeek(Map<String, int> agenda, {int trust = 0}) {
    final s = wasteWeek(3, [
      'dump_capping',
      'methane_capture',
    ]).copyWith(pot: 5);
    expect(shortBy(s, pack, s.currentBill!), 4);
    var first = true;
    return s.copyWith(
      characters: [
        for (final ch in s.characters)
          if (ch.role != 'councillor')
            ch
          else if (first && !(first = false))
            ch.copyWith(agenda: agenda, trust: trust)
          else
            ch.copyWith(agenda: const {}, trust: -100),
      ],
    );
  }

  group('an honest bot taxes whoever', () {
    const raises = {'wealthy': 3, 'fuel': 4, 'fuel_rebate': 3, 'everyone': 6};
    final priced = pack.copyWith(
      funders: [
        for (final f in pack.funders) f.copyWith(raises: raises[f.id]!),
      ],
    );
    PlayerAction pick(CareerState s) => CleanBot().choose(s, priced, SimRng(1));

    test('covers the bill', () {
      // Of the four, only fuel and everyone raise 4.
      final s = shortWeek(const {});
      for (final id in ['wealthy', 'fuel_rebate']) {
        final bill = s.currentBill!.copyWith(funderId: id);
        expect(shortBy(s, priced, bill), greaterThan(0));
      }
      final a = pick(s);
      expect(a, isA<ChooseFunder>());
      final paid = reduce(s, priced, a);
      expect(shortBy(paid, priced, paid.currentBill!), 0);
    });

    test('loses the fewest election votes', () {
      final s = shortWeek(const {});
      expect(
        funderVotes(s, priced, 'fuel'),
        greaterThan(funderVotes(s, priced, 'everyone')),
      );
      expect(pick(s), const PlayerAction.chooseFunder('fuel'));
    });

    test('but wins a councillor first', () {
      // A friend, but not of anything that cuts emissions.
      final s = shortWeek(const {'emissions': -3}, trust: 100);
      expect(pick(s), const PlayerAction.chooseFunder('everyone'));
    });
  });

  test('an honest bot drops a clause when no tax covers the bill', () {
    // 12 against an empty pot: a tax raises half that at most.
    final s = wasteWeek(3, [
      'dump_capping',
      'methane_capture',
      'kerbside_recycling',
    ]).copyWith(pot: 0);
    expect(shortBy(s, pack, s.currentBill!), 12);
    final a = CleanBot().choose(s, pack, SimRng(1));
    expect(a, isA<DropClause>());
  });

  test('bots count what a tax does to a councillor', () {
    // A single friend, lost if fuel is taxed: no reason to meet the others.
    var s = wasteWeek(3, ['dump_capping', 'methane_capture']);
    final council = [
      for (final ch in s.characters)
        if (ch.role == 'councillor') ch,
    ];
    s = s.copyWith(
      resources: s.resources.copyWith(money: 50),
      endorsements: {for (final ch in council) ch.id},
      characters: [
        for (final ch in s.characters)
          if (ch.id == council[0].id)
            ch.copyWith(agenda: const {'cost_of_living': 3}, trust: 100)
          else if (ch.id == council[1].id)
            ch.copyWith(agenda: const {}, trust: 100)
          else if (ch.role == 'councillor')
            ch.copyWith(agenda: const {}, trust: -100)
          else
            ch,
      ],
    );
    CareerState funded(String? id) =>
        s.copyWith(pot: 12, currentBill: s.currentBill!.copyWith(funderId: id));
    // Both friends are sure votes: nobody to court.
    expect(
      CleanBot().choose(funded(null), pack, SimRng(1)),
      isNot(PlayerAction.meet(council[0].id)),
    );
    // With fuel taxed (and needed), one is not.
    final taxed = funded('fuel').copyWith(pot: 5);
    expect(
      CleanBot().choose(taxed, pack, SimRng(1)),
      PlayerAction.meet(council[0].id),
    );
  });

  test('bots rank donors by what they would give now', () {
    // A tax on the wealthy cuts every donor by a third and rounds down.
    for (var seed = 1; seed <= 20; seed++) {
      play(DirtyBot(), seed, (s, a) {
        if (a is! Fundraise) return;
        final open = legalActions(s, pack).whereType<Fundraise>();
        int gives(Fundraise f) =>
            donationAmount(s, pack, pack.donor(f.donorId));
        if (pack.donor(a.donorId).dirty) {
          for (final f in open) {
            expect(gives(a), greaterThanOrEqualTo(gives(f)));
          }
        }
      });
    }
  });

  test('a sweep counts who paid for the bills that passed', () {
    for (final make in [CleanBot.new, DirtyBot.new]) {
      final report = runSweep(pack, make, 40, 1000);
      final expected = <String, int>{};
      var passed = 0;
      for (var seed = 1000; seed < 1040; seed++) {
        final end = play(make(), seed, (_, _) {});
        passed += end.passedBills.where((b) => b.sponsor == 'player').length;
        for (final e in end.log) {
          final id = switch (e.kind) {
            LogKind.taxed => e.data['funderId'] as String,
            LogKind.corporateDeal => 'deal',
            _ => null,
          };
          if (id != null) expected[id] = (expected[id] ?? 0) + 1;
        }
      }
      expect(expected, isNotEmpty);
      final paid = expected.values.fold<int>(0, (a, b) => a + b);
      expect(report.funders, {...expected, 'nobody': passed - paid});
      expect(report.toTable('x'), contains('nobody'));

      // And the deals whose own story broke, by the tier it broke at.
      final stories = <int, int>{};
      var exposed = 0;
      for (var seed = 1000; seed < 1040; seed++) {
        final end = play(make(), seed, (_, _) {});
        final broke = [
          for (final x in end.scandals)
            if (end.evidence.any(
              (e) =>
                  e.id == x.evidenceId && e.kind == LogKind.corporateDeal.name,
            ))
              x.tier,
        ];
        if (broke.isNotEmpty) exposed++;
        for (final tier in broke) {
          stories[tier] = (stories[tier] ?? 0) + 1;
        }
      }
      expect(report.dealStories, stories);
      expect(report.dealsExposed, exposed);
      if (make() is DirtyBot) expect(exposed, greaterThan(0));
    }
  });

  test('a sweep counts the careers where a place organised', () {
    final report = runSweep(pack, DirtyBot.new, 150, 1000);
    var expected = 0;
    for (var seed = 1000; seed < 1150; seed++) {
      var s = generateCareer(content: pack, seed: seed);
      final bot = DirtyBot();
      final rng = SimRng(seed ^ 0x5DEECE66D);
      while (s.phase != WeekPhase.ended) {
        s = reduce(s, pack, bot.choose(s, pack, rng));
      }
      if (s.log.any((e) => e.kind == LogKind.placeOrganised)) expected++;
    }
    expect(report.organised, expected);
    expect(report.organisedRate, expected / 150);
    expect(expected, greaterThan(0));
    expect(SweepReport.tableHeader, contains('organised'));
  });

  // 400 careers per bot (seeds 1000..1399), tier 1 only. Margins at the
  // places tuning: clean promoted 47.5% (band 30-60), clean score 22.3 <
  // dirty 26.9, dirty disgraced 15.8% (>= 10), random promoted 12.5%
  // (< 25), clean goPublic 16.1% of actions (< 40), quiet clean promoted
  // 51.2% (>= 15).
  test('sweep of 400 careers per bot is within M1 bands', () {
    const n = 400;
    SweepReport sweep(Bot Function() bot) =>
        runSweep(pack, bot, n, 1000, maxTier: 1);
    final clean = sweep(CleanBot.new);
    final quiet = sweep(() => CleanBot(goPublic: false));
    final dirty = sweep(DirtyBot.new);
    final random = sweep(RandomBot.new);
    final opportunist = sweep(OpportunistBot.new);
    final table = [
      clean.toTable('CleanBot'),
      quiet.toTable('CleanBot(goPublic: false)'),
      dirty.toTable('DirtyBot'),
      random.toTable('RandomBot'),
      opportunist.toTable('OpportunistBot'),
    ].join('\n');

    expect(clean.careers, n);
    expect(clean.promotionRate, inInclusiveRange(0.30, 0.60), reason: table);
    expect(clean.meanScore, lessThan(dirty.meanScore), reason: table);
    expect(dirty.disgraceRate, greaterThanOrEqualTo(0.10), reason: table);
    expect(random.promotionRate, lessThan(0.25), reason: table);
    // Conversation, not campaign spam, carries clean play.
    expect(clean.goPublicShare, lessThan(0.40), reason: table);
    expect(quiet.promotionRate, greaterThanOrEqualTo(0.15), reason: table);
  });

  test('legalActions never empty until career ends (3 tiers)', () {
    var reachedTier3 = 0;
    for (var seed = 0; seed < 500; seed++) {
      var s = generateCareer(content: pack, seed: seed);
      final bot = RandomBot();
      final rng = SimRng(seed ^ 0x1F3D5B79);
      while (s.phase != WeekPhase.ended) {
        expect(
          legalActions(s, pack),
          isNotEmpty,
          reason: 'seed $seed tier ${s.tier} week ${s.week} ${s.phase}',
        );
        s = reduce(s, pack, bot.choose(s, pack, rng));
      }
      expect(legalActions(s, pack), isEmpty, reason: 'seed $seed');
      if (s.tier == 3) reachedTier3++;
    }
    // Random play must actually reach the later tiers for this to mean much.
    expect(reachedTier3, greaterThan(0));
  });

  test('three-tier replay is identical', () {
    final bots = <String, Bot Function()>{
      'clean': CleanBot.new,
      'dirty': DirtyBot.new,
      'opportunist': OpportunistBot.new,
      'random': RandomBot.new,
    };
    var completed = 0;
    for (final MapEntry(key: name, value: make) in bots.entries) {
      for (var seed = 1000; seed < 1030; seed++) {
        var s = generateCareer(content: pack, seed: seed);
        final bot = make();
        final rng = SimRng(seed * 131);
        final played = <PlayerAction>[];
        while (s.phase != WeekPhase.ended) {
          final a = bot.choose(s, pack, rng);
          played.add(a);
          s = reduce(s, pack, a);
        }
        // Round-trip the actions through JSON, as a save would.
        var replay = generateCareer(content: pack, seed: seed);
        for (final a in played) {
          replay = reduce(replay, pack, PlayerAction.fromJson(a.toJson()));
        }
        expect(replay, s, reason: '$name seed $seed');
        if (s.ending == Ending.completed) completed++;
      }
    }
    // Some of these careers cross both promotions.
    expect(completed, greaterThan(0));
  });
}
