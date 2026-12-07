import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../game/providers.dart';
import '../career/greybox.dart';

/// Every Codex entry; the ones this profile hasn't unlocked show as "???".
class CodexScreen extends ConsumerWidget {
  const CodexScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final content = ref.watch(contentPackProvider).value;
    final profile = ref.watch(profileProvider).value;
    final Widget body;
    if (content == null || profile == null) {
      body = const Center(child: CircularProgressIndicator());
    } else {
      body = SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              '${profile.codexUnlocked.length} of ${content.codex.length} '
              'unlocked',
            ),
            for (final e in content.codex)
              if (profile.codexUnlocked.contains(e.id))
                Section(
                  title: e.title,
                  children: [
                    Text(e.body),
                    const SizedBox(height: 6),
                    const Text('Sources:'),
                    for (final src in e.sources) Text('• $src'),
                  ],
                )
              else
                const Section(
                  title: '???',
                  children: [Text('Keep playing to unlock this entry.')],
                ),
          ],
        ),
      );
    }
    return Greybox(
      child: Scaffold(
        appBar: AppBar(title: const Text('Codex')),
        body: SafeArea(child: body),
      ),
    );
  }
}
