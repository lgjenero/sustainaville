import 'package:flutter/material.dart';

import '../../sim/content/content.dart';
import '../../sim/engine.dart' show closingWeekEntries;
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import '../../sim/rules/election.dart';
import 'debate_view.dart';
import 'greybox.dart';

/// Election night, before the count. Shows only what the player already
/// knows; the result is never previewed.
class ElectionView extends StatelessWidget {
  const ElectionView({
    required this.state,
    required this.content,
    required this.actions,
    required this.onHold,
    super.key,
  });

  final CareerState state;
  final ContentPack content;
  final List<PlayerAction> actions;
  final ValueChanged<PlayerAction> onHold;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final r = s.resources;
    final termScandals = [
      for (final x in s.playerScandals)
        if (x.tier == s.tier) x,
    ];
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Election night',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Text(seatName(s.tier)),
            const SizedBox(height: 12),
            Text(
              'The voters judge your term. Public opinion, campaign money '
              'and endorsements all count'
              '${s.tier >= 3 ? ', and so do your party and the debate' : ''}. '
              'Of any scandals this term, only the worst costs you votes.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text('Public opinion: ${r.publicOpinion}%'),
            Text('Campaign money: ${money(r.money)}'),
            // The party's endorsement counts with the others (tier 3).
            Text(
              'Endorsements: '
              '${s.endorsements.length + (s.partyEndorsed ? 1 : 0)}',
            ),
            // The vote weighs only the scandals that broke this term.
            Text('Scandals this term: ${termScandals.length}'),
            if (s.playerScandals.length != termScandals.length)
              Text('Scandals over your career: ${s.playerScandals.length}'),
            if (closingWeekEntries(s, s.week) case final closing
                when closing.isNotEmpty)
              Section(
                title: 'Since the last recap',
                children: [
                  for (final e in closing)
                    LogLine(entry: e, state: s, content: content),
                ],
              ),
            if (s.tier >= 3) ...[
              if (partyTitle(content, s.playerPartyId) case final party?)
                Text(
                  s.partyEndorsed
                      ? 'Your party: $party, behind you'
                      : 'Your party: $party, cool on you',
                ),
              if (s.debate case final d?) ...[
                Text('The debate: audience ${signed(d.meter)}'),
                DebateTranscript(state: s, content: content),
              ],
            ],
            const SizedBox(height: 24),
            for (final a in actions.whereType<HoldElection>())
              FilledButton(
                onPressed: () => onHold(a),
                child: const Text('Count the votes'),
              ),
          ],
        ),
      ),
    );
  }
}

/// The count, after `holdElection` has run. The breakdown is computed from
/// [before], the state the election was held from, exactly as the reducer
/// did; it is only built once [ended] carries an ending.
class ElectionResultView extends StatefulWidget {
  const ElectionResultView({
    required this.before,
    required this.ended,
    required this.content,
    required this.onContinue,
    super.key,
  });

  final CareerState before;
  final CareerState ended;
  final ContentPack content;
  final VoidCallback onContinue;

  static const countUp = Duration(seconds: 2);

  @override
  State<ElectionResultView> createState() => _ElectionResultViewState();
}

class _ElectionResultViewState extends State<ElectionResultView> {
  late final ({double share, Map<String, double> breakdown}) _result;
  bool _counted = false;

  @override
  void initState() {
    super.initState();
    if (widget.ended.ending == null &&
        widget.ended.phase != WeekPhase.promotion) {
      throw StateError('Election result shown before the election');
    }
    _result = electionResult(widget.before, widget.content);
  }

  /// The label of a breakdown term; money shows when the tier's cap held it.
  String _term(String key, double value) => switch (key) {
    'base' => 'Starting point',
    'opinion' => 'Public opinion',
    'money' =>
      value == widget.content.tunables.electionMoneyCaps[widget.before.tier - 1]
          ? 'Campaign money (capped)'
          : 'Campaign money',
    'endorsements' => 'Endorsements',
    'scandals' => 'Scandals',
    'populist' => 'Populist challenger',
    'party' => 'Your party',
    'debate' => 'The debate',
    'places' => 'Places',
    'noise' => 'Luck on the night',
    _ => key,
  };

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final won =
        widget.ended.phase == WeekPhase.promotion ||
        widget.ended.ending == Ending.completed ||
        widget.ended.ending == Ending.promoted;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Election night', style: tt.headlineMedium),
            const SizedBox(height: 12),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: _result.share),
              duration: ElectionResultView.countUp,
              onEnd: () => setState(() => _counted = true),
              builder: (context, v, _) => Text(
                'Your share: ${v.toStringAsFixed(1)}%',
                style: tt.headlineSmall,
              ),
            ),
            const SizedBox(height: 12),
            for (final e in _result.breakdown.entries)
              if (e.value != 0 ||
                  e.key == 'base' ||
                  (e.key == 'places' && widget.before.places.isNotEmpty))
                Text(
                  '${_term(e.key, e.value)}: '
                  '${e.key == 'base' ? e.value.toStringAsFixed(0) : signed(double.parse(e.value.toStringAsFixed(1)))}',
                ),
            if (_counted) ...[
              const SizedBox(height: 16),
              Text(
                won
                    ? 'You win. 50% or more carries it.'
                    : 'You lose. You needed 50%.',
                style: tt.titleLarge,
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: widget.onContinue,
                child: const Text('Continue'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
