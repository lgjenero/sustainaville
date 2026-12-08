import 'package:flutter/material.dart';

import '../../sim/content/content.dart';
import 'greybox.dart';

/// The chief of staff's card for a system the player meets for the first
/// time: `intro_<system>` line 0.
String introCardText(ContentPack c, String system) =>
    c.lines.lines['intro_$system']![0];

/// The one-line reminder for a system already introduced: line 1.
String introReminderText(ContentPack c, String system) =>
    c.lines.lines['intro_$system']![1];

/// Shown at a briefing before the week starts: the cards of the systems
/// new to the player, from their chief of staff.
class IntroCard extends StatelessWidget {
  const IntroCard({
    required this.content,
    required this.chiefName,
    required this.systems,
    required this.onDone,
    super.key,
  });

  final ContentPack content;
  final String chiefName;

  /// Systems (`introSystems`) to introduce, in order.
  final List<String> systems;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('A word from $chiefName', style: tt.headlineSmall),
            Text('Your chief of staff', style: tt.bodySmall),
            const SizedBox(height: 8),
            for (final x in systems)
              Section(
                title: introTitle(x),
                children: [Text(introCardText(content, x))],
              ),
            const SizedBox(height: 8),
            FilledButton(onPressed: onDone, child: const Text('Got it')),
          ],
        ),
      ),
    );
  }
}

/// A system's name on its card.
String introTitle(String system) => switch (system) {
  'dig' => 'Digging',
  'journalist' => 'The press',
  'draft' => 'Drafting',
  'factions' => 'Lobby blocs',
  'whip' => 'The whip',
  'media' => 'Media owners',
  'debate' => 'The debate',
  _ => system,
};
