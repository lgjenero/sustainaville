import 'package:flutter/material.dart';

import '../../sim/content/content.dart';
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import '../../sim/rules/actions.dart';
import 'greybox.dart';

/// Campaigns the player can afford; pops with the chosen [GoPublic].
class GoPublicSheet extends StatelessWidget {
  const GoPublicSheet({
    required this.state,
    required this.content,
    required this.actions,
    super.key,
  });

  final CareerState state;
  final ContentPack content;

  /// Only the legal go-public actions.
  final List<GoPublic> actions;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Go public', style: Theme.of(context).textTheme.titleLarge),
        Text('Costs one action. You have ${money(state.resources.money)}.'),
        for (final a in actions) _campaign(context, a),
      ],
    );
  }

  Widget _campaign(BuildContext context, GoPublic a) {
    final camp = content.campaign(a.campaignId);
    final gain = campaignGain(state, content, a.campaignId);
    final reduced = gain < camp.opinionDelta;
    return Section(
      title: camp.title,
      children: [
        Text(
          [
            'Costs ${money(camp.cost)}',
            if (camp.opinionDelta != 0)
              'public opinion ${signed(gain)}'
                  "${reduced ? " (they've heard it before)" : ''}",
            if (camp.billSupportDelta != 0)
              "support for this week's bill ${signed(camp.billSupportDelta)}",
          ].join(' · '),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: FilledButton(
            onPressed: () => Navigator.of(context).pop(a),
            child: Text('Run it'),
          ),
        ),
      ],
    );
  }
}
