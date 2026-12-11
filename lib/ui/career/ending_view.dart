import 'package:flutter/material.dart';

import '../../game/profile.dart';
import '../../game/unlocks.dart';
import '../../sim/content/content.dart';
import '../../sim/model/career.dart';
import '../../sim/rules/budget.dart' show whoPaidForIt;
import '../../sim/rules/ending.dart';
import '../../sim/rules/places.dart';
import '../gallery/endings_gallery_screen.dart';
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
  LogKind.corporateDeal,
  LogKind.secretLeaked,
  LogKind.threatened,
  LogKind.secretBuried,
  LogKind.dirtFed,
  LogKind.paidJournalist,
  LogKind.defiedWhip,
};

/// Career recap: the ending, the score, the deals that mattered and the
/// Codex entries this career unlocked. Given the profile from before the
/// ending and after it, it also marks a title reached for the first time
/// and the backgrounds this ending unlocked.
class EndingView extends StatelessWidget {
  const EndingView({
    required this.state,
    required this.content,
    this.profileBefore,
    this.profileAfter,
    super.key,
  });

  final CareerState state;
  final ContentPack content;

  /// The profile just before this career ended; null when unknown (the
  /// ending was saved in an earlier session), and then nothing is marked.
  final Profile? profileBefore;

  /// The profile with this ending recorded.
  final Profile? profileAfter;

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
    final livesWith = whoLivesWithIt(s);
    final paid = whoPaidForIt(s);
    final title = careerEndingTitle(s, c);
    final before = profileBefore;
    final after = profileAfter;
    final compared = before != null && after != null;
    final newTitle =
        compared &&
        title != null &&
        (before.titlesReached[title.name] ?? 0) == 0 &&
        (after.titlesReached[title.name] ?? 0) > 0;
    final unlocked = compared
        ? newlyUnlocked(before, after, c)
        : const <BackgroundDef>[];
    // Each tier's score: those won and left, then the one the career ended
    // at.
    final scores = [
      for (final (i, x) in s.tierScores.indexed) (tier: i + 1, score: x),
      if (s.finalScore case final last? when s.tierScores.length < s.tier)
        (tier: s.tier, score: last),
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
            title == null ? 'Career over' : endingTitleText(title),
            style: tt.headlineMedium,
          ),
          if (newTitle) Text('New: ${endingTitleText(title)}'),
          for (final b in unlocked) Text('Unlocked: ${b.title}'),
          Text(switch (ending) {
            Ending.promoted => 'The town re-elected you.',
            Ending.votedOut =>
              'The voters chose someone else at the ${seatName(s.tier)}.',
            Ending.disgraced =>
              'The stories added up and you had to step down from the '
                  '${seatName(s.tier)}.',
            Ending.completed => 'The country re-elected you. Career complete.',
            null => '',
          }),
          if (title == EndingTitle.kingmaker)
            Text(
              'You never fixed enough to win, but ${favoursHeld(s)} people '
              'still owe you a favour. Whoever runs the country next will '
              'have to call you first.',
            ),
          Section(
            title: 'World fixed: ${(s.finalScore ?? 0).round()}%',
            children: [
              for (final x in scores)
                Text('${seatName(x.tier)}: ${x.score.round()}% fixed'),
            ],
          ),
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
                    prefix: '${weekLabel(e.tier, e.week)}: ',
                  ),
              ],
            ),
          Section(
            title: 'Bills',
            children: [
              Text(
                '${s.passedBills.length} bill(s) passed, '
                '${s.failedBills.length} failed.',
              ),
              for (final b in s.passedBills) Text('• ${b.title}'),
            ],
          ),
          if (livesWith.isNotEmpty)
            Section(
              title: 'Who lives with it',
              children: [for (final e in livesWith) Text(livesWithText(e, c))],
            ),
          if (paid.isNotEmpty)
            Section(
              title: 'Who paid for it',
              children: [for (final e in paid) Text(logText(e, s, c))],
            ),
          Section(
            title: 'Deals that mattered',
            children: [
              if (deals.isEmpty) const Text('You played it straight.'),
              for (final e in deals)
                Text('${weekLabel(e.tier, e.week)}: ${logText(e, s, c)}'),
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
