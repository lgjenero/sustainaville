import 'dart:io';

import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/ai_bootstrap.dart';
import 'package:sustainaville/main.dart';

/// Bgm player with no platform behind it (the real one waits on native events).
class _SilentPlayer extends AudioPlayer {
  @override
  Future<void> release() async {}
  @override
  Future<void> setReleaseMode(ReleaseMode releaseMode) async {}
  @override
  Future<void> setVolume(double volume) async {}
  @override
  Future<void> setSource(Source source) async {}
  @override
  Future<void> resume() async {}
  @override
  Future<void> stop() async {}
  @override
  Future<void> pause() async {}
  @override
  Future<void> dispose() async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    final tmp = Directory.systemTemp.path;
    // Stub the platform plugins the splash/menu audio touches.
    messenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (_) async => tmp,
    );
    for (final name in [
      'xyz.luan/audioplayers',
      'xyz.luan/audioplayers.global',
      'xyz.luan/audioplayers.global/events',
    ]) {
      messenger.setMockMethodCallHandler(
        MethodChannel(name),
        (_) async => null,
      );
    }
  });

  testWidgets('app boots to the title menu without Firebase', (tester) async {
    // Each audio player opens its own event channel, whose name is dynamic
    // and so cannot be mocked up front; drop just those reports.
    final onError = FlutterError.onError;
    addTearDown(() => FlutterError.onError = onError);
    FlutterError.onError = (details) {
      if (details.exception is MissingPluginException &&
          '${details.exception}'.contains('audioplayers')) {
        return;
      }
      onError?.call(details);
    };

    FlameAudio.bgm.audioPlayer = _SilentPlayer();
    // The model stays off: no install or load in a widget test.
    await tester.pumpWidget(
      App(overrides: [aiBootstrapProvider.overrideWith((ref) async {})]),
    );
    // Audio preloading uses real I/O, which fake async cannot advance, so
    // alternate real waits with frame pumps until the splash hands over.
    for (var i = 0; i < 20 && find.text('New career').evaluate().isEmpty; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 250)),
      );
      await tester.pump(const Duration(milliseconds: 600));
    }

    expect(find.text('New career'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });
}
