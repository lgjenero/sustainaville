import 'package:flutter/material.dart';

import '../../sim/content/content.dart';
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import '../../sim/rules/score.dart';
import 'greybox.dart';

/// One screen of what changed this week and why.
class RecapView extends StatelessWidget {
  const RecapView({
    required this.state,
    required this.content,
    required this.actions,
    required this.onAction,
    super.key,
  });

  final CareerState state;
  final ContentPack content;
  final List<PlayerAction> actions;
  final ValueChanged<PlayerAction> onAction;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final c = content;
    final bill = s.currentBill;
    final passed = bill != null && s.passedBills.any((b) => b.id == bill.id);
    final lastWeek = s.week >= c.tunables.weeksTier1;
    final fixed = worldFixed(
      start: s.worldStart,
      now: s.world,
      target: s.worldTarget,
    );
    final happened = [
      for (final e in s.log)
        if (e.week == s.week) logText(e, s, c),
    ];
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Week ${s.week} recap',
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
              ],
            ),
          Section(
            title: 'This week',
            children: [
              if (happened.isEmpty) const Text('A quiet week.'),
              for (final line in happened) Text('• $line'),
            ],
          ),
          Section(
            title: 'Where things stand',
            children: [
              Text('World fixed: ${fixed.round()}%'),
              Text('Money: ${money(s.resources.money)}'),
              Text('Public opinion: ${s.resources.publicOpinion}%'),
              Text('Heat: ${heatBand(s.resources.heat)}'),
              if (s.scandals.isNotEmpty)
                Text('Scandals so far: ${s.scandals.length}'),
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
