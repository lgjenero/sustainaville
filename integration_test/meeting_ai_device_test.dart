// On-device typed conversation: the real app with the real model. Starts a
// career, opens a meeting and types three things through the text field,
// printing how each was classified and what the character replied.
//
//   fvm flutter test integration_test/meeting_ai_device_test.dart -d macos
//
// Results are printed as `AI_TURN` lines.
// ignore_for_file: avoid_print
import 'dart:io';

import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sustainaville/dialogue/input_guard.dart';
import 'package:sustainaville/game/ai_status.dart';
import 'package:sustainaville/game/dialogue_store.dart';
import 'package:sustainaville/game/meeting_turn.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/main.dart' as app;
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/move_labels.dart';

const _utterances = [
  'What would it take to get your vote?',
  'I think this bill will clean up the river',
  'purple monkey dishwasher on a Tuesday',
  "you're useless",
];

Future<void> pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> waitUntil(
  WidgetTester tester,
  bool Function() done, {
  required Duration timeout,
  String? what,
}) async {
  final end = DateTime.now().add(timeout);
  while (!done()) {
    if (DateTime.now().isAfter(end)) fail('timed out waiting for $what');
    await tester.pump(const Duration(milliseconds: 100));
  }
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

  testWidgets('typed conversation with the on-device model', (tester) async {
    await app.main();
    await waitUntil(
      tester,
      () => has('New career'),
      timeout: const Duration(seconds: 30),
      what: 'the menu',
    );
    final c = ProviderScope.containerOf(
      tester.element(find.byType(MaterialApp).first),
    );
    final boot = Stopwatch()..start();
    await tap(tester, find.text('New career'));
    await tap(tester, find.text('Start as Activist'));

    // The preparing screen goes on by itself once the model is ready.
    var lastStatus = c.read(aiStatusProvider);
    print('AI_STATUS ${lastStatus.name} at ${boot.elapsed.inSeconds}s');
    await waitUntil(
      tester,
      () {
        final s = c.read(aiStatusProvider);
        if (s != lastStatus) {
          print('AI_STATUS ${s.name} at ${boot.elapsed.inSeconds}s');
          lastStatus = s;
        }
        return has('Start week');
      },
      timeout: const Duration(minutes: 15),
      what: 'the model',
    );
    expect(c.read(aiStatusProvider), AiStatus.ready);

    // Run-start flavour: the first two councillors' bios, re-voiced in the
    // background (each falls back to the hand-written bio when it fails).
    final cast = [
      for (final ch in c.read(careerProvider).requireValue!.characters)
        if (ch.role == 'councillor') ch,
    ].take(2).toList();
    final flavourClock = Stopwatch()..start();
    final bioEnd = DateTime.now().add(const Duration(seconds: 60));
    while (cast.any(
          (ch) => c.read(dialogueProvider).requireValue[bioKey(ch.id)] == null,
        ) &&
        DateTime.now().isBefore(bioEnd)) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    for (final ch in cast) {
      final stored = c.read(dialogueProvider).requireValue[bioKey(ch.id)];
      print(
        'AI_BIO ${ch.name} (${ch.archetypeId}) after '
        '${flavourClock.elapsed.inSeconds}s\n'
        '  hand-written: ${ch.bio}\n'
        '  re-voiced: ${stored ?? '(none stored: fell back)'}',
      );
    }

    await tap(tester, find.text('Start week'));
    final meet = find.byWidgetPredicate(
      (w) =>
          w.key is ValueKey<String> &&
          (w.key! as ValueKey<String>).value.startsWith('meet-'),
    );
    await tap(tester, meet);
    final field = find.byKey(const ValueKey('meeting-text'));
    await waitUntil(
      tester,
      () => field.evaluate().isNotEmpty,
      timeout: const Duration(seconds: 20),
      what: 'the text field',
    );

    final lifecycle = AppLifecycleListener(
      onStateChange: (s) => print('AI_LIFECYCLE ${s.name}'),
    );
    addTearDown(lifecycle.dispose);
    final turn = await c.read(meetingTurnProvider.future);
    final content = await c.read(contentPackProvider.future);
    Stopwatch? sinceSend;
    Duration? firstSentence;
    turn.sentences.listen((_) => firstSentence ??= sinceSend?.elapsed);

    for (final words in _utterances) {
      if (field.evaluate().isEmpty) {
        print('AI_TURN "$words" skipped: the meeting is over');
        continue;
      }
      final before = c.read(careerProvider).requireValue!;
      final meeting = before.meeting!;
      final index = meeting.transcript.length;
      firstSentence = null;
      sinceSend = Stopwatch()..start();
      // Into the field's controller: on a live device binding, enterText
      // only reaches the field the first time.
      tester.widget<TextField>(field).controller!.text = words;
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('meeting-send')));
      await tester.pump();
      await waitUntil(
        tester,
        () =>
            field.evaluate().isEmpty ||
            tester.widget<TextField>(field).enabled != false,
        timeout: const Duration(minutes: 3),
        what: 'the reply to "$words"',
      );
      if (field.evaluate().isEmpty) {
        // The meeting ended with this move: the field goes at once, while
        // the reply is still being written. Wait for it to be stored.
        final key = exchangeKey(meeting.ordinal, index);
        final end = DateTime.now().add(const Duration(seconds: 30));
        while (c.read(dialogueProvider).requireValue[key] == null &&
            DateTime.now().isBefore(end)) {
          await tester.pump(const Duration(milliseconds: 100));
        }
      }
      await pumpFor(tester, const Duration(milliseconds: 500));
      final took = sinceSend.elapsed;
      final after = c.read(careerProvider).requireValue!;
      final m = after.meeting ?? after.lastMeeting!;
      final rss = ProcessInfo.currentRss ~/ (1024 * 1024);
      if (m.ordinal == meeting.ordinal && m.transcript.length > index) {
        final ex = m.transcript[index];
        final key = exchangeKey(m.ordinal, index);
        final dialogue = c.read(dialogueProvider).requireValue;
        final ai = dialogue[key];
        print(
          'AI_TURN "$words"\n'
          '  move: ${ex.move} (${moveLabel(ex.move, before, content)})\n'
          '  reply (${ai == null ? 'hand-written' : 'AI'}): '
          '${dialogue.displayLine(ex, key)}\n'
          '  hand-written: ${ex.line}\n'
          '  changes: ${ex.deltas}; patience '
          '${meeting.patience} -> ${m.patience}\n'
          '  first sentence ${firstSentence?.inMilliseconds} ms, '
          'turn ${took.inMilliseconds} ms, RSS $rss MB',
        );
      } else {
        final suggestions = [
          for (var i = 0; i < 3; i++)
            for (final e
                in find
                    .descendant(
                      of: find.byKey(ValueKey('suggestion-$i')),
                      matching: find.byType(Text),
                    )
                    .evaluate())
              (e.widget as Text).data,
        ];
        print(
          'AI_TURN "$words"\n'
          '  nothing dispatched; did you mean: $suggestions; '
          'distress notice: ${has(distressHelpText)}; '
          'snackbar: ${[for (final e in find.descendant(of: find.byType(SnackBar), matching: find.byType(Text)).evaluate()) (e.widget as Text).data]}\n'
          '  turn ${took.inMilliseconds} ms, RSS $rss MB',
        );
      }
    }

    final finalState = c.read(careerProvider).requireValue!;
    expect(finalState.phase, isNot(WeekPhase.briefing));
    // Background music keeps a frame ticker alive; stop it before teardown.
    await FlameAudio.bgm.stop();
    FlameAudio.bgm.dispose();
    await pumpFor(tester, const Duration(milliseconds: 500));
  });
}
