import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../game/providers.dart';
import '../../sim/content/content.dart';
import '../../sim/rules/ending.dart';
import '../career/greybox.dart';
import '../gallery/endings_gallery_screen.dart';

/// How to unlock [e], from its trigger: "Cut a clause in the Regional
/// Assembly to unlock." For an ending trigger, the ending's hint.
String codexHint(CodexEntry e) {
  final trigger = e.trigger;
  if (trigger.startsWith(codexEndingTrigger)) {
    final name = trigger.substring(codexEndingTrigger.length);
    final title = EndingTitle.values.firstWhere((t) => t.name == name);
    return 'To unlock, end a career this way: ${endingHint(title)}';
  }
  final tier = e.triggerTier;
  final where = tier == null ? '' : ' in the ${seatName(tier)}';
  return '${codexTriggerHints[trigger]}$where to unlock.';
}

/// Every Codex entry, the ones this profile has unlocked first; the rest
/// show as "???" with a hint on how to unlock them.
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
      bool open(CodexEntry e) => profile.codexUnlocked.contains(e.id);
      final unlocked = content.codex.where(open).toList();
      final locked = content.codex.where((e) => !open(e)).toList();
      body = SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('${unlocked.length} of ${content.codex.length} unlocked'),
            for (final e in unlocked)
              Section(
                title: e.title,
                children: [
                  Text(e.body),
                  const SizedBox(height: 6),
                  const Text('Sources:'),
                  for (final src in e.sources) Text('• $src'),
                ],
              ),
            for (final e in locked)
              Section(title: '???', children: [Text(codexHint(e))]),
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
