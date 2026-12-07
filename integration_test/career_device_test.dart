// On-device playthrough: the real app, shipped content and real file saves.
// Run: fvm flutter test integration_test -d <device>
// ignore_for_file: avoid_print
// Screens are printed as base64 between SHOT markers so a host script can
// decode them; nothing is written inside the app sandbox.
import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sustainaville/game/ai_bootstrap.dart';
import 'package:sustainaville/main.dart' as app;
import 'package:sustainaville/ui/career/election_view.dart';
import 'package:sustainaville/ui/career/vote_view.dart';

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

  testWidgets('a real career plays to its ending on device', (tester) async {
    // The chip playthrough: the model stays off (no-model mode).
    await app.runGame(
      overrides: [aiBootstrapProvider.overrideWith((ref) async {})],
    );
    await waitFor(tester, find.text('New career'));
    await tap(tester, find.text('New career'));
    await waitFor(tester, find.text('Start as Activist'));
    await tap(tester, find.text('Start as Activist'));
    await waitFor(tester, find.text('Start week'));

    final meetButtons = find.byWidgetPredicate(
      (w) =>
          w.key is ValueKey<String> &&
          (w.key! as ValueKey<String>).value.startsWith('meet-'),
    );
    var shotHub = false, shotMeeting = false, electionShown = false;
    var meetingsThisWeek = 0;

    for (var step = 0; step < 200 && !has('Back to the menu'); step++) {
      if (has('Start week')) {
        await tap(tester, find.text('Start week'));
        meetingsThisWeek = 0;
      } else if (has('Back to the week')) {
        await tap(tester, find.text('Back to the week'));
      } else if (has('Leave')) {
        // In a meeting: one or two chips, then leave.
        for (final chip in ['What would it take?', 'Make the case']) {
          if (has(chip) && !has('Back to the week')) {
            await tap(tester, find.text(chip));
          }
        }
        if (!shotMeeting) {
          await shot(tester, 'meeting');
          shotMeeting = true;
        }
        if (has('Leave')) await tap(tester, find.text('Leave'));
      } else if (meetButtons.evaluate().isNotEmpty && meetingsThisWeek < 2) {
        if (!shotHub) {
          await shot(tester, 'hub');
          shotHub = true;
        }
        meetingsThisWeek++;
        await tap(tester, meetButtons.at(meetingsThisWeek % 4 == 0 ? 0 : 1));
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
      } else if (has('Count the votes')) {
        await tap(tester, find.text('Count the votes'));
        await pumpFor(tester, ElectionResultView.countUp * 1.5);
        expect(find.textContaining('Your share:'), findsOneWidget);
        await shot(tester, 'election');
        electionShown = true;
        await tap(tester, find.text('Continue'));
      } else {
        await pumpFor(tester, const Duration(seconds: 1));
      }
    }

    expect(find.text('Back to the menu'), findsOneWidget);
    await shot(tester, 'ending');
    expect(shotHub && shotMeeting, isTrue);
    debugPrint('DEVICE_RESULT electionShown=$electionShown');
    if (kDebugMode) debugPrint('DEVICE_RESULT done');
    // Background music keeps a frame ticker alive; stop it before teardown.
    await FlameAudio.bgm.stop();
    FlameAudio.bgm.dispose();
    await pumpFor(tester, const Duration(milliseconds: 500));
  });
}
