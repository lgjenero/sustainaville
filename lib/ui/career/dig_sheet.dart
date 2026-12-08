import 'package:flutter/material.dart';

import '../../sim/content/content.dart';
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import '../../sim/rules/dig.dart';
import 'greybox.dart';

/// Pick someone to dig on and what to spend; the odds are shown in words.
/// Pops with the chosen [Dig].
class DigSheet extends StatefulWidget {
  const DigSheet({
    required this.state,
    required this.content,
    required this.actions,
    super.key,
  });

  final CareerState state;
  final ContentPack content;

  /// Only the legal dig actions.
  final List<Dig> actions;

  @override
  State<DigSheet> createState() => _DigSheetState();
}

class _DigSheetState extends State<DigSheet> {
  String? _target;
  int? _spend;

  List<int> _spends(String id) => [
    for (final a in widget.actions)
      if (a.characterId == id) a.spend,
  ];

  @override
  Widget build(BuildContext context) {
    final s = widget.state;
    final c = widget.content;
    final targets = <String>[];
    for (final a in widget.actions) {
      if (!targets.contains(a.characterId)) targets.add(a.characterId);
    }
    final target = _target;
    final spend = _spend;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Dig for dirt', style: Theme.of(context).textTheme.titleLarge),
        Text(
          'Costs one action, plus what you spend. '
          'You have ${money(s.resources.money)}.',
        ),
        Section(
          title: 'On whom?',
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final id in targets)
                  ChoiceChip(
                    key: ValueKey('dig-$id'),
                    label: Text(nameWithRole(s, character(s, id))),
                    selected: id == target,
                    onSelected: (_) => setState(() {
                      _target = id;
                      final spends = _spends(id);
                      if (!spends.contains(_spend)) _spend = spends.first;
                    }),
                  ),
              ],
            ),
          ],
        ),
        if (target != null) ...[
          Section(
            title: 'Spend',
            children: [
              Wrap(
                spacing: 8,
                children: [
                  for (final x in _spends(target))
                    ChoiceChip(
                      label: Text(spendLabel(x)),
                      selected: x == spend,
                      onSelected: (_) => setState(() => _spend = x),
                    ),
                ],
              ),
              if (spend != null)
                Text(
                  'Chance: ${digChanceWords(digChance(s, c, target, spend))}',
                ),
            ],
          ),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton(
              onPressed: spend == null
                  ? null
                  : () =>
                        Navigator.of(context)
                            .pop(PlayerAction.dig(target, spend)),
              child: const Text('Start digging'),
            ),
          ),
        ],
      ],
    );
  }
}
