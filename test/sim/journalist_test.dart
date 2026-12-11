import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/tunables.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rng.dart';
import 'package:sustainaville/sim/rules/actions.dart';
import 'package:sustainaville/sim/rules/budget.dart';
import 'package:sustainaville/sim/rules/election.dart';
import 'package:sustainaville/sim/rules/journalist.dart';
import 'package:sustainaville/sim/rules/seats.dart';
import 'package:sustainaville/ui/career/greybox.dart' show scandalText;

import 'fixture.dart';
import 'lean_helpers.dart';

void main() {
  final base = loadFixturePack();
  // Forces a hit whenever heat is at or above the floor.
  final sure = base.copyWith(
    tunables: base.tunables.copyWith(
      journalistBase: 1,
      journalistMax: 1,
      journalistHeatFloor: 20,
    ),
  );
  // No heat floor, so stacked rolls keep landing as heat drains.
  final always = sure.copyWith(
    tunables: sure.tunables.copyWith(journalistHeatFloor: 0),
  );
  Evidence ev(String id, int sev) =>
      Evidence(id: id, kind: 'dirtyDonation', severity: sev, week: 1);
  CareerState state({int heat = 50, List<Evidence>? evidence}) {
    final s = neutralState(sure);
    return s.copyWith(
      resources: s.resources.copyWith(heat: heat, publicOpinion: 50),
      evidence: evidence ?? [ev('a', 1), ev('b', 3), ev('c', 2)],
    );
  }

  test('no publication below the heat floor', () {
    final s = state(heat: 20); // decays to 15 < 20
    final n = journalistRoll(s, sure);
    expect(n.scandals, isEmpty);
    expect(n.resources.heat, 15);
    expect(n.evidence.every((e) => !e.published), isTrue);
  });

  test('publishes the most severe evidence first', () {
    final n = journalistRoll(state(), sure);
    expect(n.scandals.single.evidenceId, 'b');
    expect(n.evidence.firstWhere((e) => e.id == 'b').published, isTrue);
    expect(
      n.resources.publicOpinion,
      50 - 3 * sure.tunables.scandalOpinionPerSeverity,
    );
    expect(n.resources.heat, 50 - 5 - sure.tunables.scandalHeatRelief);
    expect(n.log.last.kind, LogKind.scandalPublished);
    final n2 = journalistRoll(n, sure);
    expect(n2.scandals.last.evidenceId, 'c');
  });

  group('a term costs what its worst story costs', () {
    // Nobody is disgraced, so every story can be told.
    final pack = always.copyWith(
      tunables: always.tunables.copyWith(
        disgraceSeverity: 99,
        scandalOpinionPerSeverity: 4,
      ),
    );
    final price = pack.tunables.scandalElectionPenalty;
    double lost(CareerState s) =>
        electionResult(s, pack).breakdown['scandals']!;

    // Publishes one story of each severity in turn.
    CareerState tell(CareerState s, List<int> severities) {
      for (final sev in severities) {
        final id = 'sev$sev-${s.evidence.length}';
        s = journalistRoll(
          s.copyWith(evidence: [...s.evidence, ev(id, sev)]),
          pack,
        );
        expect(s.scandals.last.evidenceId, id);
      }
      return s;
    }

    final start = state(heat: 100, evidence: const []);

    test('in whatever order they break', () {
      for (final order in [
        [1, 3],
        [3, 1],
        [1, 2, 3],
        [2, 3, 1],
        [3, 3],
        [3],
      ]) {
        final n = tell(start, order);
        expect(n.resources.publicOpinion, 50 - 3 * 4, reason: '$order');
        expect(lost(n), -price, reason: '$order');
        // Disgrace still counts them all.
        expect(
          n.playerScandals.fold<int>(0, (a, x) => a + x.severity),
          order.fold<int>(0, (a, x) => a + x),
        );
      }
    });

    test('and each story logs what it cost', () {
      final n = tell(start, [1, 3, 2]);
      expect(
        [
          for (final e in n.log)
            if (e.kind == LogKind.scandalPublished) e.data['opinionLost'],
        ],
        [4, 8, 0],
      );
    });

    test('afresh each term, and not for other people\'s stories', () {
      final one = tell(start, [3]);
      final two = tell(one.copyWith(tier: 2), [1]);
      expect(two.resources.publicOpinion, 50 - 4 * 4);
      expect(lost(two), -price);
      final theirs = start.copyWith(
        scandals: const [
          Scandal(
            evidenceId: 'x',
            severity: 3,
            week: 1,
            tier: 1,
            subjectId: 'c1',
          ),
        ],
      );
      expect(lost(theirs), 0);
      expect(tell(theirs, [1]).resources.publicOpinion, 50 - 4);
    });

    test('and nothing without one', () => expect(lost(start), 0));
  });

  test('incorruptible characters lose trust', () {
    var s = state();
    final id = s.characters.first.id;
    s = s.copyWith(
      characters: [
        for (final c in s.characters)
          c.copyWith(incorruptible: c.id == id, trust: 0),
      ],
    );
    final n = journalistRoll(s, sure);
    expect(
      n.characters.firstWhere((c) => c.id == id).trust,
      sure.tunables.scandalIncorruptibleTrust,
    );
    expect(
      n.characters.where((c) => c.id != id).every((c) => c.trust == 0),
      isTrue,
    );
  });

  test('disgrace at threshold ends the career', () {
    final s = state(evidence: [ev('a', 3), ev('b', 3), ev('c', 2)]);
    final n = journalistRoll(
      journalistRoll(journalistRoll(s, always), always),
      always,
    );
    expect(n.ending, Ending.disgraced);
    expect(n.phase, WeekPhase.ended);
    expect(n.log.last.kind, LogKind.disgraced);
    final early = journalistRoll(journalistRoll(s, always), always);
    expect(early.ending, isNull);
  });

  test('the disgrace threshold rises by disgraceSeverityPerTier a tier', () {
    final t = always.tunables;
    final pack = always.copyWith(
      tunables: t.copyWith(disgraceSeverity: 4, disgraceSeverityPerTier: 2),
    );
    expect(pack.tunables.disgraceAt(1), 4);
    expect(pack.tunables.disgraceAt(2), 6);
    expect(pack.tunables.disgraceAt(3), 8);
    // Two sev-2 stories (4 in all): the end at tier 1, survivable at tier 2.
    for (final (tier, ended) in [(1, true), (2, false)]) {
      final s = state(evidence: [ev('a', 2), ev('b', 2)]).copyWith(tier: tier);
      final n = journalistRoll(journalistRoll(s, pack), pack);
      expect(n.playerScandals, hasLength(2), reason: 'tier $tier');
      expect(n.ending == Ending.disgraced, ended, reason: 'tier $tier');
    }
  });

  test('resources stay in range under stacked scandals', () {
    var s = state(
      heat: 100,
      evidence: [for (var i = 0; i < 5; i++) ev('e$i', 3)],
    );
    for (var i = 0; i < 5; i++) {
      s = journalistRoll(s, always);
      expect(s.resources.publicOpinion, inInclusiveRange(0, 100));
      expect(s.resources.heat, inInclusiveRange(0, 100));
    }
    expect(s.scandals, hasLength(5));
  });

  group('full journalist', () {
    // p = journalistBase exactly (no heat term), so trust and tier terms show.
    final flat = base.copyWith(
      tunables: base.tunables.copyWith(
        journalistBase: 0.3,
        journalistPerHeat: 0,
        journalistMax: 1,
        journalistHeatFloor: 0,
        journalistTierBase: const [0.0, 0.0, 0.0],
      ),
    );

    int hits(CareerState s, ContentPack pack, {int n = 300}) {
      var count = 0;
      for (var i = 0; i < n; i++) {
        final r = journalistRoll(s.copyWith(rngState: i * 7919 + 1), pack);
        if (r.scandals.isNotEmpty) count++;
      }
      return count;
    }

    CareerState withTrust(CareerState s, int trust) =>
        editChar(s, s.journalistId, (c) => c.copyWith(trust: trust));

    test('tier-1 chance is exactly the M1 formula', () {
      // M1: p = clamp(journalistBase + heat x journalistPerHeat, 0, max),
      // heat after the week's decay, nothing below the heat floor; no tier
      // base, no trust term, no leaked bonus or floor bypass.
      final t = base.tunables;
      expect(t.journalistTierBase[0], 0.0);
      expect(t.journalistBase + 60 * t.journalistPerHeat, lessThan(1));
      for (final heat in [10, 30, 45, 70, 100]) {
        final after = (heat - t.heatDecayPerWeek).clamp(0, 100);
        final p = after < t.journalistHeatFloor
            ? 0.0
            : (t.journalistBase + after * t.journalistPerHeat).clamp(
                0.0,
                t.journalistMax,
              );
        for (final trust in [-100, 0, 100]) {
          for (final leaked in [false, true]) {
            final s = withTrust(
              state(
                heat: heat,
                evidence: [
                  ev('a', 1).copyWith(leaked: leaked),
                  ev('b', 3),
                ],
              ),
              trust,
            );
            expect(s.tier, 1);
            for (var seed = 0; seed < 200; seed++) {
              final x = s.copyWith(rngState: seed * 7919 + 1);
              final expected = p > 0 && SimRng(x.rngState).nextDouble() < p;
              final n = journalistRoll(x, base);
              final why = 'heat $heat trust $trust leaked $leaked seed $seed';
              expect(n.scandals.isNotEmpty, expected, reason: why);
              if (expected) {
                // The most severe story, leaked or not.
                expect(n.scandals.single.evidenceId, 'b', reason: why);
              }
            }
          }
        }
      }
    });

    test('tier 1 ignores the journalist trust term', () {
      final s = state(evidence: [ev('a', 2)]);
      expect(s.tier, 1);
      for (final trust in [100, -100]) {
        expect(hits(withTrust(s, trust), flat), hits(withTrust(s, 0), flat));
      }
      expect(hits(withTrust(s, 100), flat), greaterThan(0));
    });

    test('trust with the journalist lowers the chance', () {
      final s = state(evidence: [ev('a', 2)]).copyWith(tier: 2);
      final none = hits(withTrust(s, 0), flat);
      final trusting = hits(withTrust(s, 100), flat);
      final hostile = hits(withTrust(s, -100), flat);
      expect(trusting, 0); // 0.3 - 0.4 clamps to 0
      expect(none, greaterThan(0));
      expect(hostile, greaterThan(none));
    });

    test('leaked evidence ignores the heat floor and adds a bonus', () {
      final floor = sure.copyWith(
        tunables: sure.tunables.copyWith(journalistHeatFloor: 20),
      );
      final quiet = state(heat: 10).copyWith(tier: 2);
      final plain = journalistRoll(
        quiet.copyWith(evidence: [ev('a', 2)]),
        floor,
      );
      expect(plain.scandals, isEmpty);
      final leaked = journalistRoll(
        quiet.copyWith(
          evidence: [ev('a', 3), ev('b', 1).copyWith(leaked: true)],
        ),
        floor,
      );
      expect(leaked.scandals.single.evidenceId, 'b');
      // The bonus lifts a 0.3 chance.
      final bonus = flat.copyWith(
        tunables: flat.tunables.copyWith(leakedChanceBonus: 0.4),
      );
      final s = state(evidence: [ev('a', 2).copyWith(leaked: true)])
          .copyWith(tier: 2);
      expect(hits(s, bonus), greaterThan(hits(s, flat)));
    });

    test('the heat floor does not shield a corporate deal', () {
      final deal = ev('d', 2).copyWith(kind: LogKind.corporateDeal.name);
      for (final tier in [1, 2, 3]) {
        final cold = state(
          heat: 0,
          evidence: [ev('a', 3), deal],
        ).copyWith(tier: tier);
        final n = journalistRoll(cold, sure);
        expect(n.scandals.single.evidenceId, 'd', reason: 'tier $tier');
        // Buried, or already out, it is as quiet as any other.
        for (final quiet in [
          deal.copyWith(buried: true),
          deal.copyWith(published: true),
        ]) {
          final m = journalistRoll(
            cold.copyWith(evidence: [ev('a', 3), quiet]),
            sure,
          );
          expect(m.scandals, isEmpty, reason: 'tier $tier');
          expect(m.rngState, cold.rngState);
        }
        // Over the floor it waits its turn behind worse.
        final hot = journalistRoll(
          cold.copyWith(resources: cold.resources.copyWith(heat: 50)),
          sure,
        );
        expect(hot.scandals.single.evidenceId, 'a', reason: 'tier $tier');
      }
    });

    group('a corporate deal', () {
      final deal = ev('d', 2).copyWith(kind: LogKind.corporateDeal.name);
      // No chance at all but the deal's own.
      ContentPack at(double chance) => flat.copyWith(
        tunables: flat.tunables.copyWith(
          journalistBase: 0,
          dealPublishChance: chance,
        ),
      );

      test('gets out at its own least chance, whoever the player is', () {
        for (final tier in [1, 2, 3]) {
          for (final bg in base.backgrounds) {
            final s = withTrust(
              state(heat: 0, evidence: [deal]),
              100,
            ).copyWith(tier: tier, backgroundId: bg.id);
            final why = 'tier $tier ${bg.id}';
            expect(hits(s, at(0)), 0, reason: why);
            expect(hits(s, at(1)), 300, reason: why);
            expect(hits(s, at(0.2)), inInclusiveRange(35, 90), reason: why);
          }
        }
      });

      test('and never at less than any other story', () {
        final s = state(heat: 0, evidence: [deal]);
        final usual = flat.copyWith(
          tunables: flat.tunables.copyWith(dealPublishChance: 0.1),
        );
        expect(hits(s, usual), hits(s, flat));
      });

      test('cannot be kept in by a story that will never run', () {
        final graver = ev('a', 3);
        // Trusted, the journalist sits on the leak; over the floor, on the
        // graver story.
        for (final other in [graver.copyWith(leaked: true), graver]) {
          final s = withTrust(
            state(heat: 0, evidence: [other, deal]),
            100,
          ).copyWith(tier: 2);
          expect(journalistRoll(s, at(0)).scandals, isEmpty);
          final n = journalistRoll(s, at(1));
          expect(n.scandals.single.evidenceId, 'd');
          // The gravest deal goes first, and one already dealt with, never.
          final worse = deal.copyWith(id: 'e', severity: 3);
          expect(
            journalistRoll(
              s.copyWith(evidence: [other, deal, worse]),
              at(1),
            ).scandals.first.evidenceId,
            'e',
          );
          expect(
            journalistRoll(
              s.copyWith(
                evidence: [
                  other,
                  deal.copyWith(published: true),
                  worse.copyWith(buried: true),
                ],
              ),
              at(1),
            ).scandals,
            isEmpty,
          );
        }
      });

      test('waits behind a story at least as likely', () {
        final s = state(
          heat: 0,
          evidence: [ev('a', 3).copyWith(leaked: true), deal],
        ).copyWith(tier: 2);
        // The usual chance is 0.3, and one roll is drawn either way.
        final usual = flat.copyWith(
          tunables: flat.tunables.copyWith(dealPublishChance: 0.1),
        );
        expect(hits(s, usual), hits(s, flat));
        final n = journalistRoll(s, usual);
        final m = journalistRoll(s.copyWith(evidence: [s.evidence[0]]), usual);
        expect(n.rngState, m.rngState);
      });

      // Nobody is disgraced, so the whole story can be seen.
      final lenient = at(1).copyWith(
        tunables: at(1).tunables
            .copyWith(disgraceSeverity: 99, scandalOpinionPerSeverity: 4),
      );
      final second = deal.copyWith(id: 'e', severity: 3, tier: 2);

      test('brings every other hidden one out with it', () {
        for (final tier in [1, 2, 3]) {
          final s = state(
            heat: 0,
            evidence: [
              ev('a', 3),
              deal,
              second,
              deal.copyWith(id: 'buried', buried: true),
              deal.copyWith(id: 'out', published: true),
            ],
          ).copyWith(tier: tier);
          final n = journalistRoll(s, lenient);
          expect([for (final x in n.scandals) x.evidenceId], ['e', 'd']);
          expect([for (final x in n.scandals) x.severity], [3, 2]);
          expect(
            [
              for (final e in n.evidence)
                if (e.published) e.id,
            ],
            ['d', 'e', 'out'],
          );
          expect(hiddenDeals(s).map((e) => e.id), ['d', 'e']);
          expect(hiddenDeals(n), isEmpty);
          // One roll, and one story's price: the gravest's.
          expect(
            n.rngState,
            journalistRoll(s.copyWith(evidence: [deal]), lenient).rngState,
          );
          expect(n.resources.publicOpinion, 50 - 3 * 4);
          final told = n.log
              .where((e) => e.kind == LogKind.scandalPublished)
              .toList();
          expect([for (final e in told) e.data['evidenceId']], ['e', 'd']);
          expect([for (final e in told) e.data['opinionLost']], [12, 0]);
        }
      });

      test('a leaked deal leads, and the gravest still sets the price', () {
        final s = state(
          heat: 0,
          evidence: [deal.copyWith(leaked: true), second],
        ).copyWith(tier: 2);
        final n = journalistRoll(s, lenient);
        expect([for (final x in n.scandals) x.evidenceId], ['d', 'e']);
        expect(n.resources.publicOpinion, 50 - 3 * 4);
      });

      test('every one that comes out counts towards disgrace', () {
        final strict = lenient.copyWith(
          tunables: lenient.tunables.copyWith(disgraceSeverity: 4),
        );
        CareerState told(List<Evidence> evidence) =>
            journalistRoll(state(heat: 0, evidence: evidence), strict);
        expect(told([deal]).ending, isNull);
        final two = told([deal, deal.copyWith(id: 'e')]);
        expect(two.ending, Ending.disgraced);
        expect(two.log.where((e) => e.kind == LogKind.disgraced), hasLength(1));
      });

      test('knows beforehand whether that would end the career', () {
        final pack = sure.copyWith(
          tunables: sure.tunables.copyWith(
            journalistHeatFloor: 0,
            disgraceSeverity: 3,
            disgraceSeverityPerTier: 2,
            dealSeverity: 2,
          ),
        );
        Evidence hidden(int i, int severity) =>
            deal.copyWith(id: 'h$i', severity: severity);
        Scandal out(int severity, {String? about}) => Scandal(
          evidenceId: 'out',
          severity: severity,
          week: 1,
          subjectId: about,
        );
        // Deals from old saves have severity 1.
        for (final (tier, stories, deals, ends) in [
          (1, 0, [2], false),
          (1, 0, [2, 1], true),
          (1, 1, [2], true),
          (2, 0, [2, 2], false),
          (2, 0, [2, 1, 1], false),
          (2, 0, [2, 2, 1], true),
          (2, 2, [2], false),
          (2, 3, [2], true),
          (3, 0, [2, 2, 2], false),
          (3, 1, [2, 2, 2], true),
        ]) {
          final why = 'tier $tier, $stories out, $deals hidden';
          final s =
              state(
                heat: 0,
                evidence: [
                  for (final (i, x) in deals.indexed) hidden(i, x),
                  hidden(8, 9).copyWith(buried: true),
                  hidden(9, 9).copyWith(published: true),
                ],
              ).copyWith(
                tier: tier,
                scandals: [
                  if (stories > 0) out(stories),
                  out(9, about: 'someone'),
                ],
              );
          expect(dealsWouldDisgrace(s, pack), ends, reason: why);
          // As the Courier finds.
          expect(
            journalistRoll(
              s,
              pack.copyWith(
                tunables: pack.tunables.copyWith(dealPublishChance: 1),
              ),
            ).ending,
            ends ? Ending.disgraced : null,
            reason: why,
          );
          // And with one of them, of severity 2, still to be made.
          expect(
            dealsWouldDisgrace(
              s.copyWith(evidence: s.evidence.skip(1).toList()),
              pack,
              another: true,
            ),
            ends,
            reason: why,
          );
        }
      });

      test('another kind of story leaves the deals hidden', () {
        final s = state(
          evidence: [ev('a', 3).copyWith(leaked: true), deal, second],
        ).copyWith(tier: 2);
        final n = journalistRoll(
          s,
          sure.copyWith(tunables: sure.tunables.copyWith(disgraceSeverity: 99)),
        );
        expect(n.scandals.single.evidenceId, 'a');
        expect(hiddenDeals(n), hasLength(2));
      });

      test('leaves other evidence, and careers without one, alone', () {
        for (final tier in [1, 2, 3]) {
          final s = state(heat: 0, evidence: [ev('a', 3)]).copyWith(tier: tier);
          expect(hits(s, at(1)), 0, reason: 'tier $tier');
          final floored = at(1).copyWith(
            tunables: at(1).tunables.copyWith(journalistHeatFloor: 20),
          );
          final n = journalistRoll(s, floored);
          expect(n.scandals, isEmpty);
          expect(n.rngState, s.rngState);
        }
      });
    });

    test('old-tier evidence can surface at tier 3', () {
      final s = state(evidence: [ev('old', 2).copyWith(tier: 1)])
          .copyWith(tier: 3);
      final n = journalistRoll(s, sure);
      expect(n.scandals.single.evidenceId, 'old');
      expect(n.scandals.single.tier, 3);
    });

    group('rival digging', () {
      final dig = base.copyWith(
        tunables: base.tunables.copyWith(rivalDigChance: 1),
      );
      CareerState at(int tier, {bool destroyed = false}) =>
          state(evidence: [ev('a', 1), ev('b', 2).copyWith(buried: true)])
              .copyWith(tier: tier, rivalDestroyed: destroyed);

      test('the rival digs only from tier 2 and not once destroyed', () {
        expect(rivalDigRoll(at(1), dig).evidence.any((e) => e.leaked), isFalse);
        expect(
          rivalDigRoll(
            at(2, destroyed: true),
            dig,
          ).evidence.any((e) => e.leaked),
          isFalse,
        );
        final n = rivalDigRoll(at(2), dig);
        expect(n.evidence.where((e) => e.leaked).map((e) => e.id), ['a']);
        expect(n.log.last.kind, LogKind.rivalDug);
        expect(n.log.last.characterId, n.rivalId);
        expect(n.resources.publicOpinion, at(2).resources.publicOpinion);
        // Nothing left to find the second time.
        expect(rivalDigRoll(n, dig).log.length, n.log.length);
      });

      test('the dig runs from the week end', () {
        var s = at(2).copyWith(phase: WeekPhase.recap);
        s = reduce(s, dig, const PlayerAction.nextWeek());
        expect(s.evidence.firstWhere((e) => e.id == 'a').leaked, isTrue);
      });
    });
  });

  group('scandal headline', () {
    /// A career where the player paid [amount]k to a councillor, and the
    /// journalist has just published it.
    (CareerState, LogEntry, SimCharacter) published(ContentPack pack) {
      final s0 = neutralState(pack);
      final ch = s0.characters.firstWhere((x) => x.role == 'councillor');
      final s = s0.copyWith(
        resources: s0.resources.copyWith(heat: 50),
        log: [
          LogEntry(
            kind: LogKind.moneyOffered,
            week: 1,
            characterId: ch.id,
            data: const {'amount': 15},
          ),
        ],
        evidence: [
          Evidence(
            id: 'ev0',
            kind: LogKind.moneyOffered.name,
            characterId: ch.id,
            severity: 3,
            week: 1,
          ),
        ],
      );
      final n = journalistRoll(s, pack);
      final e = n.log.lastWhere((x) => x.kind == LogKind.scandalPublished);
      return (n, e, ch);
    }

    ContentPack withHeadlines(List<String> lines) => sure.copyWith(
      lines: sure.lines.copyWith(
        lines: {...sure.lines.lines, 'scandal_headline': lines},
      ),
    );

    test('fills {name} with the player and {amount} with the deal', () {
      final pack = withHeadlines([
        "TOWN HALL CASH ROW: {name} 'CANNOT RECALL' {amount} PAYMENT",
      ]);
      final (s, e, _) = published(pack);
      final player = s.characters.firstWhere((x) => x.id == s.playerId);
      expect(
        scandalHeadline(s, pack, e),
        "TOWN HALL CASH ROW: ${player.name.toUpperCase()} "
        "'CANNOT RECALL' \$15k PAYMENT",
      );
    });

    test('fills {title} with the seat title of the tier', () {
      final pack = withHeadlines(['{title} {name} IN ROW']);
      final (s, e, _) = published(pack);
      expect(scandalHeadline(s, pack, e), startsWith('${seatTitle(s.tier)} '));
    });

    test('every shipped headline renders with no empty slot', () {
      final shipped = parseContent({
        for (final f in contentFileNames)
          '$f.json': File('assets/content/$f.json').readAsStringSync(),
      }).lines.lines['scandal_headline']!;
      expect(shipped, isNotEmpty);
      for (final line in shipped) {
        final pack = withHeadlines([line]);
        final (s, e, _) = published(pack);
        final player = s.characters.firstWhere((x) => x.id == s.playerId);
        final h = scandalHeadline(s, pack, e);
        expect(h, contains(player.name.toUpperCase()), reason: line);
        expect(h, isNot(contains('{')), reason: line);
        expect(h, isNot(contains('  ')), reason: line);
      }
    });

    test('a deal breaks as its own story', () {
      final shipped = parseContent({
        for (final f in contentFileNames)
          '$f.json': File('assets/content/$f.json').readAsStringSync(),
      }).lines.lines['scandal_headline_deal']!;
      expect(shipped, hasLength(3));
      final s0 = neutralState(sure);
      final donor = s0.characters.firstWhere(
        (x) => x.donorId == 'developer_dirty',
      );
      final bill = s0.currentBill!.copyWith(funderId: 'deal:developer_dirty');
      final story = journalistRoll(
        payForBill(
          s0.copyWith(
            pot: 0,
            currentBill: bill,
            passedBills: [bill],
            resources: s0.resources.copyWith(heat: 50),
          ),
          sure,
          bill,
        ),
        sure,
      );
      final e = story.log.last;
      expect(e.kind, LogKind.scandalPublished);
      expect(e.characterId, donor.id);
      final ev = scandalEvidence(story, e)!;
      expect(ev.kind, LogKind.corporateDeal.name);
      expect(scandalDealAmount(story, sure, ev), isNull);
      final retired = editChar(
        story,
        donor.id,
        (x) => x.copyWith(role: 'retired'),
      ).copyWith(tier: 2);
      final player = s0.characters.firstWhere((x) => x.id == s0.playerId);
      for (final s in [story, retired]) {
        for (final line in shipped) {
          final pack = sure.copyWith(
            lines: sure.lines.copyWith(
              lines: {
                ...sure.lines.lines,
                'scandal_headline_deal': [line],
              },
            ),
          );
          final h = scandalHeadline(s, pack, e);
          expect(h, contains(player.name.toUpperCase()), reason: line);
          expect(h, contains(donor.name.toUpperCase()), reason: line);
          expect(h, isNot(matches(RegExp(r'[{}$\d]|  '))), reason: line);
        }
        // Several can run in one week: each names its bill, passed or not.
        for (final x in [
          s,
          s.copyWith(passedBills: const [], failedBills: [bill]),
        ]) {
          expect(
            scandalText(e, x, sure),
            'The Courier ran a story on ${bill.title}, which you let '
            '${donor.name} pay for.',
          );
        }
        // The bill, or the deal, is nowhere to be found.
        for (final x in [
          s.copyWith(passedBills: const []),
          s.copyWith(
            log: [
              for (final l in s.log)
                if (l.kind != LogKind.corporateDeal) l,
            ],
          ),
        ]) {
          expect(
            scandalText(e, x, sure),
            'The Courier ran a story on the bill you let ${donor.name} pay '
            'for.',
          );
        }
      }
      // It never says how much.
      for (final line in shipped) {
        expect(line, isNot(contains('{amount}')));
      }
    });

    test('a story about a donation says what was given', () {
      final taxed = sure.copyWith(
        funders: const [
          FunderDef(
            id: 'wealthy',
            title: 'Tax the wealthy',
            raises: 4,
            cutsDonors: true,
          ),
        ],
      );
      final s0 = neutralState(taxed);
      final bill = s0.currentBill!.copyWith(funderId: 'wealthy');
      final given = fundraise(
        payForBill(s0.copyWith(pot: 4), taxed, bill),
        taxed,
        'developer_dirty',
      );
      expect(given.resources.money, s0.resources.money + 10);
      expect(scandalDealAmount(given, taxed, given.evidence.single), 10);
      // Still so after a promotion, when donors give in full again.
      expect(
        scandalDealAmount(
          given.copyWith(tier: 2),
          taxed,
          given.evidence.single,
        ),
        10,
      );
    });

    test('the published evidence resolves to its deal', () {
      final (s, e, ch) = published(sure);
      final ev = scandalEvidence(s, e)!;
      expect(ev.kind, LogKind.moneyOffered.name);
      expect(ev.characterId, ch.id);
      expect(scandalDealAmount(s, sure, ev), 15);
    });
  });
}
