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
import 'package:sustainaville/sim/rules/ending.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/ui/career/election_view.dart';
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
    final ended = playScripted(
      pack,
      generateCareer(
        content: pack,
        seed: seed,
        backgroundId: scriptedBackground,
      ),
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
        await tap(tester, find.text('Go to the vote'));
      } else if (has('Vote yes')) {
        await tap(tester, find.text('Vote yes'));
        await pumpFor(tester, RollCallView.step * 8);
      } else if (has('See the recap')) {
        await tap(tester, find.text('See the recap'));
      } else if (has('Next week')) {
        await tap(tester, find.text('Next week'));
      } else if (has('On to election night')) {
        await tap(tester, find.text('On to election night'));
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

/// Straight to the vote each week, votes yes, answers every debate question
/// the same way; every other phase has one way on.
PlayerAction scriptedAction(CareerState s, ContentPack pack) =>
    switch (s.phase) {
      WeekPhase.actions => const PlayerAction.toVote(),
      WeekPhase.vote => const PlayerAction.castVote(true),
      WeekPhase.debate => const PlayerAction.debate(scriptedDebateAnswer),
      _ => legalActions(s, pack).single,
    };

CareerState playScripted(ContentPack pack, CareerState s) {
  while (s.phase != WeekPhase.ended) {
    s = reduce(s, pack, scriptedAction(s, pack));
  }
  return s;
}

/// The background the scripted career starts as: one that has to be
/// unlocked.
const scriptedBackground = 'journalist';

/// The first seed whose scripted career as [backgroundId] completes all
/// three tiers.
int completingSeed(ContentPack pack, {required String backgroundId}) {
  for (var seed = 1; seed <= 200; seed++) {
    final s = generateCareer(
      content: pack,
      seed: seed,
      backgroundId: backgroundId,
    );
    if (playScripted(pack, s).ending == Ending.completed) {
      return seed;
    }
  }
  fail('no completing seed');
}
