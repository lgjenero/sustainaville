import 'package:flutter/material.dart';

import '../../sim/content/content.dart';
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import '../../sim/model/move.dart';
import '../../sim/rules/lean.dart';
import '../../sim/rules/move_labels.dart';
import 'greybox.dart';

/// A meeting with one character: who they are, the transcript with what each
/// exchange changed, and the move chips. With no [actions] it shows an ended
/// meeting (from `lastMeeting`) and a way back to the hub.
class MeetingView extends StatelessWidget {
  const MeetingView({
    required this.state,
    required this.content,
    required this.meeting,
    required this.actions,
    required this.onAction,
    this.onLeave,
    super.key,
  });

  final CareerState state;
  final ContentPack content;
  final MeetingState meeting;
  final List<PlayerAction> actions;
  final ValueChanged<PlayerAction> onAction;

  /// Called to leave an ended meeting.
  final VoidCallback? onLeave;

  /// Heat right after exchange [i]: today's heat less every later change.
  int _heatAfter(int i) {
    var heat = state.resources.heat;
    for (final e in meeting.transcript.skip(i + 1)) {
      heat -= e.deltas['heat'] ?? 0;
    }
    return heat;
  }

  @override
  Widget build(BuildContext context) {
    final s = state;
    final c = content;
    final ch = character(s, meeting.characterId);
    final all = actions.whereType<MakeMove>().toList();
    final ended = all.isEmpty;
    // outOfLine is legal but never a chip.
    final moves = [
      for (final a in all)
        if (a.move is! MoveOutOfLine) a,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(state: s, content: c, meeting: meeting, character: ch),
        Expanded(
          child: SingleChildScrollView(
            reverse: true,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (meeting.transcript.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text('${ch.name} is waiting for you to speak.'),
                  ),
                for (final (i, e) in meeting.transcript.indexed)
                  _ExchangeTile(
                    exchange: e,
                    state: s,
                    content: c,
                    speaker: ch.name,
                    heatAfter: _heatAfter(i),
                  ),
              ],
            ),
          ),
        ),
        const Divider(height: 1),
        ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.4,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: ended
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text('The meeting is over.'),
                      const SizedBox(height: 8),
                      FilledButton(
                        onPressed: onLeave,
                        child: const Text('Back to the week'),
                      ),
                    ],
                  )
                : _Chips(
                    state: s,
                    content: c,
                    moves: moves,
                    onAction: onAction,
                  ),
          ),
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.state,
    required this.content,
    required this.meeting,
    required this.character,
  });

  final CareerState state;
  final ContentPack content;
  final MeetingState meeting;
  final SimCharacter character;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final ch = character;
    final know = s.knowledge[ch.id] ?? const Knowledge();
    final tt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(nameWithRole(s, ch), style: tt.titleLarge),
          Text(
            '${content.archetype(ch.archetypeId).title}. ${ch.bio}',
            style: tt.bodySmall,
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 16,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (s.currentBill != null) ...[
                const Text('On the bill:'),
                LeanLabel(
                  known: visibleStep(s, content, ch.id),
                  estimate: estimatedStep(s, content, ch.id),
                ),
              ],
              Text('Trust: ${ch.trust}'),
              Text(
                'Patience ${meeting.patience.clamp(0, ch.patienceMax)}/${ch.patienceMax}',
              ),
              Text(
                'Exchanges ${meeting.exchanges}/${content.tunables.maxExchanges}',
              ),
            ],
          ),
          if (know.priceKnown) Text('Price: ${priceText(ch.price, content)}'),
          if (know.fearKnown) Text(fearText(ch.fear)),
        ],
      ),
    );
  }
}

class _ExchangeTile extends StatelessWidget {
  const _ExchangeTile({
    required this.exchange,
    required this.state,
    required this.content,
    required this.speaker,
    required this.heatAfter,
  });

  final Exchange exchange;
  final CareerState state;
  final ContentPack content;
  final String speaker;
  final int heatAfter;

  @override
  Widget build(BuildContext context) {
    final e = exchange;
    final closing = e.outcomeKey == 'patience_out';
    final muted = TextStyle(color: Colors.grey.shade700);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!closing)
            Text(
              'You: ${moveLabel(e.move, state, content)}',
              textAlign: TextAlign.right,
              style: muted,
            ),
          Card(
            margin: const EdgeInsets.symmetric(vertical: 4),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(speaker, style: Theme.of(context).textTheme.bodySmall),
                  Text(e.line),
                ],
              ),
            ),
          ),
          if (!closing || e.deltas.isNotEmpty)
            Text(
              deltaText(e.deltas, heatAfter: heatAfter),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
        ],
      ),
    );
  }
}

class _Chips extends StatelessWidget {
  const _Chips({
    required this.state,
    required this.content,
    required this.moves,
    required this.onAction,
  });

  final CareerState state;
  final ContentPack content;
  final List<MakeMove> moves;
  final ValueChanged<PlayerAction> onAction;

  Future<void> _pickClause(
    BuildContext context,
    String title,
    List<MakeMove> options,
  ) async {
    final a = await showGreyboxSheet<MakeMove>(
      context,
      (ctx) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: Theme.of(ctx).textTheme.titleLarge),
          for (final o in options)
            ListTile(
              title: Text(moveLabel(o.move, state, content)),
              subtitle: Text(
                effectsText(content.clause(_clauseId(o.move)).effects),
              ),
              onTap: () => Navigator.of(ctx).pop(o),
            ),
        ],
      ),
    );
    if (a != null) onAction(a);
  }

  static String _clauseId(Move m) => switch (m) {
    MoveCutClause(:final clauseId) => clauseId,
    MoveAddClause(:final clauseId) => clauseId,
    _ => throw ArgumentError.value(m, 'm', 'not a clause move'),
  };

  @override
  Widget build(BuildContext context) {
    final cuts = [
      for (final a in moves)
        if (a.move is MoveCutClause) a,
    ];
    final adds = [
      for (final a in moves)
        if (a.move is MoveAddClause) a,
    ];
    final plain = [
      for (final a in moves)
        if (a.move is! MoveCutClause && a.move is! MoveAddClause) a,
    ];
    Widget chip(MakeMove a) => ActionChip(
      label: Text(moveLabel(a.move, state, content)),
      onPressed: () => onAction(a),
    );
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final a in plain)
          if (a.move is! MoveLeave) chip(a),
        if (cuts.isNotEmpty)
          ActionChip(
            label: const Text('Drop a clause…'),
            onPressed: () => _pickClause(context, 'Drop which clause?', cuts),
          ),
        if (adds.isNotEmpty)
          ActionChip(
            label: const Text('Add a clause…'),
            onPressed: () => _pickClause(context, 'Add which clause?', adds),
          ),
        for (final a in plain)
          if (a.move is MoveLeave) chip(a),
      ],
    );
  }
}
