import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/ai/gemma_llm.dart';
import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/ai/llm_provider.dart';
import 'package:sustainaville/game/ai_bootstrap.dart';
import 'package:sustainaville/game/ai_status.dart';

/// Records the bootstrap's calls and the status seen at each.
class _RecordingGemma extends GemmaLlm {
  _RecordingGemma(this.status, {this.failLoad = false, this.warmUp});
  final AiStatus Function() status;
  final bool failLoad;

  /// The warm-up call's answer, when not a plain one.
  final Future<String> Function()? warmUp;
  final calls = <String>[];

  @override
  Future<void> install({void Function(double progress)? onProgress}) async {
    calls.add('install ${status().name}');
    onProgress?.call(0.5);
    onProgress?.call(1);
  }

  @override
  Future<void> load() async {
    calls.add('load ${status().name}');
    if (failLoad) throw StateError('GPU and CPU both failed');
  }

  @override
  Future<String> generate(LlmRequest request) async {
    calls.add('generate ${status().name} t=${request.temperature}');
    return warmUp?.call() ?? '{"ok": "ok"}';
  }
}

void main() {
  test('bootstrap installs, loads, warms up, then is ready', () async {
    late final ProviderContainer c;
    final gemma = _RecordingGemma(() => c.read(aiStatusProvider));
    c = ProviderContainer(
      overrides: [gemmaLlmProvider.overrideWith((ref) => gemma)],
    );
    addTearDown(c.dispose);
    final progress = <double>[];
    c.listen(aiInstallProgressProvider, (_, p) => progress.add(p));

    expect(c.read(aiStatusProvider), AiStatus.off);
    await c.read(aiBootstrapProvider.future);

    expect(gemma.calls, [
      'install installing',
      'load loading',
      'generate loading t=0.0',
    ]);
    expect(progress, [0.5, 1.0]);
    expect(c.read(aiStatusProvider), AiStatus.ready);
  });

  test('a failed load leaves the model failed', () async {
    late final ProviderContainer c;
    final gemma = _RecordingGemma(
      () => c.read(aiStatusProvider),
      failLoad: true,
    );
    c = ProviderContainer(
      overrides: [gemmaLlmProvider.overrideWith((ref) => gemma)],
    );
    addTearDown(c.dispose);

    await c.read(aiBootstrapProvider.future);

    expect(c.read(aiStatusProvider), AiStatus.failed);
    expect(gemma.calls, ['install installing', 'load loading']);
  });

  test('an unusable warm-up answer still leaves the model ready', () async {
    late final ProviderContainer c;
    final gemma = _RecordingGemma(
      () => c.read(aiStatusProvider),
      warmUp: () async => throw const LlmException('structured output failed'),
    );
    c = ProviderContainer(
      overrides: [gemmaLlmProvider.overrideWith((ref) => gemma)],
    );
    addTearDown(c.dispose);

    await c.read(aiBootstrapProvider.future);

    expect(c.read(aiStatusProvider), AiStatus.ready);
  });

  testWidgets('a warm-up that never answers leaves the model failed', (
    tester,
  ) async {
    late final ProviderContainer c;
    final gemma = _RecordingGemma(
      () => c.read(aiStatusProvider),
      warmUp: () => Completer<String>().future,
    );
    c = ProviderContainer(
      overrides: [gemmaLlmProvider.overrideWith((ref) => gemma)],
    );
    addTearDown(c.dispose);

    c.read(aiBootstrapProvider);
    await tester.pump(aiWarmUpTimeout - const Duration(seconds: 1));
    expect(c.read(aiStatusProvider), AiStatus.loading);
    await tester.pump(const Duration(seconds: 2));
    expect(c.read(aiStatusProvider), AiStatus.failed);
  });

  testWidgets('a load that never finishes leaves the model failed', (
    tester,
  ) async {
    late final ProviderContainer c;
    final hang = Completer<void>();
    final gemma = _HangingLoadGemma(hang.future);
    c = ProviderContainer(
      overrides: [gemmaLlmProvider.overrideWith((ref) => gemma)],
    );
    addTearDown(c.dispose);

    c.read(aiBootstrapProvider);
    await tester.pump(aiLoadTimeout - const Duration(seconds: 1));
    expect(c.read(aiStatusProvider), AiStatus.loading);
    await tester.pump(const Duration(seconds: 2));
    expect(c.read(aiStatusProvider), AiStatus.failed);
  });
}

class _HangingLoadGemma extends GemmaLlm {
  _HangingLoadGemma(this.loading);
  final Future<void> loading;

  @override
  Future<void> install({void Function(double progress)? onProgress}) async {}

  @override
  Future<void> load() => loading;
}
