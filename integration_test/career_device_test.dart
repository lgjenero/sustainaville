// On-device playthrough: the real app, shipped content and real file saves.
// Run: fvm flutter test integration_test -d <device>
// ignore_for_file: avoid_print
// Screens are printed as base64 between SHOT markers so a host script can
// decode them; nothing is written inside the app sandbox.
import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sustainaville/dialogue/debate_menu.dart';
import 'package:sustainaville/game/ai_bootstrap.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/main.dart' as app;
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/budget.dart';
import 'package:sustainaville/sim/rules/ending.dart';
import 'package:sustainaville/sim/rules/places.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/ui/career/election_view.dart';
import 'package:sustainaville/ui/career/greybox.dart'
    show Section, livesWithText, logText;
import 'package:sustainaville/ui/career/vote_view.dart';
import 'package:sustainaville/ui/gallery/endings_gallery_screen.dart';

Future<void> shot(WidgetTester tester, String name) async {
  try {
    await _shot(tester, name);
  } catch (e, st) {
    print('SHOT_FAILED $name $e\n$st');
  }
}

Future<void> _shot(WidgetTester tester, String name) async {
  await tester.pump(const Duration(milliseconds: 300));
  final view = tester.binding.renderViews.first;
  final layer = view.debugLayer! as OffsetLayer;
  // The root layer is in physical pixels; capture all of it at half size.
  final dpr = view.flutterView.devicePixelRatio;
  final image = await layer.toImage(
    Offset.zero & (view.size * dpr),
    pixelRatio: 0.5,
  );
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  final b64 = base64Encode(bytes!.buffer.asUint8List());
  print('SHOT_BEGIN $name');
  for (var i = 0; i < b64.length; i += 800) {
    print(b64.substring(i, i + 800 > b64.length ? b64.length : i + 800));
  }
  print('SHOT_END $name');
}

Future<void> pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> waitFor(WidgetTester tester, Finder f, {int seconds = 20}) async {
  for (var i = 0; i < seconds * 10; i++) {
    if (f.evaluate().isNotEmpty) return;
    await tester.pump(const Duration(milliseconds: 100));
  }
  fail('timed out waiting for $f');
}

Future<void> tap(WidgetTester tester, Finder f) async {
  await tester.ensureVisible(f.first);
  await tester.pump();
  await tester.tap(f.first);
  await pumpFor(tester, const Duration(milliseconds: 800));
}

