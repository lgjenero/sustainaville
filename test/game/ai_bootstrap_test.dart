import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/ai/gemma_llm.dart';
import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/ai/llm_provider.dart';
import 'package:sustainaville/game/ai_bootstrap.dart';
import 'package:sustainaville/game/ai_status.dart';

/// Records the bootstrap's calls and the status seen at each.
class _RecordingGemma extends GemmaLlm {
  _RecordingGemma(this.status, {this.failLoad = false});
  final AiStatus Function() status;
  final bool failLoad;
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
    return '{"ok": "ok"}';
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
}
