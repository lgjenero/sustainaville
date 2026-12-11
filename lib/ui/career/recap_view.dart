import 'package:flutter/material.dart';

import '../../game/dialogue_store.dart';
import '../../sim/content/content.dart';
import '../../sim/engine.dart' show closingWeekEntries, termWeeks;
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import '../../sim/rules/actions.dart' show hostileBaronCount;
import '../../sim/rules/budget.dart';
import '../../sim/rules/journalist.dart' show hiddenDeals;
import '../../sim/rules/score.dart';
import 'funder_picker.dart' show billImpact, dealRiskText, taxLines;
import 'greybox.dart';

/// One screen of what changed this week and why.
class RecapView extends StatelessWidget {
  const RecapView({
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

  /// AI-written text of the career: the week's news, reworded once stored.
  final DialogueStore dialogue;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final c = content;
    final bill = s.currentBill;
    final passed = bill != null && s.passedBills.any((b) => b.id == bill.id);
    final lastWeek = s.week >= termWeeks(s);
    final fixed = worldFixed(
      start: s.worldStart,
      now: s.world,
      target: s.worldTarget,
    );
    // The bill's own outcome has its section above.
    final happened = [
      for (final e in s.log)
        if (e.tier == s.tier &&
            e.week == s.week &&
            !(e.billId == bill?.id &&
                (e.kind == LogKind.billPassed ||
                    e.kind == LogKind.billFailed ||
                    e.kind == LogKind.sited ||
                    e.kind == LogKind.taxed ||
                    e.kind == LogKind.corporateDeal)))
          e,
    ];
    // Weekly drift, the rival's digging and a place organising land as a week
    // closes, after its recap: last week's show here.
    final closing = closingWeekEntries(s, s.week - 1);
    final papers = [
      for (final e in closing)
        if (e.kind == LogKind.papersDrift) e,
    ];
    happened.insertAll(0, [
      for (final e in closing)
        if (e.kind == LogKind.rivalDug || e.kind == LogKind.placeOrganised) e,
    ]);
    final sited = passed
        ? s.log
              .where((e) => e.billId == bill.id && e.kind == LogKind.sited)
              .lastOrNull
        : null;
    final hostile = hostileBaronCount(s, c);
    final eventId = s.currentEventId;
    final news = eventId == null ? null : c.event(eventId);
    final record = s.log
        .where(
          (e) =>
              e.billId == bill?.id &&
              (e.kind == LogKind.billPassed || e.kind == LogKind.billFailed),
        )
        .lastOrNull
        ?.data['opinionDelta'];
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '${weekLabel(s.tier, s.week)}: recap',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          if (bill != null)
            Section(
              title: passed ? '${bill.title} passed' : '${bill.title} failed',
              children: [
                Text(
                  passed
                      ? 'Applied to the town: ${effectsText(billImpact(s, c, bill))}'
                      : 'Nothing in the bill takes effect.',
                ),
                if (record is int)
                  Text(
                    passed
                        ? 'Your bill passed — ${opinionText(record)}'
                        : 'Your bill failed — ${opinionText(record)}',
                  ),
              ],
            ),
          if (sited != null) _WhereItWent(entry: sited, state: s, content: c),
          if (passed && usesPot(s, bill))
            _WhoPaid(bill: bill, state: s, content: c),
          Section(
            title: 'This week',
            children: [
              if (news != null) ...[
                Text(
                  'In the news: ${news.title}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(dialogue.newsOf(s.week, news, tier: s.tier)),
              ],
              if (happened.isEmpty && news == null) const Text('A quiet week.'),
              for (final e in happened) LogLine(entry: e, state: s, content: c),
            ],
          ),
          if (papers.isNotEmpty || hostile > 0)
            Section(
              title: 'The papers',
              children: [
                for (final e in papers) LogLine(entry: e, state: s, content: c),
                if (hostile > 0)
                  Text(
                    hostile == 1
                        ? 'One media owner is against you: their papers '
                              'drag your opinion down each week.'
                        : '$hostile media owners are against you: their '
                              'papers drag your opinion down each week.',
                  ),
              ],
            ),
          Section(
            title: 'Where things stand',
            children: [
              Text('World fixed: ${fixed.round()}%'),
              Text('Money: ${money(s.resources.money)}'),
              Text('Public opinion: ${s.resources.publicOpinion}%'),
              Text('Heat: ${heatBand(s.resources.heat)}'),
              if (s.playerScandals.isNotEmpty)
                Text('Scandals so far: ${s.playerScandals.length}'),
              if (s.tier >= 3)
                if (partyTitle(c, s.playerPartyId) case final party?)
                  Text(
                    s.partyEndorsed
                        ? '$party endorses you'
                        : '$party no longer endorses you',
                  ),
            ],
          ),
          const SizedBox(height: 8),
          for (final a in actions.whereType<NextWeek>())
            FilledButton(
              onPressed: () => onAction(a),
              child: Text(lastWeek ? 'On to election night' : 'Next week'),
            ),
        ],
      ),
    );
  }
}