bool has(String text) => find.text(text).evaluate().isNotEmpty;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a new career plays a chip meeting on device', (tester) async {
    // Chips only, model off, in-memory saves.
    await app.runGame(
      overrides: [
        aiBootstrapProvider.overrideWith((ref) async {}),
        saveRepositoryProvider.overrideWith(
          (ref) async => SaveRepository(MemorySaveStore()),
        ),
      ],
    );
    await waitFor(tester, find.text('New career'));
    final c = ProviderScope.containerOf(
      tester.element(find.byType(MaterialApp).first),
    );
    await tap(tester, find.text('New career'));
    await waitFor(tester, find.text('Start as Activist'));
    await tap(tester, find.text('Start as Activist'));
    await waitFor(tester, find.text('Start week'));
    await tap(tester, find.text('Start week'));

    final meetButtons = find.byWidgetPredicate(
      (w) =>
          w.key is ValueKey<String> &&
          (w.key! as ValueKey<String>).value.startsWith('meet-'),
    );
    await waitFor(tester, meetButtons);
    await tap(tester, meetButtons.first);
    await waitFor(tester, find.text('Leave'));
    for (final chip in ['What would it take?', 'Make the case']) {
      if (has(chip)) await tap(tester, find.text(chip));
    }
    await shot(tester, 'meeting');
    final s = c.read(careerProvider).requireValue!;
    final m = s.meeting ?? s.lastMeeting!;
    expect(m.transcript, isNotEmpty);
    if (has('Leave')) await tap(tester, find.text('Leave'));
    if (has('Back to the week'))
      await tap(tester, find.text('Back to the week'));
    await waitFor(tester, find.text('Go to the vote'));
    expect(meetButtons, findsWidgets);
    expect(c.read(careerProvider).requireValue!.meeting, isNull);
    debugPrint('DEVICE_RESULT chip meeting exchanges=${m.transcript.length}');
    // Stopped, not disposed: the next test starts the game again.
    await FlameAudio.bgm.stop();
    await pumpFor(tester, const Duration(milliseconds: 500));
  });

  testWidgets('a scripted career plays all three tiers on device', (
    tester,
  ) async {
    // Shipped content, a fresh profile and saves kept in memory so the
    // player's real save is untouched. Chips only: the model stays off.
    final pack = await loadShippedPack();
    final seed = completingSeed(pack, backgroundId: scriptedBackground);
    final picks = <String>[];
    final planned = <String>[];
    final ended = playScripted(
      pack,
      generateCareer(
        content: pack,
        seed: seed,
        backgroundId: scriptedBackground,
      ),
      picks: picks,
      dropped: planned,
    );
    await app.runGame(
      overrides: [
        aiBootstrapProvider.overrideWith((ref) async {}),
        saveRepositoryProvider.overrideWith(
          (ref) async => SaveRepository(MemorySaveStore()),
        ),
      ],
    );
    await waitFor(tester, find.text('New career'));
    final c = ProviderScope.containerOf(
      tester.element(find.byType(MaterialApp).first),
    );
    final titles = [for (final b in pack.backgrounds) b.title];

    // A fresh profile starts only the activist.
    await tap(tester, find.text('New career'));
    await waitFor(tester, find.text('Start as Activist'));
    for (final t in titles) {
      expect(
        find.text('Start as $t'),
        t == 'Activist' ? findsOneWidget : findsNothing,
      );
    }
    expect(find.textContaining('Locked: '), findsNWidgets(titles.length - 1));
    await tester.pageBack();
    await pumpFor(tester, const Duration(milliseconds: 800));

    // A profile that reached the top tier and the Fixer starts all four.
    await c
        .read(profileProvider.notifier)
        .save(
          (await c.read(
            profileProvider.future,
          )).copyWith(bestTier: 3, titlesReached: {EndingTitle.fixer.name: 1}),
        );
    await tap(tester, find.text('New career'));
    await waitFor(tester, find.text('Start as Journalist'));
    for (final t in titles) {
      expect(find.text('Start as $t'), findsOneWidget);
    }
    expect(find.textContaining('Locked: '), findsNothing);
    await shot(tester, 'picker');
    await tap(tester, find.text('Start as Journalist'));
    await waitFor(tester, find.text('Start week'));
    expect(
      c.read(careerProvider).requireValue!.backgroundId,
      scriptedBackground,
    );
    // The picker seeds from the clock; pin the scripted seed so the run is
    // deterministic. Nothing has been played yet.
    await c
        .read(careerProvider.notifier)
        .newCareer(seed: seed, backgroundId: scriptedBackground);
    await pumpFor(tester, const Duration(milliseconds: 800));
    await waitFor(tester, find.text('Start week'));

    final answer = debateMoveLabel(scriptedDebateAnswer);
    var shotHub = false, shotPromotion = false, shotDebate = false;
    var promoted = 0, debated = 0, electionShown = false;
    final picked = <String>[];
    // The bills a site was picked for in the UI, and where.
    final pickedSites = <String, String>{};
    var wherePasses = 0, pickedRecaps = 0;
    var taxPicks = 0, taxRecaps = 0, potRecaps = 0, nobodyRecaps = 0;
    final dropped = <String>[];
    for (var step = 0; step < 400 && !has('Back to the menu'); step++) {
      if (has('Got it')) {
        await tap(tester, find.text('Got it'));
      } else if (has('Start week')) {
        if (!shotHub) {
          await shot(tester, 'hub');
          shotHub = true;
        }
        await tap(tester, find.text('Start week'));
      } else if (has('Go to the vote')) {
        CareerState live() => c.read(careerProvider).requireValue!;
        FilledButton vote() => tester.widget<FilledButton>(
          find.widgetWithText(FilledButton, 'Go to the vote'),
        );
        if (scriptedFunding(live(), pack) != null) {
          // Through the UI: the vote is off, so open who pays from the hub.
          final bill = live().currentBill!;
          expect(vote().onPressed, isNull);
          await shot(tester, 'hub-short');
          await tap(tester, find.widgetWithText(TextButton, 'Who pays?'));
          final row = find.byKey(const ValueKey('funder-$scriptedTax'));
          await waitFor(tester, row);
          await shot(tester, 'picker-funder');
          // Tap its row; while that is not enough, drop the dearest clause.
          while (true) {
            final step = scriptedFunding(live(), pack);
            if (step == null) break;
            switch (step) {
              case ChooseFunder():
                await tap(tester, row);
                expect(live().currentBill!.funderId, scriptedTax);
                taxPicks++;
              case DropClause(:final clauseId):
                final drop = find.byKey(ValueKey('drop-$clauseId'));
                if (drop.evaluate().isEmpty) {
                  await tap(tester, find.text('Drop a clause'));
                }
                await tap(tester, drop);
                expect(
                  live().currentBill!.clauseIds,
                  isNot(contains(clauseId)),
                );
                dropped.add(clauseId);
              default:
                fail('not a way to fund a bill: $step');
            }
          }
          expect(live().currentBill!.id, bill.id);
          await shot(tester, 'picker-funder-chosen');
          await tester.tapAt(const Offset(10, 10));
          await pumpFor(tester, const Duration(milliseconds: 800));
          expect(row, findsNothing);
          expect(find.textContaining('Short by'), findsNothing);
          await shot(tester, 'hub-funded');
        }
        expect(vote().onPressed, isNotNull);
        final s = live();
        final pick = scriptedPick(s, pack);
        if (pick != null) {
          // Through the UI: open the bill, tap the place's row.
          await tap(tester, find.text('Read the bill'));
          await waitFor(tester, find.byKey(ValueKey('site-$pick')));
          expect(find.textContaining('Where does the '), findsOneWidget);
          await shot(tester, 'picker-site');
          await tap(tester, find.byKey(ValueKey('site-$pick')));
          expect(
            c.read(careerProvider).requireValue!.currentBill!.sitePlaceId,
            pick,
          );
          picked.add(pick);
          pickedSites[s.currentBill!.id] = pick;
          await shot(tester, 'picker-site-chosen');
          // Close the sheet by tapping the barrier above it.
          await tester.tapAt(const Offset(10, 10));
          await pumpFor(tester, const Duration(milliseconds: 800));
          expect(find.byKey(ValueKey('site-$pick')), findsNothing);
          expect(find.text('Go to the vote'), findsOneWidget);
          // The hub's bill card names the place now chosen.
          final noun = sitedClause(s, pack, s.currentBill!)!.site!.noun;
          final line = find.text(
            'The $noun goes to ${placeInSentence(pack.place(pick).name)}',
          );
          expect(line, findsOneWidget);
          await tester.ensureVisible(line);
          await shot(tester, 'hub-site-chosen');
        }
        await tap(tester, find.text('Go to the vote'));
      } else if (has('Vote yes')) {
        await tap(tester, find.text('Vote yes'));
        await pumpFor(tester, RollCallView.step * 8);
      } else if (has('See the recap')) {
        await tap(tester, find.text('See the recap'));
      } else if (has('Next week') || has('On to election night')) {
        final s = c.read(careerProvider).requireValue!;
        final sited = s.log.where(
          (e) =>
              e.kind == LogKind.sited &&
              e.billId == s.currentBill?.id &&
              e.tier == s.tier &&
              e.week == s.week,
        );
        if (sited.isNotEmpty) {
          wherePasses++;
          final placeId = sited.last.data['placeId'] as String;
          if (pickedSites[s.currentBill!.id] case final pick?) {
            // On screen, in the recap's own words, at the place picked.
            expect(placeId, pick);
            final went = logText(sited.last, s, pack);
            expect(went, contains(pack.place(pick).name));
            expect(find.text(went), findsOneWidget);
            pickedRecaps++;
          }
          final at = pack.place(placeId).name;
          expect(find.text('Where it went'), findsOneWidget);
          expect(find.textContaining('Mood at $at: '), findsOneWidget);
          await shot(tester, 'recap-where');
        } else {
          expect(find.text('Where it went'), findsNothing);
        }
        final taxed = s.log.where(
          (e) =>
              e.kind == LogKind.taxed &&
              e.billId == s.currentBill?.id &&
              e.tier == s.tier &&
              e.week == s.week,
        );
        if (taxed.isNotEmpty) {
          // Who paid, in the recap's own words.
          expect(taxed.last.data['funderId'], scriptedTax);
          final paid = find.descendant(
            of: find.widgetWithText(Section, 'Who paid'),
            matching: find.text(logText(taxed.last, s, pack)),
          );
          expect(paid, findsOneWidget);
          await tester.ensureVisible(paid);
          await shot(tester, 'recap-paid');
          taxRecaps++;
        } else {
          // Nobody was taxed: either the pot paid, and that is said, or
          // there is nothing to say.
          final bill = s.currentBill;
          final potPaid =
              bill != null &&
              usesPot(s, bill) &&
              billCost(pack, bill) != 0 &&
              s.passedBills.any((b) => b.id == bill.id);
          expect(
            find.text('Who paid'),
            potPaid ? findsOneWidget : findsNothing,
          );
          if (potPaid && billCost(pack, bill) > 0) {
            expect(find.text('The pot paid for it.'), findsOneWidget);
            potRecaps++;
          }
          expect(find.textContaining('you chose to'), findsNothing);
          if (!potPaid) nobodyRecaps++;
        }
        await tap(
          tester,
          find.text(has('Next week') ? 'Next week' : 'On to election night'),
        );
      } else if (has(answer)) {
        if (!shotDebate) {
          await shot(tester, 'debate');
          shotDebate = true;
        }
        debated++;
        await tap(tester, find.text(answer));
      } else if (has('Count the votes')) {
        await tap(tester, find.text('Count the votes'));
        await pumpFor(tester, ElectionResultView.countUp * 1.5);
        expect(find.textContaining('Your share:'), findsOneWidget);
        await shot(tester, 'election');
        electionShown = true;
        await tap(tester, find.text('Continue'));
      } else if (find.textContaining('Take your seat').evaluate().isNotEmpty) {
        promoted++;
        if (!shotPromotion) {
          await shot(tester, 'promotion');
          shotPromotion = true;
        }
        await tap(tester, find.textContaining('Take your seat'));
      } else {
        await pumpFor(tester, const Duration(seconds: 1));
      }
    }

    expect(find.text('Back to the menu'), findsOneWidget);
    await shot(tester, 'ending');
    // The site was picked in the UI at the planned place and went there.
    expect(picked, picks);
    expect(picked, isNotEmpty);
    expect(wherePasses, greaterThan(0));
    expect(pickedRecaps, greaterThan(0));
    final lives = whoLivesWithIt(ended);
    expect(lives, isNotEmpty);
    expect(find.text('Who lives with it'), findsOneWidget);
    for (final e in lives) {
      expect(find.text(livesWithText(e, pack)), findsWidgets);
    }
    debugPrint(
      'DEVICE_RESULT sites picked=$picked recapsWithWhereItWent=$wherePasses '
      'recapsOfPickedSites=$pickedRecaps '
      'livesWith=${[for (final e in lives) livesWithText(e, pack)]}',
    );
    // Every tax the script's career raised was picked in the UI, shown in the
    // recap of the bill it paid for, and is in the ending.
    final taxes = ended.log.where((e) => e.kind == LogKind.taxed).length;
    expect(taxes, greaterThan(0));
    expect(taxPicks, greaterThanOrEqualTo(taxes));
    expect(taxRecaps, taxes);
    expect(nobodyRecaps, greaterThan(0));
    // The clauses dropped in the UI are the ones planned, and there are some.
    expect(dropped, planned);
    expect(dropped, isNotEmpty);
    final paidFor = whoPaidForIt(ended);
    expect(paidFor, isNotEmpty);
    expect(find.text('Who paid for it'), findsOneWidget);
    for (final e in paidFor) {
      expect(
        find.descendant(
          of: find.widgetWithText(Section, 'Who paid for it'),
          matching: find.text(logText(e, ended, pack)),
        ),
        findsWidgets,
      );
    }
    expect(ended.codexUnlocked, contains('gilets_jaunes'));
    await tester.ensureVisible(find.text('Who paid for it'));
    await shot(tester, 'ending-paid');
    debugPrint(
      'DEVICE_RESULT taxPicks=$taxPicks dropped=$dropped recapsWithWhoPaid='
      '$taxRecaps potPaid=$potRecaps nobody=$nobodyRecaps paidFor=${[for (final e in paidFor) logText(e, ended, pack)]}',
    );
    expect(promoted, 2);
    expect(debated, pack.tunables.debateQuestions);
    expect(electionShown, isTrue);
    expect(
      find.text(endingTitleText(careerEndingTitle(ended, pack)!)),
      findsOneWidget,
    );
    expect(
      find.text('World fixed: ${ended.finalScore!.round()}%'),
      findsOneWidget,
    );
    final title = careerEndingTitle(ended, pack)!;
    debugPrint(
      'DEVICE_RESULT seed=$seed background=$scriptedBackground '
      'promoted=$promoted debated=$debated ending=${ended.ending} '
      'title=${title.name} score=${ended.finalScore!.round()}',
    );

    // The gallery counts the ending just reached on top of the injected
    // Fixer.
    await tap(tester, find.text('Back to the menu'));
    await waitFor(tester, find.text('Endings'));
    await tap(tester, find.text('Endings'));
    await waitFor(tester, find.textContaining('endings reached'));
    final reachedTitles = {EndingTitle.fixer, title};
    expect(
      find.text(
        '${reachedTitles.length} of ${EndingTitle.values.length} '
        'endings reached',
      ),
      findsOneWidget,
    );
    for (final t in reachedTitles) {
      expect(find.text(endingTitleText(t)), findsOneWidget);
    }
    expect(
      find.text(
        title == EndingTitle.fixer ? 'Reached 2 times' : 'Reached once',
      ),
      findsNWidgets(reachedTitles.length == 1 ? 1 : 2),
    );
    await shot(tester, 'gallery');
    await tester.pageBack();
    await pumpFor(tester, const Duration(milliseconds: 800));

    // The Codex opens what this career unlocked; the rest show hints.
    await tap(tester, find.text('Codex'));
    await waitFor(tester, find.textContaining(' unlocked'));
    final opened = {
      for (final id in ended.codexUnlocked)
        if (pack.codex.any((e) => e.id == id)) id,
    };
    expect(
      find.text('${opened.length} of ${pack.codex.length} unlocked'),
      findsOneWidget,
    );
    for (final id in opened) {
      expect(find.text(pack.codexEntry(id).title), findsOneWidget);
    }
    expect(find.text('???'), findsNWidgets(pack.codex.length - opened.length));
    await shot(tester, 'codex');
    await tester.pageBack();
    await pumpFor(tester, const Duration(milliseconds: 800));

    // Background music keeps a frame ticker alive; stop it before teardown.
    await FlameAudio.bgm.stop();
    FlameAudio.bgm.dispose();
    await pumpFor(tester, const Duration(milliseconds: 500));
  });
}

