import 'package:flutter/material.dart';

import '../../sim/content/content.dart';
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import '../../sim/rules/actions.dart';
import '../../sim/rules/dig.dart';
import 'greybox.dart';

/// Campaigns the player can afford; pops with the chosen [GoPublic].
class GoPublicSheet extends StatelessWidget {
  const GoPublicSheet({
    required this.state,
    required this.content,
    required this.actions,
    this.leaks = const [],
    super.key,
  });

  final CareerState state;
  final ContentPack content;

  /// Only the legal go-public actions.
  final List<GoPublic> actions;

  /// Only the legal leaks: secrets the player knows and could publish.
  final List<Leak> leaks;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Go public', style: Theme.of(context).textTheme.titleLarge),
        Text('Costs one action. You have ${money(state.resources.money)}.'),
        for (final a in actions) _campaign(context, a),
        for (final a in leaks) _leak(context, a),
      ],
    );
  }

  Widget _leak(BuildContext context, Leak a) {
    final ch = character(state, a.characterId);
    return Section(
      title: "Leak ${ch.name}'s secret",
      children: [
        Text(content.secret(ch.secretId!).text),
        const Text('The press runs it, and their trust in you falls.'),
        if (betraysBury(state, ch.id))
          const Text(
            'You promised to bury it: they will stop owing you, and trust '
            'you far less.',
          ),
        if (ch.id == state.rivalId)
          const Text('If it is bad enough, your rival is finished.'),
        Align(
          alignment: Alignment.centerRight,
          child: FilledButton(
            key: ValueKey('leak-${ch.id}'),
            onPressed: () => Navigator.of(context).pop(a),
            child: const Text('Leak it'),
          ),
        ),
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