/// Where a passed bill's sited clause went and what it did there.
class _WhereItWent extends StatelessWidget {
  const _WhereItWent({
    required this.entry,
    required this.state,
    required this.content,
  });

  final LogEntry entry;
  final CareerState state;
  final ContentPack content;

  @override
  Widget build(BuildContext context) {
    final place = entry.data['placeId'] as String;
    final name = content.place(place).name;
    final mood = state.places[place]?.mood;
    final air = entry.data['airDelta'];
    final opinion = entry.data['opinionDelta'];
    return Section(
      title: 'Where it went',
      children: [
        LogLine(entry: entry, state: state, content: content, prefix: ''),
        if (mood != null) Text('Mood at $name: ${signed(mood)}'),
        if (air is num)
          Text('Air ${air == 0 ? '0' : '\u2212${(-air).toStringAsFixed(1)}'}'),
        if (opinion is int && opinion != 0)
          Text('The Courier: ${opinionText(opinion)}'),
      ],
    );
  }
}

/// What a passed bill cost the public pot, who else paid, and what that did.
/// Nothing for a bill that cost nothing and that nobody paid for.
class _WhoPaid extends StatelessWidget {
  const _WhoPaid({
    required this.bill,
    required this.state,
    required this.content,
  });

  final Bill bill;
  final CareerState state;
  final ContentPack content;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final c = content;
    final cost = billCost(c, bill);
    final entry = s.log
        .where(
          (e) =>
              e.billId == bill.id &&
              e.tier == s.tier &&
              (e.kind == LogKind.taxed || e.kind == LogKind.corporateDeal),
        )
        .lastOrNull;
    if (entry == null && cost == 0) return const SizedBox.shrink();
    final raised = entry?.data['raised'];
    final tax = c.funders
        .where((f) => f.id == entry?.data['funderId'])
        .firstOrNull;
    // The Courier may have run it already, this very week.
    final out = s.evidence.any(
      (e) =>
          e.published &&
          e.kind == LogKind.corporateDeal.name &&
          e.characterId == entry?.characterId &&
          e.week == entry?.week &&
          e.tier == entry?.tier,
    );
    return Section(
      title: 'Who paid',
      children: [
        if (entry != null)
          LogLine(entry: entry, state: s, content: c, prefix: '')
        else if (cost > 0)
          const Text('The pot paid for it.'),
        Text(
          [
            cost < 0 ? 'Brought in ${-cost}' : 'Cost $cost',
            if (raised is int && raised > 0) 'Raised $raised',
            'Pot now ${s.pot}',
          ].join(' · '),
        ),
        // The bill's total, above, has counted what it did to the world; the
        // log line has said what it did to public opinion.
        if (tax != null) ...[
          if (tax.effects.values.any((v) => v != 0))
            Text('Included above: ${effectsText(tax.effects)}'),
          for (final line in taxLines(s, c, tax, world: false, opinion: false))
            Text(line),
        ],
        if (entry?.kind == LogKind.corporateDeal) ...[
          const Text('You owe them a favour.'),
          if (!out) Text('${dealRiskText(hiddenDeals(s).length)}.'),
        ],
      ],
    );
  }
}
