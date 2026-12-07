import 'package:flutter/material.dart';

import '../../sim/content/content.dart';
import '../../sim/content/tunables.dart';
import '../../sim/engine.dart';
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import 'greybox.dart';

/// The title card that opens each week.
class BriefingView extends StatelessWidget {
  const BriefingView({
    required this.state,
    required this.content,
    required this.onAction,
    super.key,
  });

  final CareerState state;
  final ContentPack content;
  final ValueChanged<PlayerAction> onAction;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final weeks = content.tunables.weeksFor(s.tier);
    final slot = s.week - 1 < s.billSchedule.length
        ? s.billSchedule[s.week - 1]
        : null;
    final tt = Theme.of(context).textTheme;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Week ${s.week} of $weeks', style: tt.headlineMedium),
            const SizedBox(height: 12),
            Text(switch (slot) {
              'player' => 'This week the council takes up one of your bills.',
              'rival' => 'This week your rival brings a bill to the council.',
              'crisisOrPlayer' =>
                'This week: your bill, unless the news '
                    'forces a crisis bill.',
              _ => 'A new council week.',
            }, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(
              weeks - s.week == 0
                  ? 'Election night follows this week.'
                  : '${weeks - s.week} more week(s) until the election.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            for (final a in legalActions(s, content).whereType<StartWeek>())
              FilledButton(
                onPressed: () => onAction(a),
                child: const Text('Start week'),
              ),
            const SizedBox(height: 8),
            Text(
              'Money ${money(s.resources.money)} · Opinion '
              '${s.resources.publicOpinion}% · Heat ${heatBand(s.resources.heat)}',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
