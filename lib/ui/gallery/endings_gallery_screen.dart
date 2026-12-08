import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../game/providers.dart';
import '../../sim/rules/ending.dart';
import '../career/greybox.dart';

/// How a finished career is remembered (`careerEndingTitle`): the one
/// name for each title, on the ending, in the gallery and in unlock
/// conditions.
String endingTitleText(EndingTitle t) => switch (t) {
  EndingTitle.cleanWin => 'A clean win',
  EndingTitle.fixer => 'The Fixer',
  EndingTitle.kingmaker => 'The Kingmaker',
  EndingTitle.saint => 'The Saint',
  EndingTitle.survivor => 'The Survivor',
  EndingTitle.votedOut => 'Voted out',
  EndingTitle.disgraced => 'Disgraced',
};

/// One line on a title the profile has reached.
String endingDescription(EndingTitle t) => switch (t) {
  EndingTitle.cleanWin =>
    'You fixed the world and kept your record clean. Nobody quite believes '
        'it.',
  EndingTitle.fixer =>
    'The world got fixed. How it got fixed stays out of the memoirs.',
  EndingTitle.kingmaker =>
    'You never fixed enough to win, but whoever runs the country next will '
        'call you first.',
  EndingTitle.saint =>
    'Your hands stayed clean all the way. The world needed a bit more.',
  EndingTitle.survivor =>
    'You made the deals and kept your seat, and still fell short.',
  EndingTitle.votedOut => 'The voters had the last word, and it was no.',
  EndingTitle.disgraced => 'The stories added up and you had to step down.',
};

/// What to aim for to reach a title the profile hasn't.
String endingHint(EndingTitle t) => switch (t) {
  EndingTitle.cleanWin =>
    'Finish the ${seatName(3)} with the world fixed and your hands clean.',
  EndingTitle.fixer =>
    'Finish the ${seatName(3)} with the world fixed, whatever it takes.',
  EndingTitle.kingmaker =>
    'Finish the ${seatName(3)} short of a win, with plenty of people still '
        'owing you favours.',
  EndingTitle.saint =>
    'Finish your career short of a win, with your record clean.',
  EndingTitle.survivor =>
    'Finish your career short of a win, with a few deals on your record.',
  EndingTitle.votedOut => 'Lose an election.',
  EndingTitle.disgraced =>
    'Let the stories about you pile up until you have to step down.',
};

/// "Reached once", "Reached 3 times".
String _reachedText(int n) => n == 1 ? 'Reached once' : 'Reached $n times';

/// Every ending title, the clean win first as the rarest. Titles this
/// profile hasn't reached show as "???" with a hint.
class EndingsGalleryScreen extends ConsumerWidget {
  const EndingsGalleryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider).value;
    final Widget body;
    if (profile == null) {
      body = const Center(child: CircularProgressIndicator());
    } else {
      int count(EndingTitle t) => profile.titlesReached[t.name] ?? 0;
      final reached = EndingTitle.values.where((t) => count(t) > 0).length;
      body = SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('$reached of ${EndingTitle.values.length} endings reached'),
            for (final t in EndingTitle.values)
              Section(
                key: ValueKey('ending-${t.name}'),
                title: count(t) > 0 ? endingTitleText(t) : '???',
                children: [
                  if (t == EndingTitle.cleanWin)
                    Text(
                      'The rarest ending',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  if (count(t) > 0) ...[
                    Text(endingDescription(t)),
                    Text(_reachedText(count(t))),
                  ] else
                    Text(endingHint(t)),
                ],
              ),
          ],
        ),
      );
    }
    return Greybox(
      child: Scaffold(
        appBar: AppBar(title: const Text('Endings')),
        body: SafeArea(child: body),
      ),
    );
  }
}
