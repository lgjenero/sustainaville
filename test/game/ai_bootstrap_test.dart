import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/ai/gemma_llm.dart';
import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/ai/llm_provider.dart';
import 'package:sustainaville/game/ai_bootstrap.dart';
import 'package:sustainaville/game/ai_status.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';

/// Records the bootstrap's calls and the status seen at each.
class _RecordingGemma extends GemmaLlm {
  _RecordingGemma(
    this.status, {
    this.failLoad = false,
    this.warmUp,
    this.onLoad,
  });
  final AiStatus Function() status;
  final bool failLoad;

  /// Runs during load (to look at the saved profile then).
  final Future<void> Function()? onLoad;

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
    await onLoad?.call();
    if (failLoad) throw StateError('GPU and CPU both failed');
  }

  @override
  Future<void> close() async => calls.add('close');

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
    c = _withStore(MemorySaveStore(), gemma);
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
    c = _withStore(MemorySaveStore(), gemma);

    await c.read(aiBootstrapProvider.future);

    expect(c.read(aiStatusProvider), AiStatus.failed);
    expect(gemma.calls, [
      'install installing',
      'load loading',
      'close',
    ], reason: 'given up: closed, so nothing stays in memory');
  });

  test('an unusable warm-up answer still leaves the model ready', () async {
    late final ProviderContainer c;
    final gemma = _RecordingGemma(
      () => c.read(aiStatusProvider),
      warmUp: () async => throw const LlmException('structured output failed'),
    );
    c = _withStore(MemorySaveStore(), gemma);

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
    c = _withStore(MemorySaveStore(), gemma);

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
    c = _withStore(MemorySaveStore(), gemma);

    c.read(aiBootstrapProvider);
    await tester.pump(aiLoadTimeout - const Duration(seconds: 1));
    expect(c.read(aiStatusProvider), AiStatus.loading);
    await tester.pump(const Duration(seconds: 2));
    expect(c.read(aiStatusProvider), AiStatus.failed);
  });
  test('a load in progress is saved until the model is ready', () async {
    final store = MemorySaveStore();
    final during = <bool>[];
    late final ProviderContainer c;
    final gemma = _RecordingGemma(
      () => c.read(aiStatusProvider),
      onLoad: () async => during.add(await _flagIn(store)),
    );
    c = _withStore(store, gemma);

    await c.read(aiBootstrapProvider.future);

    expect(during, [true], reason: 'set before install and load');
    expect(c.read(aiStatusProvider), AiStatus.ready);
    expect(await _flagIn(store), isFalse, reason: 'cleared once ready');
  });

  test('a caught load failure clears the saved flag', () async {
    final store = MemorySaveStore();
    late final ProviderContainer c;
    final gemma = _RecordingGemma(
      () => c.read(aiStatusProvider),
      failLoad: true,
    );
    c = _withStore(store, gemma);

    await c.read(aiBootstrapProvider.future);

    expect(c.read(aiStatusProvider), AiStatus.failed);
    expect(await _flagIn(store), isFalse);
  });

  test('after a crash mid-load, the next launch skips the model once, then '
      'the one after retries', () async {
    final store = MemorySaveStore();
    await SaveRepository(
      store,
    ).saveProfile(const Profile(modelLoadInProgress: true));

    late final ProviderContainer c;
    final gemma = _RecordingGemma(() => c.read(aiStatusProvider));
    c = _withStore(store, gemma);
    await c.read(aiBootstrapProvider.future);

    expect(gemma.calls, isNot(contains('load off')));
    expect(gemma.calls.where((call) => call.startsWith('load')), isEmpty);
    expect(c.read(aiStatusProvider), AiStatus.failed);
    expect(c.read(aiFailureReasonProvider), contains('off this session'));
    expect(await _flagIn(store), isFalse, reason: 'the next launch retries');

    late final ProviderContainer next;
    final again = _RecordingGemma(() => next.read(aiStatusProvider));
    next = _withStore(store, again);
    await next.read(aiBootstrapProvider.future);
    expect(next.read(aiStatusProvider), AiStatus.ready);
    expect(next.read(aiFailureReasonProvider), isNull);
  });

  testWidgets('an install that never finishes leaves the model failed', (
    tester,
  ) async {
    final gemma = _HangingLoadGemma(
      Completer<void>().future,
      installing: Completer<void>().future,
    );
    final c = _withStore(MemorySaveStore(), gemma);

    c.read(aiBootstrapProvider);
    await tester.pump(aiInstallTimeout - const Duration(seconds: 1));
    expect(c.read(aiStatusProvider), AiStatus.installing);
    await tester.pump(const Duration(seconds: 2));
    expect(c.read(aiStatusProvider), AiStatus.failed);
  });

  testWidgets('giving the model up closes it, so a late load is not kept', (
    tester,
  ) async {
    final gemma = _HangingLoadGemma(Completer<void>().future);
    final c = _withStore(MemorySaveStore(), gemma);

    c.read(aiBootstrapProvider);
    await tester.pump(aiLoadTimeout + const Duration(seconds: 1));
    expect(c.read(aiStatusProvider), AiStatus.failed);
    expect(gemma.closed, 1);
  });

  test('the model given up mid-session (engine failures) is closed', () async {
    late final ProviderContainer c;
    final gemma = _RecordingGemma(() => c.read(aiStatusProvider));
    c = _withStore(MemorySaveStore(), gemma);
    await c.read(aiBootstrapProvider.future);
    expect(gemma.calls, isNot(contains('close')));

    // As MeetingTurn's engine health does after two crashes in a row.
    c.read(aiStatusProvider.notifier).set(AiStatus.failed);
    await pumpEventQueue();
    expect(gemma.calls.where((call) => call == 'close'), hasLength(1));
  });
}

class _HangingLoadGemma extends GemmaLlm {
  _HangingLoadGemma(this.loading, {this.installing});
  final Future<void> loading;
  final Future<void>? installing;
  var closed = 0;

  @override
  Future<void> install({void Function(double progress)? onProgress}) async =>
      installing;

  @override
  Future<void> load() => loading;

  @override
  Future<void> close() async => closed++;
}

/// A container whose profile is saved in [store].
ProviderContainer _withStore(MemorySaveStore store, GemmaLlm gemma) {
  final c = ProviderContainer(
    overrides: [
      gemmaLlmProvider.overrideWith((ref) => gemma),
      saveRepositoryProvider.overrideWith(
        (ref) async => SaveRepository(store),
      ),
    ],
  );
  addTearDown(c.dispose);
  return c;
}

Future<bool> _flagIn(MemorySaveStore store) async =>
    (await SaveRepository(store).loadProfile()).modelLoadInProgress;
