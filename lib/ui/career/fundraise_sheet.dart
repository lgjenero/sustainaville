import 'package:flutter/material.dart';

import '../../sim/content/content.dart';
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import '../../sim/rules/actions.dart';
import 'greybox.dart';

/// Donors the player may still ask; pops with the chosen [Fundraise].
class FundraiseSheet extends StatelessWidget {
  const FundraiseSheet({
    required this.state,
    required this.content,
    required this.actions,
    super.key,
  });

  final CareerState state;
  final ContentPack content;

  /// Only the legal fundraise actions.
  final List<Fundraise> actions;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Fundraise', style: Theme.of(context).textTheme.titleLarge),
        const Text('Costs one action. Each donor gives once.'),
        for (final a in actions) _donor(context, a),
      ],
    );
  }

  Widget _donor(BuildContext context, Fundraise a) {
    final d = content.donor(a.donorId);
    final amount = donationAmount(state, content, d);
    final ch = state.characters.where((x) => x.donorId == d.id).firstOrNull;
    final terms = [
      'Gives ${money(amount)}',
      if (d.strings)
        'wants a favour back${d.demandTag == null ? '' : ' on ${d.demandTag}'}',
      if (d.dirty) 'dirty money: raises heat and leaves a trail',
      if (!d.strings && !d.dirty) 'no strings',
    ];
    return Section(
      title: ch == null
          ? content.archetype(d.archetypeId).title
          : '${ch.name}, ${content.archetype(d.archetypeId).title}',
      children: [
        Text(terms.join(' · ')),
        Align(
          alignment: Alignment.centerRight,
          child: FilledButton(
            onPressed: () => Navigator.of(context).pop(a),
            child: Text('Take ${money(amount)}'),
          ),
        ),
      ],
    );
  }
}
