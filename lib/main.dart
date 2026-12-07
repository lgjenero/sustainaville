import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:sustainaville/ai/gemma_llm.dart';
import 'package:sustainaville/listen/audio_session.dart';
import 'package:sustainaville/ui/screens/splash/splash.dart';
import 'package:sustainaville/ui/settings/licenses.dart';
import 'package:sustainaville/utils/constants/colors.dart';

Future<void> main() => runGame();

/// Starts the game with [overrides] (device tests turn the model off here).
Future<void> runGame({List<Override> overrides = const []}) async {
  WidgetsFlutterBinding.ensureInitialized();
  registerGameLicenses();
  try {
    await GemmaLlm.initializeEngine();
  } on Object catch (e, s) {
    // The game runs without the model; nothing here may stop it starting.
    log('On-device model engine failed to initialise', error: e, stackTrace: s);
  }
  // Music, voices and the mic share one audio session: playback (mixed with
  // other apps) from launch; record-capable only from the first mic hold,
  // since mic permission is requested only on the first mic tap.
  await configureAudioSession();
  await _lockPhonesToPortrait();
  runApp(App(overrides: overrides));
}

/// iPhones play in portrait; iPads and Macs may rotate freely.
Future<void> _lockPhonesToPortrait() async {
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.iOS) return;
  final view = WidgetsBinding.instance.platformDispatcher.views.first;
  final size = view.physicalSize / view.devicePixelRatio;
  if (size.shortestSide < 600) {
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  }
}

class App extends StatelessWidget {
  const App({this.overrides = const [], super.key});

  final List<Override> overrides;

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        title: 'Sustainaville: A Democracy Story',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.gameBackground,
          ),
          useMaterial3: true,
          fontFamily: 'VT323',
          textTheme: const TextTheme(
            bodySmall: TextStyle(fontSize: 24, color: AppColors.gameForeground),
            bodyMedium: TextStyle(
              fontSize: 32,
              color: AppColors.gameForeground,
            ),
            bodyLarge: TextStyle(fontSize: 48, color: AppColors.gameForeground),
          ),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
