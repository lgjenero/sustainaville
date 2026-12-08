import 'package:flutter/material.dart';

import '../../game/dialogue_store.dart';
import '../../sim/content/content.dart';
import '../../sim/content/tunables.dart';
import '../../sim/engine.dart' show closingWeekEntries;
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import '../../sim/rules/actions.dart' show hostileBaronCount;
import '../../sim/rules/score.dart';
import 'greybox.dart';

/// One screen of what changed this week and why.
class RecapView extends StatelessWidget {
  const RecapView({
    required this.state,
    required this.content,
    required this.actions,
    required this.onAction,
    this.dialogue = const DialogueStore(),
    super.key,
  });

  final CareerState state;
  final ContentPack content;
  final List<PlayerAction> actions;
  final ValueChanged<PlayerAction> onAction;

  /// AI-written text of the career: the week's news, reworded once stored.
  final DialogueStore dialogue;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final c = content;
    final bill = s.currentBill;
    final passed = bill != null && s.passedBills.any((b) => b.id == bill.id);
    final lastWeek = s.week >= c.tunables.weeksFor(s.tier);
    final fixed = worldFixed(
      start: s.worldStart,
      now: s.world,
      target: s.worldTarget,
    );
    // The bill's own outcome has its section above.
    final happened = [
      for (final e in s.log)
        if (e.tier == s.tier &&
            e.week == s.week &&
            !(e.billId == bill?.id &&
                (e.kind == LogKind.billPassed || e.kind == LogKind.billFailed)))
          e,
    ];
    // Weekly drift and the rival's digging land as a week closes, after its
    // recap: last week's show here.
    final closing = closingWeekEntries(s, s.week - 1);
    final papers = [
      for (final e in closing)
        if (e.kind == LogKind.papersDrift) e,
    ];
    final rivalDug = [
      for (final e in closing)
        if (e.kind == LogKind.rivalDug) e,
    ];
    happened.insertAll(0, rivalDug);
    final hostile = hostileBaronCount(s, c);
    final eventId = s.currentEventId;
    final news = eventId == null ? null : c.event(eventId);
    final record = s.log
        .where(
          (e) =>
              e.billId == bill?.id &&
              (e.kind == LogKind.billPassed || e.kind == LogKind.billFailed),
        )
        .lastOrNull
        ?.data['opinionDelta'];
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '${weekLabel(s.tier, s.week)}: recap',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          if (bill != null)
            Section(
              title: passed ? '${bill.title} passed' : '${bill.title} failed',
              children: [
                Text(
                  passed
                      ? 'Applied to the town: ${effectsText(sumEffects(c, [...bill.clauseIds, ...bill.riderClauseIds]))}'
                      : 'Nothing in the bill takes effect.',
                ),
                if (record is int)
                  Text(
                    passed
                        ? 'Your bill passed — ${opinionText(record)}'
                        : 'Your bill failed — ${opinionText(record)}',
                  ),
              ],
            ),
          Section(
            title: 'This week',
            children: [
              if (news != null) ...[
                Text(
                  'In the news: ${news.title}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(dialogue.newsOf(s.week, news, tier: s.tier)),
              ],
              if (happened.isEmpty && news == null) const Text('A quiet week.'),
              for (final e in happened) LogLine(entry: e, state: s, content: c),
            ],
          ),
          if (papers.isNotEmpty || hostile > 0)
            Section(
              title: 'The papers',
              children: [
                for (final e in papers) LogLine(entry: e, state: s, content: c),
                if (hostile > 0)
                  Text(
                    hostile == 1
                        ? 'One media owner is against you: their papers '
                              'drag your opinion down each week.'
                        : '$hostile media owners are against you: their '
                              'papers drag your opinion down each week.',
                  ),
              ],
            ),
          Section(
            title: 'Where things stand',
            children: [
              Text('World fixed: ${fixed.round()}%'),
              Text('Money: ${money(s.resources.money)}'),
              Text('Public opinion: ${s.resources.publicOpinion}%'),
              Text('Heat: ${heatBand(s.resources.heat)}'),
              if (s.playerScandals.isNotEmpty)
                Text('Scandals so far: ${s.playerScandals.length}'),
              if (s.tier >= 3)
                if (partyTitle(c, s.playerPartyId) case final party?)
                  Text(
                    s.partyEndorsed
                        ? '$party endorses you'
                        : '$party no longer endorses you',
                  ),
            ],
          ),
          const SizedBox(height: 8),
          for (final a in actions.whereType<NextWeek>())
            FilledButton(
              onPressed: () => onAction(a),
              child: Text(lastWeek ? 'On to election night' : 'Next week'),
            ),
        ],
      ),
    );
  }
}
