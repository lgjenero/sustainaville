/// Brings the on-device model up in the background: install, load, one
/// warm-up call. The game never waits on it; [AiStatus] tells the UI where
/// it is.
library;

import 'dart:async';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../ai/gemma_llm.dart';
import '../ai/llm_client.dart';
import '../ai/llm_provider.dart';
import 'ai_status.dart';
import 'profile.dart';
import 'providers.dart';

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

/// Longest wait for the first-launch copy of the model before giving it up.
const Duration aiInstallTimeout = Duration(minutes: 10);

/// Why talking is unavailable this session, when there is more to say than
/// that it failed; null otherwise.
@Riverpod(keepAlive: true)
class AiFailureReason extends _$AiFailureReason {
  @override
  String? build() => null;

  void set(String reason) => state = reason;
}

/// The player chose "Play without talking" this session: the preparing
/// screen is not shown again (Continue goes straight in); talking still
/// appears once the model is ready.
@Riverpod(keepAlive: true)
class PlayWithoutTalking extends _$PlayWithoutTalking {
  @override
  bool build() => false;

  void choose() => state = true;
}

/// How far the model's install has got, 0.0–1.0.
@Riverpod(keepAlive: true)
class AiInstallProgress extends _$AiInstallProgress {
  @override
  double build() => 0;

  void set(double progress) => state = progress;
}

/// Installs, loads and warms up the model once a session, driving
/// [aiStatusProvider]; any failure, or an install, load or warm-up past its
/// timeout, leaves it [AiStatus.failed] and the model closed (as does
/// giving it up later in the session), so a load that finishes late does
/// not stay in memory. Never throws. Started by the app after the menu
/// shows; tests override it or never read it, so they stay [AiStatus.off].
///
/// Crash-loop guard: [Profile.modelLoadInProgress] is saved before install
/// and cleared on ready or on a caught failure. Found set at launch, the
/// last load took the app down (out of memory, a native crash): this
/// session skips the model and clears the flag, so the next launch tries
/// once more.
@Riverpod(keepAlive: true)
Future<void> aiBootstrap(Ref ref) async {
  // Providers may not change other providers while they are being built.
  await Future<void>.value();
  final status = ref.read(aiStatusProvider.notifier);
  GemmaLlm? llm;
  // Whenever the model is given up (here or by a meeting turn's engine
  // health), its memory goes too.
  ref.listen(aiStatusProvider, (_, next) {
    if (next == AiStatus.failed) unawaited(llm?.close());
  });
  if (await _loadCrashedLastTime(ref)) {
    _report('The model load did not finish last launch; skipping it once');
    ref
        .read(aiFailureReasonProvider.notifier)
        .set(
          'Talking is off this session: the town could not start up last '
          'time. Chips still work.',
        );
    await _setLoadInProgress(ref, false);
    status.set(AiStatus.failed);
    return;
  }
  try {
    final model = ref.read(gemmaLlmProvider);
    llm = model;
    await _setLoadInProgress(ref, true);
    status.set(AiStatus.installing);
    await model
        .install(
          onProgress: (p) =>
              ref.read(aiInstallProgressProvider.notifier).set(p),
        )
        .timeout(aiInstallTimeout);
    status.set(AiStatus.loading);
    await model.load().timeout(aiLoadTimeout);
    try {
      await model.generate(warmUpRequest).timeout(aiWarmUpTimeout);
    } on LlmException catch (e) {
      // The model ran; only the shape of its answer was off.
      _report('Warm-up answer unusable: $e');
    }
    await _setLoadInProgress(ref, false);
    status.set(AiStatus.ready);
  } on Object catch (e, s) {
    _report('On-device model unavailable: $e', e, s);
    await _setLoadInProgress(ref, false);
    status.set(AiStatus.failed);
  }
}

/// Whether the saved profile says the last load never finished. An
/// unreadable profile counts as no.
Future<bool> _loadCrashedLastTime(Ref ref) async {
  try {
    return (await ref.read(profileProvider.future)).modelLoadInProgress;
  } on Object catch (e) {
    _report('Profile unreadable for the load guard: $e');
    return false;
  }
}

/// Saves the crash-loop flag. Never throws: the model loads either way.
Future<void> _setLoadInProgress(Ref ref, bool on) async {
  try {
    await ref.read(profileProvider.notifier).setModelLoadInProgress(on);
  } on Object catch (e) {
    _report('Saving the load guard failed: $e');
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