Future<ContentPack> loadShippedPack() async => parseContent({
  for (final f in contentFileNames)
    '$f.json': await rootBundle.loadString('assets/content/$f.json'),
});

/// The answer the scripted career gives every debate question.
const scriptedDebateAnswer = DebateMove.promise;

/// The place the scripted career sites a clause at, when it may choose:
/// from week 4 of tier 1, the first place other than the chief's suggestion,
/// once per bill. Null otherwise.
String? scriptedPick(CareerState s, ContentPack pack) {
  final bill = s.currentBill;
  if (s.tier != 1 || s.week < 4 || bill == null || bill.sitePlaceId != null) {
    return null;
  }
  if (!canChooseSite(s, pack)) return null;
  return legalActions(
    s,
    pack,
  ).whereType<ChooseSite>().map((a) => a.placeId).firstOrNull;
}

/// Who the scripted career has pay for a bill that is short.
const scriptedTax = 'wealthy';

/// What the scripted career does about a bill that is short: has
/// [scriptedTax] pay for it, then drops its dearest clause for as long as
/// that is not enough. Null when the bill can go to the vote.
PlayerAction? scriptedFunding(CareerState s, ContentPack pack) {
  final bill = s.currentBill;
  if (bill == null || !canFund(s) || shortBy(s, pack, bill) == 0) return null;
  if (bill.funderId != scriptedTax) {
    return const PlayerAction.chooseFunder(scriptedTax);
  }
  final dearest = bill.clauseIds.reduce(
    (a, b) => pack.clause(b).budgetCost > pack.clause(a).budgetCost ? b : a,
  );
  return PlayerAction.dropClause(dearest);
}

