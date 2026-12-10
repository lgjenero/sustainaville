import 'package:flutter/material.dart';

import '../../sim/content/content.dart';
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import 'greybox.dart';
import 'hub_view.dart';
import 'site_picker.dart';

/// The current bill: clause cards, riders, projected impact and votes.
class BillSheet extends StatelessWidget {
  const BillSheet({
    required this.state,
    required this.content,
    this.onAction,
    this.atSite = false,
    super.key,
  });

  final CareerState state;
  final ContentPack content;

  /// Where a chosen site goes; null makes the sheet read-only.
  final ValueChanged<PlayerAction>? onAction;

  /// Opens scrolled to the site picker instead of the top.
  final bool atSite;

  @override
  Widget build(BuildContext context) {
    final bill = state.currentBill;
    final tt = Theme.of(context).textTheme;
    if (bill == null) return const Text('No bill on the table.');
    final picker = SitePicker(
      state: state,
      content: content,
      onAction: onAction,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(bill.title, style: tt.titleLarge),
        Text(
          '${sponsorText(bill.sponsor)} · public support ${bill.publicSupport}%',
        ),
        if (bill.whip == 'yes' || bill.whip == 'no')
          Text(
            'Whip: '
            '${bill.sponsor == 'crisis' ? 'both parties' : "the sponsor's party"}'
            ' told to vote ${bill.whip}.',
          ),
        const SizedBox(height: 8),
        for (final id in bill.clauseIds) ClauseCard(clause: content.clause(id)),
        for (final id in bill.riderClauseIds)
          ClauseCard(clause: content.clause(id), rider: true),
        if (atSite) _ScrolledTo(child: picker) else picker,
        Section(
          title: 'Projected impact if passed',
          children: [
            Text(
              effectsText(
                sumEffects(content, [
                  ...bill.clauseIds,
                  ...bill.riderClauseIds,
                ]),
              ),
            ),
          ],
        ),
        Section(
          title: 'Projected votes',
          children: [VoteBoard(state: state, content: content)],
        ),
      ],
    );
  }
}

/// Scrolls its scroll view to [child] when first shown.
class _ScrolledTo extends StatefulWidget {
  const _ScrolledTo({required this.child});

  final Widget child;

  @override
  State<_ScrolledTo> createState() => _ScrolledToState();
}

class _ScrolledToState extends State<_ScrolledTo> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) Scrollable.ensureVisible(context);
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// One clause: title, text, world effects and who it pleases or angers.
class ClauseCard extends StatelessWidget {
  const ClauseCard({required this.clause, this.rider = false, super.key});

  final ClauseDef clause;
  final bool rider;

  @override
  Widget build(BuildContext context) => Section(
    title: rider ? 'Rider (pork): ${clause.title}' : clause.title,
    children: [
      Text(clause.text),
      Text('Effect: ${effectsText(clause.effects)}'),
      if (clause.tags.isNotEmpty) Text('Agenda: ${tagsText(clause.tags)}'),
      if (clause.budgetCost != 0) Text('Costs ${money(clause.budgetCost)}'),
      if (clause.crisisTag != null)
        Text('Answers the ${clause.crisisTag} crisis'),
    ],
  );
}
