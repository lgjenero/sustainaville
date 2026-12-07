import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../game/ai_bootstrap.dart';
import '../../game/ai_status.dart';
import '../career/greybox.dart';

/// Shown in front of [child] while the model installs or loads: progress and
/// a way to play on with chips (remembered for the session). Goes on to
/// [child] by itself once the model is ready (or has failed), and stays
/// there.
class PreparingScreen extends ConsumerStatefulWidget {
  const PreparingScreen({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<PreparingScreen> createState() => _PreparingScreenState();
}

class _PreparingScreenState extends ConsumerState<PreparingScreen> {
  late bool _proceeded =
      ref.read(playWithoutTalkingProvider) ||
      !_preparing(ref.read(aiStatusProvider));

  static bool _preparing(AiStatus s) =>
      s == AiStatus.installing || s == AiStatus.loading;

  void _proceed() {
    if (!_proceeded) setState(() => _proceeded = true);
  }

  /// "Play without talking": remembered for the session.
  void _playWithoutTalking() {
    ref.read(playWithoutTalkingProvider.notifier).choose();
    _proceed();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(aiStatusProvider, (_, next) {
      if (!_preparing(next)) _proceed();
    });
    if (_proceeded) return widget.child;
    final status = ref.watch(aiStatusProvider);
    final progress = ref.watch(aiInstallProgressProvider);
    return Greybox(
      child: Scaffold(
        appBar: AppBar(title: const Text('Sustainaville')),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Preparing your town…',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    LinearProgressIndicator(
                      value: status == AiStatus.installing ? progress : null,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      status == AiStatus.installing
                          ? 'Unpacking the town (first launch only).'
                          : 'Waking the town up.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    OutlinedButton(
                      onPressed: _playWithoutTalking,
                      child: const Text('Play without talking'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
