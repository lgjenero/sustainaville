import 'dart:async';

import 'package:flutter/material.dart';

import '../../sim/content/content.dart';
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import '../../sim/rules/actions.dart';
import '../../sim/rules/budget.dart' show usesPot;
import '../../sim/rules/lean.dart' show whipFor;
import 'bill_sheet.dart';
import 'funder_picker.dart';
import 'greybox.dart';
import 'hub_view.dart';
import 'site_picker.dart';

/// The player's vote on the current bill, with any favour being called in.
class VoteView extends StatelessWidget {
  const VoteView({
    required this.state,
    required this.content,
    required this.actions,
    required this.onAction,
    super.key,
  });

  final CareerState state;
  final ContentPack content;
  final List<PlayerAction> actions;
  final ValueChanged<PlayerAction> onAction;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final bill = s.currentBill!;
    final demand = demandForBill(s, content);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'The vote: ${bill.title}',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Text(sponsorText(bill.sponsor)),
          if (demand != null)
            _DemandWarning(state: s, content: content, iou: demand),
          if (whipFor(s, s.playerId) case final whip when whip != 0)
            Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  'Your party (${partyTitle(content, s.playerPartyId)}) '
                  'whips ${whip > 0 ? 'yes' : 'no'}. Voting '
                  '${whip > 0 ? 'no' : 'yes'} defies the whip: the party '
                  'cools on you and may withdraw its endorsement.',
                ),
              ),
            ),
          SitePicker(state: s, content: content),
          FunderPicker(state: s, content: content),
          Section(
            title: 'Where the chamber stands',
            children: [VoteBoard(state: s, content: content)],
          ),
          Wrap(
            spacing: 12,
            children: [
              for (final a in actions.whereType<CastVote>())
                FilledButton(
                  onPressed: () => onAction(a),
                  child: Text(a.yes ? 'Vote yes' : 'Vote no'),
                ),
            ],
          ),
          const SizedBox(height: 12),
          for (final id in bill.clauseIds)
            ClauseCard(
              clause: content.clause(id),
              publicCost: usesPot(s, bill),
            ),
          for (final id in bill.riderClauseIds)
            ClauseCard(clause: content.clause(id), rider: true),
        ],
      ),
    );
  }
}

class _DemandWarning extends StatelessWidget {
  const _DemandWarning({
    required this.state,
    required this.content,
    required this.iou,
  });

  final CareerState state;
  final ContentPack content;
  final Iou iou;

  @override
  Widget build(BuildContext context) {
    final bill = state.currentBill!;
    var net = 0;
    for (final id in [...bill.clauseIds, ...bill.riderClauseIds]) {
      net += content.clause(id).tags[iou.demandTag] ?? 0;
    }
    final creditor = character(state, iou.creditorId);
    final wants = net > 0 ? 'yes' : 'no';
    return Card(
      color: Colors.amber.shade100,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(
          '${creditor.name} is calling in your favour: they expect you to '
          'vote $wants. Voting the other way breaks your promise '
          '(their trust ${signed(content.tunables.brokenPromiseTrust)}).',
        ),
      ),
    );
  }
}

/// Reads the votes out one name at a time, then the result.
class RollCallView extends StatefulWidget {
  const RollCallView({required this.state, required this.onDone, super.key});

  final CareerState state;
  final VoidCallback onDone;

  static const step = Duration(milliseconds: 600);

  @override
  State<RollCallView> createState() => _RollCallViewState();
}

class _RollCallViewState extends State<RollCallView> {
  int _shown = 1;
  Timer? _timer;

  List<SimCharacter> get _voters => [
    for (final ch in council(widget.state))
      if (widget.state.playerVote?.containsKey(ch.id) ?? false) ch,
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(RollCallView.step, (t) {
      if (_shown >= _voters.length) {
        t.cancel();
        return;
      }
      setState(() => _shown++);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.state;
    final votes = s.playerVote ?? const {};
    final voters = _voters;
    final done = _shown >= voters.length;
    final yes = votes.values.where((v) => v).length;
    final passed = s.passedBills.any((b) => b.id == s.currentBill?.id);
    final tt = Theme.of(context).textTheme;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Roll call', style: tt.titleLarge),
          Text(s.currentBill?.title ?? ''),
          const SizedBox(height: 8),
          for (var i = 0; i < voters.length && i < _shown; i++)
            ListTile(
              key: ValueKey('rollcall-$i'),
              title: Text(nameWithRole(s, voters[i])),
              trailing: Text(
                votes[voters[i].id]! ? 'Yes' : 'No',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: votes[voters[i].id]!
                      ? Colors.green.shade800
                      : Colors.red.shade800,
                ),
              ),
            ),
          if (done) ...[
            const Divider(),
            Text(
              passed
                  ? 'The bill passes, $yes to ${votes.length - yes}.'
                  : 'The bill fails, $yes to ${votes.length - yes}.',
              style: tt.titleMedium,
            ),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: widget.onDone,
              child: const Text('See the recap'),
            ),
          ],
        ],
      ),
    );
  }
}
