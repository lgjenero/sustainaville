import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/ai/gemma_llm.dart';
import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/ai/llm_provider.dart';
import 'package:sustainaville/dialogue/debate_menu.dart';
import 'package:sustainaville/game/ai_status.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/tunables.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/rules/dig.dart';
import 'package:sustainaville/sim/rules/draft.dart';
import 'package:sustainaville/sim/rules/ending.dart';
import 'package:sustainaville/sim/rules/move_labels.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/ui/career/career_screen.dart';
import 'package:sustainaville/ui/career/debate_view.dart';
import 'package:sustainaville/ui/career/draft_sheet.dart';
import 'package:sustainaville/ui/career/go_public_sheet.dart';
import 'package:sustainaville/ui/career/greybox.dart';
import 'package:sustainaville/ui/career/hub_view.dart';
import 'package:sustainaville/ui/career/intro_card.dart';
import 'package:sustainaville/ui/career/recap_view.dart';
import 'package:sustainaville/ui/gallery/endings_gallery_screen.dart';

import '../game/tiers.dart';
import '../helpers/career_helpers.dart';
import '../helpers/scripted_career.dart';

/// A fresh fixture career of [seed] promoted to [tier]'s first briefing.
CareerState _atTier(int tier, {int seed = 3}) {
  var s = generateCareer(content: pack, seed: seed);
  for (var t = 1; t < tier; t++) {
    s = climb(s, pack);
  }
  return s;
}

/// [s] in its hub, the week started.
CareerState _inHub(CareerState s) =>
    reduce(s, pack, const PlayerAction.startWeek());

Future<MemorySaveStore> _saved(CareerState s, {Profile? profile}) async {
  final store = MemorySaveStore();
  final repo = SaveRepository(store);
  await repo.saveCareer(s);
  if (profile != null) await repo.saveProfile(profile);
  return store;
}

Future<CareerState> _load(MemorySaveStore store) async =>
    (await SaveRepository(store).loadCareer())!;

/// Every piece of text on screen.
Iterable<String> _texts(WidgetTester tester) => tester
    .widgetList<Text>(find.byType(Text))
    .map((t) => t.data ?? t.textSpan?.toPlainText() ?? '');

/// Answers every classifier request with [choice].
class _FakeGemma extends GemmaLlm {
  _FakeGemma(this.choice);
  final int choice;

  @override
  Future<String> generate(LlmRequest request) async =>
      jsonEncode({'choice': choice, 'alt': 0});
}

