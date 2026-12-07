import 'package:flutter/material.dart';

import '../../sim/content/content.dart';
import '../../sim/model/career.dart';
import 'greybox.dart';

/// Log kinds that count as deals: the trades and risks the player took.
const _deals = {
  LogKind.riderAdded,
  LogKind.clauseCut,
  LogKind.favourPromised,
  LogKind.favourCalledIn,
  LogKind.favourBroken,
  LogKind.moneyOffered,
  LogKind.moneyRefused,
  LogKind.donorStrings,
  LogKind.dirtyDonation,
};

/// Career recap: the ending, the score, the deals that mattered and the
/// Codex entries this career unlocked.
class EndingView extends StatelessWidget {
  const EndingView({required this.state, required this.content, super.key});

  final CareerState state;
  final ContentPack content;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final c = content;
    final tt = Theme.of(context).textTheme;
    final ending = s.ending;
    final deals = [
      for (final e in s.log)
        if (_deals.contains(e.kind)) e,
    ];
    final stories = [
      for (final e in s.log)
        if (e.kind == LogKind.scandalPublished) e,
    ];
    final codex = [
      for (final id in s.codexUnlocked)
        if (c.codex.any((x) => x.id == id)) c.codexEntry(id),
    ];
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            ending == null ? 'Career over' : endingTitle(ending),
            style: tt.headlineMedium,
          ),
          Text(switch (ending) {
            Ending.promoted =>
              'The town re-elected you. The region is next (coming later).',
            Ending.votedOut => 'The town chose someone else this time.',
            Ending.disgraced =>
              'The stories added up and you had to step down.',
            Ending.completed => 'The country re-elected you. Career complete.',
            null => '',
          }),
          if (stories.isNotEmpty)
            Section(
              title: ending == Ending.disgraced
                  ? 'The stories that added up'
                  : 'Stories the Courier ran',
              children: [
                for (final e in stories)
                  LogLine(
                    entry: e,
                    state: s,
                    content: c,
                    prefix: 'Week ${e.week}: ',
                  ),
              ],
            ),
          Section(
            title: 'World fixed: ${(s.finalScore ?? 0).round()}%',
            children: [
              Text(
                '${s.passedBills.length} bill(s) passed, '
                '${s.failedBills.length} failed.',
              ),
              for (final b in s.passedBills) Text('• ${b.title}'),
            ],
          ),
          Section(
            title: 'Deals that mattered',
            children: [
              if (deals.isEmpty) const Text('You played it straight.'),
              for (final e in deals)
                Text('Week ${e.week}: ${logText(e, s, c)}'),
            ],
          ),
          Section(
            title: 'Codex unlocked',
            children: [
              if (codex.isEmpty) const Text('Nothing new this time.'),
              for (final e in codex) ...[
                Text(e.title, style: tt.titleSmall),
                Text(e.body),
                const SizedBox(height: 6),
              ],
            ],
          ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: () =>
                Navigator.of(context).popUntil((route) => route.isFirst),
            child: const Text('Back to the menu'),
          ),
        ],
      ),
    );
  }
}
