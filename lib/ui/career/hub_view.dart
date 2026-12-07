import 'package:flutter/material.dart';

import '../../game/dialogue_store.dart';
import '../../sim/content/content.dart';
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import '../../sim/model/world.dart';
import '../../sim/rules/lean.dart';
import '../../sim/rules/score.dart';
import 'bill_sheet.dart';
import 'fundraise_sheet.dart';
import 'go_public_sheet.dart';
import 'greybox.dart';

/// The week's action hub: news, world, resources, vote board and actions.
class HubView extends StatelessWidget {
  const HubView({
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

  /// AI-written text of the career: shown where stored.
  final DialogueStore dialogue;

  Future<void> _pick(
    BuildContext context,
    Widget Function(BuildContext) sheet,
  ) async {
    final a = await showGreyboxSheet<PlayerAction>(context, sheet);
    if (a != null) onAction(a);
  }

  @override
  Widget build(BuildContext context) {
    final s = state;
    final c = content;
    final fundraise = actions.whereType<Fundraise>().toList();
    final goPublic = actions.whereType<GoPublic>().toList();
    final toVote = actions.whereType<ToVote>();

    final left = <Widget>[
      _NewsCard(state: s, content: c, dialogue: dialogue),
      _BillCard(state: s, content: c),
      _WorldCard(state: s),
      _ResourcesCard(state: s),
    ];
    final right = <Widget>[
      Section(
        title: 'Vote count',
        children: [
          VoteBoard(state: s, content: c, actions: actions, onAction: onAction),
        ],
      ),
      Section(
        title: 'Actions left: ${s.actionsLeft}',
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (fundraise.isNotEmpty)
                OutlinedButton(
                  onPressed: () => _pick(
                    context,
                    (_) => FundraiseSheet(
                      state: s,
                      content: c,
                      actions: fundraise,
                    ),
                  ),
                  child: const Text('Fundraise'),
                ),
              if (goPublic.isNotEmpty)
                OutlinedButton(
                  onPressed: () => _pick(
                    context,
                    (_) =>
                        GoPublicSheet(state: s, content: c, actions: goPublic),
                  ),
                  child: const Text('Go public'),
                ),
              for (final a in toVote)
                FilledButton(
                  onPressed: () => onAction(a),
                  child: const Text('Go to the vote'),
                ),
            ],
          ),
          if (s.actionsLeft == 0)
            const Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text('No actions left this week.'),
            ),
        ],
      ),
    ];

    return LayoutBuilder(
      builder: (context, box) {
        if (box.maxWidth >= 900) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _column(left)),
              Expanded(child: _column(right)),
            ],
          );
        }
        return _column([...left.take(2), ...right, ...left.skip(2)]);
      },
    );
  }

  Widget _column(List<Widget> children) => SingleChildScrollView(
    padding: const EdgeInsets.all(12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    ),
  );
}

/// Every council member's lean, with a Meet button where meeting is legal.
class VoteBoard extends StatelessWidget {
  const VoteBoard({
    required this.state,
    required this.content,
    this.actions = const [],
    this.onAction,
    super.key,
  });

  final CareerState state;
  final ContentPack content;
  final List<PlayerAction> actions;
  final ValueChanged<PlayerAction>? onAction;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final meets = {for (final a in actions.whereType<Meet>()) a.characterId: a};
    var likely = 0;
    final rows = <Widget>[];
    for (final ch in council(s)) {
      if (ch.id == s.playerId) continue;
      final known = visibleStep(s, content, ch.id);
      final estimate = estimatedStep(s, content, ch.id);
      if (leansYes(known ?? estimate)) likely++;
      final meet = meets[ch.id];
      rows.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(nameWithRole(s, ch)),
                    Text(
                      content.archetype(ch.archetypeId).title,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    LeanLabel(known: known, estimate: estimate),
                  ],
                ),
              ),
              if (meet != null && onAction != null) ...[
                const SizedBox(width: 8),
                OutlinedButton(
                  key: ValueKey('meet-${ch.id}'),
                  onPressed: () => onAction!(meet),
                  child: const Text('Meet'),
                ),
              ],
            ],
          ),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...rows,
        const Divider(),
        Text(
          'Likely yes: $likely of ${rows.length}, plus your vote. '
          'Three votes pass a bill.',
        ),
      ],
    );
  }
}