void main() {
  for (final tier in [1, 2, 3]) {
    testWidgets('hub shows the seat name per tier (${seatName(tier)})', (
      tester,
    ) async {
      final s = _inHub(_atTier(tier));
      await tester.pumpWidget(harness(await _saved(s), const CareerScreen()));
      await settle(tester);

      expect(find.text(seatName(tier)), findsOneWidget);
      expect(find.text(mapLabel(tier)), findsOneWidget);
      final weeks = [5, 6, 7][tier - 1];
      expect(find.text('${seatName(tier)}, week 1 of $weeks'), findsOneWidget);
      final tierWord = RegExp(r'\btier\b', caseSensitive: false);
      expect(_texts(tester).where(tierWord.hasMatch), isEmpty);

      final legal = legalActions(s, pack);
      expect(find.text('Dig'), tier >= 2 ? findsOneWidget : findsNothing);
      expect(
        find.text('Draft'),
        legal.whereType<Draft>().isNotEmpty ? findsOneWidget : findsNothing,
      );
      if (tier >= 2) {
        expect(find.byKey(ValueKey('meet-${s.journalistId}')), findsOneWidget);
      }
      if (tier == 3) {
        final baron = s.characters.firstWhere((x) => x.role == 'media');
        expect(find.byKey(ValueKey('meet-${baron.id}')), findsOneWidget);
        // The vote count names each member's party.
        for (final ch in council(s).skip(1)) {
          final mark = tester.widget<Text>(
            find.byKey(ValueKey('party-${ch.id}')),
          );
          expect(mark.data, startsWith(partyTitle(pack, ch.partyId)!));
        }
      }
    });
  }

  test('dig chance words follow the presentation thresholds', () {
    expect(digChanceWords(0), 'long shot');
    expect(digChanceWords(digDecentFrom - 0.01), 'long shot');
    expect(digChanceWords(digDecentFrom), 'decent');
    expect(digChanceWords(digGoodFrom - 0.01), 'decent');
    expect(digChanceWords(digGoodFrom), 'good');
  });

  testWidgets('dig shows chance in words', (tester) async {
    final s = _inHub(_atTier(2));
    final target = s.rivalId;
    final store = await _saved(s);
    await tester.pumpWidget(harness(store, const CareerScreen()));
    await settle(tester);

    await tapVisible(tester, find.text('Dig'));
    await tapVisible(tester, find.byKey(ValueKey('dig-$target')));
    String chance(int spend) =>
        'Chance: ${digChanceWords(digChance(s, pack, target, spend))}';
    final spends = [
      for (final a in legalActions(s, pack).whereType<Dig>())
        if (a.characterId == target) a.spend,
    ];
    expect(spends, containsAll([0, 5]));
    final spend = spends.last;
    expect(find.text(chance(0)), findsOneWidget);
    await tapVisible(tester, find.text(spendLabel(spend)));
    expect(find.text(chance(spend)), findsOneWidget);
    // Never a number.
    final shown = _texts(tester).firstWhere((t) => t.startsWith('Chance:'));
    expect(shown, isNot(matches(RegExp(r'\d'))));

    await tapVisible(tester, find.text('Start digging'));
    final expected = reduce(s, pack, PlayerAction.dig(target, spend));
    expect((await _load(store)).log.last, expected.log.last);
    final result = digResultText(expected, pack, expected.log.last);
    expect(find.text(result), findsOneWidget);
    expect(
      result,
      expected.log.last.kind == LogKind.dug
          ? contains(pack.secret(character(s, target).secretId!).text)
          : contains('Nothing turned up'),
    );
  });

  testWidgets('draft commits a valid clause set', (tester) async {
    var s = _inHub(_atTier(2));
    while (s.currentBill!.sponsor != 'player') {
      for (final a in const [
        PlayerAction.toVote(),
        PlayerAction.castVote(true),
        PlayerAction.nextWeek(),
        PlayerAction.startWeek(),
      ]) {
        s = reduce(s, pack, a);
      }
    }
    final bill = s.currentBill!;
    final template = pack.bill(bill.templateId);
    final pool = draftable(s, pack);
    // One clause more if there is room, else one fewer.
    final add = pool.where((id) => !bill.clauseIds.contains(id)).firstOrNull;
    final toggled = add != null && bill.clauseIds.length < template.maxClauses
        ? add
        : bill.clauseIds.first;
    final ids = [
      for (final id in pool)
        if ((bill.clauseIds.contains(id)) != (id == toggled)) id,
    ];
    expect(validDraft(s, pack, ids), isTrue);

    final store = await _saved(s);
    await tester.pumpWidget(harness(store, const CareerScreen()));
    await settle(tester);
    await tapVisible(tester, find.text('Draft'));
    expect(find.text('Votes as they would stand'), findsOneWidget);
    // The preview board is the bill as it would stand.
    Bill preview() => tester
        .widget<VoteBoard>(
          find.descendant(
            of: find.byType(DraftSheet),
            matching: find.byType(VoteBoard),
          ),
        )
        .state
        .currentBill!;
    expect(preview().clauseIds, bill.clauseIds);
    await tapVisible(tester, find.byKey(ValueKey('draft-$toggled')));
    expect(preview().clauseIds, ids);
    expect(preview(), reduce(s, pack, PlayerAction.draft(ids)).currentBill);
    expect(
      find.text(
        effectsText(sumEffects(pack, [...ids, ...bill.riderClauseIds])),
      ),
      findsWidgets,
    );

    await tapVisible(tester, find.text('Commit the draft'));
    final saved = await _load(store);
    expect(saved.currentBill!.clauseIds, ids);
    expect(saved, reduce(s, pack, PlayerAction.draft(ids)));
  });

  testWidgets('promotion to the region announces the lawyer unlock', (
    tester,
  ) async {
    final s = reduce(
      atElection(generateCareer(content: pack, seed: 3), pack),
      pack,
      const PlayerAction.holdElection(),
    );
    expect(s.phase, WeekPhase.promotion);
    await tester.pumpWidget(
      harness(await _saved(s, profile: const Profile()), const CareerScreen()),
    );
    await settle(tester);
    expect(find.text('Unlocked: Lawyer'), findsOneWidget);
    expect(
      find.text('Pick it when you start your next career.'),
      findsOneWidget,
    );
    expect(find.textContaining('Unlocked:'), findsOneWidget);
  });

  testWidgets('promotion to the region again announces nothing', (
    tester,
  ) async {
    final s = reduce(
      atElection(generateCareer(content: pack, seed: 3), pack),
      pack,
      const PlayerAction.holdElection(),
    );
    await tester.pumpWidget(
      harness(
        await _saved(s, profile: const Profile(bestTier: 2)),
        const CareerScreen(),
      ),
    );
    await settle(tester);
    expect(find.text('Re-elected'), findsOneWidget);
    expect(find.textContaining('Unlocked:'), findsNothing);
    expect(find.text('Pick it when you start your next career.'), findsNothing);
  });

  testWidgets('promotion view lists returning faces', (tester) async {
    final s = reduce(
      atElection(generateCareer(content: pack, seed: 3), pack),
      pack,
      const PlayerAction.holdElection(),
    );
    expect(s.phase, WeekPhase.promotion);
    final next = reduce(s, pack, const PlayerAction.promote());
    final returning = [
      for (final ch in next.characters)
        if (ch.role == 'donor' &&
            s.characters.any((x) => x.id == ch.id && x.role == 'councillor'))
          ch,
    ];
    expect(returning, isNotEmpty);

    final store = await _saved(s);
    await tester.pumpWidget(harness(store, const CareerScreen()));
    await settle(tester);

    expect(find.text('Your term on the ${seatName(1)}'), findsOneWidget);
    expect(
      find.text(
        'World fixed: ${s.tierScores.last.round()}% of the way to the '
        'targets',
      ),
      findsOneWidget,
    );
    expect(
      find.text(
        'Your rival, ${character(s, s.rivalId).name}, climbs with you.',
      ),
      findsOneWidget,
    );
    expect(find.text('Your new seat: ${seatName(2)}'), findsOneWidget);
    expect(find.text(mapLabel(2)), findsOneWidget);
    String face(String id) =>
        tester.widget<Text>(find.byKey(ValueKey('face-$id'))).data!;
    for (final ch in returning) {
      expect(face(ch.id), endsWith('You know them'));
    }
    expect(face(next.rivalId), endsWith('You know them'));
    final fresh = council(next)
        .firstWhere((x) => !s.characters.any((y) => y.id == x.id));
    expect(face(fresh.id), isNot(contains('You know them')));

    // Up: the tier's new systems are introduced at its first briefing.
    await tapVisible(tester, find.text('Take your seat on the ${seatName(2)}'));
    expect(await _load(store), next);
    expect(find.text(introCardText(pack, 'dig')), findsOneWidget);
    expect(find.text('Start week'), findsNothing);
    await tapVisible(tester, find.text('Got it'));
    expect(find.text('Start week'), findsOneWidget);
    expect(find.text('${seatName(2)}, week 1 of 6'), findsWidgets);
    // Not repeated as a reminder straight after the card.
    expect(find.text(introReminderText(pack, 'dig')), findsNothing);
    final profile = await SaveRepository(store).loadProfile();
    expect(profile.seenIntros, containsAll(introsUnlocked(2)));
  });

  testWidgets('an intro seen before is a one-line reminder', (tester) async {
    final s = _atTier(2);
    final store = await _saved(
      s,
      profile: Profile(seenIntros: introSystems.toSet()),
    );
    await tester.pumpWidget(harness(store, const CareerScreen()));
    await settle(tester);

    expect(find.text('Got it'), findsNothing);
    expect(find.text('Start week'), findsOneWidget);
    for (final x in introsUnlocked(2)) {
      expect(find.text(introReminderText(pack, x)), findsOneWidget);
      expect(find.text(introCardText(pack, x)), findsNothing);
    }
  });

  testWidgets('debate plays three questions to the election', (tester) async {
    var s = inDebate(pack);
    expect(s.debate!.questionIds, hasLength(3));
    final store = await _saved(s);
    await tester.pumpWidget(harness(store, const CareerScreen()));
    await settle(tester);

    expect(find.text('The debate'), findsOneWidget);
    // Chips only: the model is not ready.
    expect(find.byKey(const ValueKey('debate-text')), findsNothing);
    const script = [
      DebateMove.promise,
      DebateMove.appeal,
      DebateMove.defendRecord,
    ];
    for (final (i, move) in script.indexed) {
      final q = pack.debate.firstWhere((x) => x.id == s.debate!.questionIds[i]);
      expect(find.textContaining(q.text), findsOneWidget);
      for (final m in DebateMove.values) {
        expect(find.text(debateMoveLabel(m)), findsOneWidget);
      }
      await tapVisible(tester, find.text(debateMoveLabel(move)));
      s = reduce(s, pack, PlayerAction.debate(move));
      final turn = s.debate!.turns[i];
      expect(
        tester.widget<Text>(find.byKey(ValueKey('debate-result-$i'))).data,
        debateResultText(turn.delta),
      );
      expect(
        find.text(debateLine(s, pack, turn.outcomeKey, salt: 2 * i + 1)),
        findsOneWidget,
      );
    }

    expect(s.phase, WeekPhase.election);
    expect(await _load(store), s);
    expect(find.text('Election night'), findsOneWidget);
    expect(
      find.text('The debate: audience ${signed(s.debate!.meter)}'),
      findsOneWidget,
    );
    expect(
      find.text(
        'Endorsements: ${s.endorsements.length + (s.partyEndorsed ? 1 : 0)}',
      ),
      findsOneWidget,
    );
    expect(s.partyEndorsed, isTrue);
  });

  for (final (choice, heard) in [(2, true), (0, false)]) {
    testWidgets(
      heard
          ? 'a typed debate answer is heard as a move'
          : "an unclear debate answer is just not caught",
      (tester) async {
        final s = inDebate(pack);
        final store = await _saved(s);
        final c = ProviderContainer(
          retry: (_, _) => null,
          overrides: [
            contentPackProvider.overrideWith((ref) async => pack),
            saveRepositoryProvider.overrideWith(
              (ref) async => SaveRepository(store),
            ),
            gemmaLlmProvider.overrideWith((ref) => _FakeGemma(choice)),
          ],
        );
        addTearDown(c.dispose);
        c.read(aiStatusProvider.notifier).set(AiStatus.ready);
        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: c,
            child: const MaterialApp(home: CareerScreen()),
          ),
        );
        await settle(tester);

        await tester.enterText(
          find.byKey(const ValueKey('debate-text')),
          'My record on the grid speaks for itself',
        );
        await tapVisible(tester, find.byKey(const ValueKey('debate-send')));

        final now = (await _load(store)).debate!;
        if (heard) {
          expect(now.turns.single.move, DebateMove.values[choice - 1]);
          expect(find.byKey(const ValueKey('debate-result-0')), findsOneWidget);
        } else {
          // Not a penalty: no answer was given, and the question stands.
          expect(now, s.debate);
          expect(find.textContaining("Didn't catch that"), findsOneWidget);
        }
      },
    );
  }

  for (final (incorruptible, shown) in [
    (true, "Won't take money to drop a story"),
    (false, 'Would take money to drop a story'),
  ]) {
    testWidgets('probing the journalist shows: $shown', (tester) async {
      final hub = _inHub(_atTier(2));
      final s = hub.copyWith(
        characters: [
          for (final ch in hub.characters)
            ch.id == hub.journalistId
                ? ch.copyWith(incorruptible: incorruptible)
                : ch,
        ],
      );
      await tester.pumpWidget(harness(await _saved(s), const CareerScreen()));
      await settle(tester);

      await tapVisible(tester, find.byKey(ValueKey('meet-${s.journalistId}')));
      expect(find.text(shown), findsNothing);
      await tapVisible(tester, find.text('What would it take?'));
      expect(find.text(shown), findsOneWidget);
      expect(find.textContaining('Price:'), findsNothing);
    });
  }

  testWidgets('election night counts the scandals the vote counts', (
    tester,
  ) async {
    final s = _atTier(2).copyWith(
      phase: WeekPhase.election,
      week: pack.tunables.weeksFor(2),
      scandals: const [
        Scandal(evidenceId: 'ev0', severity: 2, week: 2, tier: 1),
        Scandal(evidenceId: 'ev1', severity: 2, week: 3, tier: 1),
        Scandal(evidenceId: 'ev2', severity: 3, week: 2, tier: 2),
        // Someone else's scandal is not yours.
        Scandal(
          evidenceId: 'ev3',
          severity: 3,
          week: 2,
          tier: 2,
          subjectId: 'c1',
        ),
      ],
    );
    await tester.pumpWidget(harness(await _saved(s), const CareerScreen()));
    await settle(tester);

    expect(find.text('Election night'), findsOneWidget);
    expect(find.text('Scandals this term: 1'), findsOneWidget);
    expect(find.text('Scandals over your career: 3'), findsOneWidget);
    expect(find.text('Scandals: 3'), findsNothing);

    // At the first seat the two counts are the same: one line will do.
    await tester.pumpWidget(const SizedBox());
    final first = _atTier(1).copyWith(
      phase: WeekPhase.election,
      week: pack.tunables.weeksFor(1),
      scandals: const [
        Scandal(evidenceId: 'ev0', severity: 2, week: 2, tier: 1),
      ],
    );
    await tester.pumpWidget(harness(await _saved(first), const CareerScreen()));
    await settle(tester);
    expect(find.text('Scandals this term: 1'), findsOneWidget);
    expect(find.textContaining('over your career'), findsNothing);
  });

  testWidgets('ending shows the title', (tester) async {
    // A completing career with one deal made in its first meeting.
    var s = _inHub(generateCareer(content: pack, seed: completingSeed()));
    final who = council(s)[1].id;
    for (final a in [
      PlayerAction.meet(who),
      const PlayerAction.move(Move.promiseFavour()),
      const PlayerAction.move(Move.leave()),
    ]) {
      s = reduce(s, pack, a);
    }
    final deal = s.log.firstWhere((e) => e.kind == LogKind.favourPromised);
    s = playScripted(s);
    await tester.pumpWidget(harness(await _saved(s), const CareerScreen()));
    await settle(tester);

    expect(
      find.text(endingTitleText(careerEndingTitle(s, pack)!)),
      findsOneWidget,
    );
    expect(find.text('World fixed: ${s.finalScore!.round()}%'), findsOneWidget);
    final scores = [...s.tierScores];
    if (scores.length < s.tier) scores.add(s.finalScore!);
    for (final (i, x) in scores.indexed) {
      expect(
        find.text('${seatName(i + 1)}: ${x.round()}% fixed'),
        findsOneWidget,
      );
    }
    expect(find.text('Deals that mattered'), findsOneWidget);
    expect(
      find.text('${weekLabel(1, 1)}: ${logText(deal, s, pack)}'),
      findsOneWidget,
    );
  });

  testWidgets('an M1 save that ended promoted shows its ending', (
    tester,
  ) async {
    final won = reduce(
      atElection(generateCareer(content: pack, seed: 3), pack),
      pack,
      const PlayerAction.holdElection(),
    );
    // M1 ended a tier-1 win as `promoted`, with no tier scores.
    final s = won.copyWith(
      phase: WeekPhase.ended,
      ending: Ending.promoted,
      finalScore: won.tierScores.single,
      tierScores: const [],
    );
    await tester.pumpWidget(harness(await _saved(s), const CareerScreen()));
    await settle(tester);

    final title = careerEndingTitle(s, pack)!;
    expect(title, anyOf(EndingTitle.saint, EndingTitle.survivor));
    expect(find.text(endingTitleText(title)), findsOneWidget);
    expect(find.text('The town re-elected you.'), findsOneWidget);
    expect(find.text('World fixed: ${s.finalScore!.round()}%'), findsOneWidget);
    expect(
      find.text('${seatName(1)}: ${s.finalScore!.round()}% fixed'),
      findsOneWidget,
    );
    expect(find.text('Back to the menu'), findsOneWidget);
  });

  test('closingWeekEntries finds what landed as a week closed', () {
    // Tier 3's last week, with a hostile media owner and the rival digging.
    var s = _atTier(3);
    final weeks = pack.tunables.weeksFor(3);
    final baron = s.characters.firstWhere((x) => x.role == 'media');
    s = s.copyWith(
      phase: WeekPhase.recap,
      week: weeks,
      characters: [
        for (final x in s.characters)
          x.id == baron.id ? x.copyWith(trust: -100) : x,
      ],
    );
    final closed = reduce(s, pack, const PlayerAction.nextWeek());
    final entries = closingWeekEntries(closed, weeks);
    expect(entries.map((e) => e.kind), contains(LogKind.papersDrift));
    expect(entries, [
      for (final e in closed.log.skip(s.log.length))
        if (e.kind == LogKind.papersDrift || e.kind == LogKind.rivalDug) e,
    ]);
    expect(closingWeekEntries(closed, weeks - 1), isEmpty);
  });

  testWidgets('election night shows what landed after the last recap', (
    tester,
  ) async {
    var s = _atTier(2);
    final weeks = pack.tunables.weeksFor(2);
    s = s.copyWith(
      phase: WeekPhase.recap,
      week: weeks,
      log: [
        ...s.log,
        LogEntry(
          kind: LogKind.rivalDug,
          week: weeks,
          tier: 2,
          characterId: s.rivalId,
        ),
      ],
    );
    s = reduce(s, pack, const PlayerAction.nextWeek());
    expect(s.phase, WeekPhase.election);
    await tester.pumpWidget(harness(await _saved(s), const CareerScreen()));
    await settle(tester);

    expect(find.text('Since the last recap'), findsOneWidget);
    for (final e in closingWeekEntries(s, weeks)) {
      expect(find.text('• ${logText(e, s, pack)}'), findsOneWidget);
    }
  });

  testWidgets('recap shows whip defiance and the papers', (tester) async {
    var s = _inHub(_atTier(3));
    s = reduce(s, pack, const PlayerAction.toVote());
    s = reduce(s, pack, const PlayerAction.castVote(true));
    final party = s.playerPartyId!;
    s = s.copyWith(
      week: 2,
      log: [
        ...s.log,
        LogEntry(
          kind: LogKind.papersDrift,
          week: 1,
          tier: 3,
          data: {'amount': -2},
        ),
        LogEntry(
          kind: LogKind.defiedWhip,
          week: 2,
          tier: 3,
          data: {'partyId': party},
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Greybox(
            child: RecapView(
              state: s,
              content: pack,
              actions: const [],
              onAction: (_) {},
            ),
          ),
        ),
      ),
    );

    expect(find.text('The papers'), findsOneWidget);
    expect(
      find.text('• ${logText(s.log[s.log.length - 2], s, pack)}'),
      findsOneWidget,
    );
    expect(
      find.text('• You defied the ${pack.party(party).title} whip.'),
      findsOneWidget,
    );
  });

  testWidgets('a threat leaked back shows in the change row', (tester) async {
    // A tier-2 meeting where the player knows the member's secret and the
    // threat is leaked back.
    CareerState? found;
    for (var seed = 1; seed < 80 && found == null; seed++) {
      final hub = _inHub(_atTier(2, seed: seed));
      for (final ch in council(hub).skip(1)) {
        if (ch.secretId == null) continue;
        final s = reduce(
          hub.copyWith(
            knowledge: {
              ...hub.knowledge,
              ch.id: const Knowledge(secretKnown: true),
            },
          ),
          pack,
          PlayerAction.meet(ch.id),
        );
        final after = reduce(s, pack, const PlayerAction.move(Move.threaten()));
        final m = after.meeting ?? after.lastMeeting!;
        if (m.transcript.first.outcomeKey == 'threaten_backfires') {
          found = s;
          break;
        }
      }
    }
    final s = found!;
    await tester.pumpWidget(harness(await _saved(s), const CareerScreen()));
    await settle(tester);

    final chip = moveLabel(const Move.threaten(), s, pack);
    expect(find.text(chip), findsOneWidget);
    await tapVisible(tester, find.text(chip));
    expect(
      find.textContaining('They leaked your threat to the press'),
      findsOneWidget,
    );
  });

  testWidgets('a known secret can be leaked from Go public', (tester) async {
    final hub = _inHub(_atTier(2));
    final ch = council(hub).skip(1).firstWhere((x) => x.secretId != null);
    final s = hub.copyWith(
      knowledge: {...hub.knowledge, ch.id: const Knowledge(secretKnown: true)},
    );
    final store = await _saved(s);
    await tester.pumpWidget(harness(store, const CareerScreen()));
    await settle(tester);

    await tapVisible(tester, find.text('Go public'));
    expect(find.text("Leak ${ch.name}'s secret"), findsOneWidget);
    expect(find.text(pack.secret(ch.secretId!).text), findsOneWidget);
    await tapVisible(tester, find.byKey(ValueKey('leak-${ch.id}')));
    expect(await _load(store), reduce(s, pack, PlayerAction.leak(ch.id)));
  });

  testWidgets('leaking a buried secret warns of the betrayal', (tester) async {
    final hub = _inHub(_atTier(2));
    final ch = council(hub).skip(1).firstWhere((x) => x.secretId != null);
    final known = hub.copyWith(
      knowledge: {...hub.knowledge, ch.id: const Knowledge(secretKnown: true)},
    );
    final buried = hub.copyWith(
      knowledge: {
        ...hub.knowledge,
        ch.id: const Knowledge(secretKnown: true, secretBuried: true),
      },
    );
    const warning =
        'You promised to bury it: they will stop owing you, and trust you '
        'far less.';
    for (final (s, shown) in [(known, false), (buried, true)]) {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: GoPublicSheet(
                state: s,
                content: pack,
                actions: const [],
                leaks: [PlayerAction.leak(ch.id) as Leak],
              ),
            ),
          ),
        ),
      );
      expect(find.text(warning), shown ? findsOneWidget : findsNothing);
    }
  });
}