/// Pays for a bill that is short (see [scriptedFunding]), picks a site where
/// it may (see [scriptedPick]), then straight to the vote
/// each week, votes yes, answers every debate question the same way; every
/// other phase has one way on.
PlayerAction scriptedAction(CareerState s, ContentPack pack) {
  if (scriptedFunding(s, pack) case final pay?) return pay;
  if (scriptedPick(s, pack) case final place?) {
    return PlayerAction.chooseSite(place);
  }
  return switch (s.phase) {
    WeekPhase.actions => const PlayerAction.toVote(),
    WeekPhase.vote => const PlayerAction.castVote(true),
    WeekPhase.debate => const PlayerAction.debate(scriptedDebateAnswer),
    _ => legalActions(s, pack).single,
  };
}

/// Plays [s] to the end; the places chosen are added to [picks] and the
/// clauses dropped to [dropped].
CareerState playScripted(
  ContentPack pack,
  CareerState s, {
  List<String>? picks,
  List<String>? dropped,
}) {
  while (s.phase != WeekPhase.ended) {
    final a = scriptedAction(s, pack);
    if (a case ChooseSite(:final placeId)) picks?.add(placeId);
    if (a case DropClause(:final clauseId)) dropped?.add(clauseId);
    s = reduce(s, pack, a);
  }
  return s;
}

/// The background the scripted career starts as: one that has to be
/// unlocked.
const scriptedBackground = 'journalist';

/// The first seed whose scripted career as [backgroundId] completes all
/// three tiers, passes a burden at a place it chose in tier 1, passes a bill
/// that was short until it was taxed for, and drops a clause, so the recap and the ending
/// have a site and a payer to show. Nothing is seeded by hand:
/// the career is played through the reducer and the seed only picked.
int completingSeed(ContentPack pack, {required String backgroundId}) {
  for (var seed = 1; seed <= 400; seed++) {
    final s = generateCareer(
      content: pack,
      seed: seed,
      backgroundId: backgroundId,
    );
    final picks = <String>[];
    final dropped = <String>[];
    final ended = playScripted(pack, s, picks: picks, dropped: dropped);
    if (ended.ending != Ending.completed) continue;
    final burdens = [
      for (final e in whoLivesWithIt(ended))
        if (e.tier == 1 && picks.contains(e.data['placeId'])) e,
    ];
    final taxed = ended.log.any((e) => e.kind == LogKind.taxed);
    if (burdens.isNotEmpty && taxed && dropped.isNotEmpty) return seed;
  }
  fail(
    'no completing seed that sites a burden, raises a tax and drops a clause',
  );
}
