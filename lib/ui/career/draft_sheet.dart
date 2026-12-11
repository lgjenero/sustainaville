import 'package:flutter/material.dart';

import '../../sim/content/content.dart';
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import '../../sim/rules/budget.dart' show usesPot;
import '../../sim/rules/draft.dart';
import '../../sim/rules/places.dart';
import 'funder_picker.dart';
import 'greybox.dart';
import 'hub_view.dart';

/// Rewrite the player's own bill: toggle clauses from its pool, see the
/// impact and the votes as they would stand, then commit. Pops with the
/// [Draft].
class DraftSheet extends StatefulWidget {
  const DraftSheet({required this.state, required this.content, super.key});

  final CareerState state;
  final ContentPack content;

  @override
  State<DraftSheet> createState() => _DraftSheetState();
}

class _DraftSheetState extends State<DraftSheet> {
  late final Set<String> _chosen = {...widget.state.currentBill!.clauseIds};

  @override
  Widget build(BuildContext context) {
    final s = widget.state;
    final c = widget.content;
    final bill = s.currentBill!;
    final template = c.bill(bill.templateId);
    final pool = draftable(s, c);
    // In pool order, so the same set always reads the same.
    final ids = [
      for (final id in pool)
        if (_chosen.contains(id)) id,
    ];
    final valid = validDraft(s, c, ids);
    // The bill as it would stand: exactly what committing does.
    final after = draft(s, c, ids);
    final public = usesPot(s, bill);
    final cost = c.tunables.draftActionCost;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Draft: ${bill.title}',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        Text(
          'Pick ${template.minClauses} to ${template.maxClauses} clauses; '
          '${ids.length} chosen. Riders stay. '
          'Costs $cost action${cost == 1 ? '' : 's'}.',
        ),
        for (final id in pool)
          CheckboxListTile(
            key: ValueKey('draft-$id'),
            value: _chosen.contains(id),
            title: Text(c.clause(id).title),
            subtitle: Text(
              effectsText(c.clause(id).effects) +
                  (public && c.clause(id).budgetCost != 0
                      ? ' · ${publicCostText(c.clause(id).budgetCost)}'
                      : '') +
                  (!_chosen.contains(id) &&
                          !allowsOneSite(s, c, [..._chosen, id])
                      ? ' · A bill can send only one thing to a place'
                      : ''),
            ),
            // At most one sited clause: a second is greyed out until the
            // first is cut.
            onChanged:
                !_chosen.contains(id) && !allowsOneSite(s, c, [..._chosen, id])
                ? null
                : (on) => setState(() {
                    if (on ?? false) {
                      _chosen.add(id);
                    } else {
                      _chosen.remove(id);
                    }
                  }),
          ),
        if (public)
          Section(
            title: 'What it would cost',
            children: [BudgetLine(state: after, content: c)],
          ),
        Section(
          title: 'Projected impact if passed',
          children: [
            Text(effectsText(sumEffects(c, [...ids, ...bill.riderClauseIds]))),
          ],
        ),
        if (ids.isNotEmpty)
          Section(
            title: 'Votes as they would stand',
            children: [VoteBoard(state: after, content: c)],
          ),
        Align(
          alignment: Alignment.centerRight,
          child: FilledButton(
            onPressed: valid
                ? () => Navigator.of(context).pop(PlayerAction.draft(ids))
                : null,
            child: const Text('Commit the draft'),
          ),
        ),
      ],
    );
  }
}
