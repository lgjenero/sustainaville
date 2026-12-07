/// Brings the on-device model up in the background: install, load, one
/// warm-up call. The game never waits on it; [AiStatus] tells the UI where
/// it is.
library;

import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../ai/llm_client.dart';
import '../ai/llm_provider.dart';
import 'ai_status.dart';

part 'ai_bootstrap.g.dart';

/// A tiny fixed classifier-shaped call: the first call after load is the
/// slow one, so it is spent here rather than on the player's first words.
final LlmRequest warmUpRequest = LlmRequest(
  system: 'Answer in JSON.',
  prompt: 'Say ok.',
  jsonSchema: objectSchema({
    'ok': {'type': 'string'},
  }),
  temperature: 0,
  maxOutputTokens: 60,
);

/// Longest wait for the model to load before giving it up.
const Duration aiLoadTimeout = Duration(seconds: 180);

/// Longest wait for the warm-up answer before giving the model up. The
/// first call after load is the slowest, and slower still on a phone at the
/// memory floor than on the Mac it was measured on.
const Duration aiWarmUpTimeout = Duration(seconds: 60);

/// How far the model's install has got, 0.0–1.0.
@Riverpod(keepAlive: true)
class AiInstallProgress extends _$AiInstallProgress {
  @override
  double build() => 0;

  void set(double progress) => state = progress;
}

/// Installs, loads and warms up the model once a session, driving
/// [aiStatusProvider]; any failure, or a load or warm-up past its timeout,
/// leaves it [AiStatus.failed]. Never
/// throws. Started by the app after the menu shows; tests override it or
/// never read it, so they stay [AiStatus.off].
@Riverpod(keepAlive: true)
Future<void> aiBootstrap(Ref ref) async {
  // Providers may not change other providers while they are being built.
  await Future<void>.value();
  final status = ref.read(aiStatusProvider.notifier);
  try {
    final llm = ref.read(gemmaLlmProvider);
    status.set(AiStatus.installing);
    await llm.install(
      onProgress: (p) => ref.read(aiInstallProgressProvider.notifier).set(p),
    );
    status.set(AiStatus.loading);
    await llm.load().timeout(aiLoadTimeout);
    try {
      await llm.generate(warmUpRequest).timeout(aiWarmUpTimeout);
    } on LlmException catch (e) {
      // The model ran; only the shape of its answer was off.
      _report('Warm-up answer unusable: $e');
    }
    status.set(AiStatus.ready);
  } on Object catch (e, s) {
    _report('On-device model unavailable: $e', e, s);
    status.set(AiStatus.failed);
  }
}

void _report(String message, [Object? error, StackTrace? stack]) {
  log(message, error: error, stackTrace: stack, name: 'ai');
  if (kDebugMode) debugPrint('[ai] $message');
}

/// Whether the player has been told this session that talking is
/// unavailable (told once).
@Riverpod(keepAlive: true)
class AiFailureNoticed extends _$AiFailureNoticed {
  @override
  bool build() => false;

  void mark() => state = true;
}
