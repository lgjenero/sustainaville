import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../game/providers.dart';
import '../../game/unlocks.dart';
import '../../sim/content/content.dart';
import '../../sim/rules/ending.dart';
import '../career/career_screen.dart';
import '../career/greybox.dart';
import '../preparing/preparing_screen.dart';

/// Who ended a career with [t], as an unlock condition names them.
String _whoEnded(EndingTitle t) => switch (t) {
  EndingTitle.cleanWin => 'a clean winner',
  EndingTitle.fixer => 'the Fixer',
  EndingTitle.kingmaker => 'the Kingmaker',
  EndingTitle.saint => 'the Saint',
  EndingTitle.survivor => 'the Survivor',
  EndingTitle.votedOut => 'someone voted out',
  EndingTitle.disgraced => 'someone disgraced',
};

/// What opens a locked background, in words: "Reach the Regional
/// Assembly", "End a career as the Fixer or the Kingmaker".
String unlockConditionText(BackgroundUnlock u) {
  final names = EndingTitle.values.asNameMap();
  return switch (u.kind) {
    'tier' => 'Reach the ${seatName(u.tier ?? 1)}',
    'title' =>
      'End a career as '
          '${u.titles.map((t) => names[t] == null ? t : _whoEnded(names[t]!)).join(' or ')}',
    _ => 'Keep playing',
  };
}

/// Pick a background and start a career. Every background is listed with
/// its perk and flaw; a locked one says what opens it.
class NewCareerScreen extends ConsumerStatefulWidget {
  const NewCareerScreen({super.key});

  @override
  ConsumerState<NewCareerScreen> createState() => _NewCareerScreenState();
}

class _NewCareerScreenState extends ConsumerState<NewCareerScreen> {
  bool _starting = false;

  Future<void> _start(String backgroundId) async {
    setState(() => _starting = true);
    try {
      await ref
          .read(careerProvider.notifier)
          .newCareer(backgroundId: backgroundId);
      if (!mounted) return;
      await Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => const PreparingScreen(child: CareerScreen()),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _starting = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not start: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = ref.watch(careerProvider).value;
    final content = ref.watch(contentPackProvider).value;
    final profile = ref.watch(profileProvider).value;
    final replaces = current != null && current.ending == null;
    final Widget body;
    if (content == null || profile == null) {
      body = const Center(child: CircularProgressIndicator());
    } else {
      body = SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Choose where you come from.'),
            for (final b in content.backgrounds)
              Section(
                key: ValueKey('background-${b.id}'),
                title: b.title,
                children: [
                  Text(b.blurb),
                  const SizedBox(height: 6),
                  Text('Perk: ${b.perk}'),
                  Text('Flaw: ${b.flaw}'),
                  const SizedBox(height: 8),
                  if (backgroundUnlocked(b, profile))
                    FilledButton(
                      onPressed: _starting ? null : () => _start(b.id),
                      child: Text('Start as ${b.title}'),
                    )
                  else
                    Text('Locked: ${unlockConditionText(b.unlock)}'),
                ],
              ),
            if (replaces)
              const Text('Starting a new career replaces the one in progress.'),
          ],
        ),
      );
    }
    return Greybox(
      child: Scaffold(
        appBar: AppBar(title: const Text('New career')),
        body: SafeArea(child: body),
      ),
    );
  }
}