class _NewsCard extends StatelessWidget {
  const _NewsCard({
    required this.state,
    required this.content,
    required this.dialogue,
  });
  final CareerState state;
  final ContentPack content;
  final DialogueStore dialogue;

  @override
  Widget build(BuildContext context) {
    final id = state.currentEventId;
    if (id == null) return const SizedBox.shrink();
    final e = content.event(id);
    return Section(
      title: 'News: ${e.title}',
      children: [
        Text(dialogue.newsOf(state.week, e, tier: state.tier)),
        if (e.statEffects.isNotEmpty) Text(effectsText(e.statEffects)),
        if (e.opinionDelta != 0)
          Text('Public opinion ${signed(e.opinionDelta)}'),
        if (state.crisisTag != null)
          Text(
            'Crisis: ${state.crisisTag}. Clauses that answer it win extra '
            'support this week.',
          ),
      ],
    );
  }
}

class _BillCard extends StatelessWidget {
  const _BillCard({required this.state, required this.content});
  final CareerState state;
  final ContentPack content;

  @override
  Widget build(BuildContext context) {
    final bill = state.currentBill;
    if (bill == null) return const SizedBox.shrink();
    return Section(
      title: "This week's bill",
      children: [
        Text(bill.title, style: Theme.of(context).textTheme.titleSmall),
        Text(
          '${sponsorText(bill.sponsor)} · ${bill.clauseIds.length} clause(s)'
          '${bill.riderClauseIds.isEmpty ? '' : ' + ${bill.riderClauseIds.length} rider(s)'}',
        ),
        Text(
          'Impact if passed: ${effectsText(sumEffects(content, [...bill.clauseIds, ...bill.riderClauseIds]))}',
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            onPressed: () => showGreyboxSheet<void>(
              context,
              (_) => BillSheet(state: state, content: content),
            ),
            child: const Text('Read the bill'),
          ),
        ),
      ],
    );
  }
}

class _WorldCard extends StatelessWidget {
  const _WorldCard({required this.state});
  final CareerState state;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final fixed = worldFixed(
      start: s.worldStart,
      now: s.world,
      target: s.worldTarget,
    );
    return Section(
      title: 'World fixed: ${fixed.round()}%',
      children: [
        for (final stat in Stat.values)
          Text(
            '${statLabel(stat)}: ${s.world[stat].round()} '
            '(target ${s.worldTarget[stat].round()}, '
            '${lowerIsBetter.contains(stat) ? 'lower' : 'higher'} is better)',
          ),
      ],
    );
  }
}

class _ResourcesCard extends StatelessWidget {
  const _ResourcesCard({required this.state});
  final CareerState state;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final r = s.resources;
    String name(String id) =>
        s.characters.where((x) => x.id == id).firstOrNull?.name ?? id;
    final owed = [
      for (final i in s.ious)
        if (!i.calledIn && i.debtorId == s.playerId) i,
    ];
    final owing = [
      for (final i in s.ious)
        if (!i.calledIn && i.creditorId == s.playerId) i,
    ];
    return Section(
      title: 'You',
      children: [
        Text('Money: ${money(r.money)}'),
        Text('Public opinion: ${r.publicOpinion}%'),
        Text('Heat: ${heatBand(r.heat)}'),
        if (s.endorsements.isNotEmpty)
          Text('Endorsed by: ${s.endorsements.map(name).join(', ')}'),
        for (final i in owed)
          Text(
            'You owe ${name(i.creditorId)} a favour'
            '${i.demandTag == null ? '' : ' (${i.demandTag})'}',
          ),
        for (final i in owing) Text('${name(i.debtorId)} owes you a favour'),
      ],
    );
  }
}
