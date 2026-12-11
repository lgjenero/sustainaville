import 'package:flutter/material.dart';

import '../../game/dialogue_store.dart';
import '../../sim/content/content.dart';
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import '../../sim/model/world.dart';
import '../../sim/rules/budget.dart';
import '../../sim/rules/dig.dart';
import '../../sim/rules/lean.dart';
import '../../sim/rules/places.dart';
import '../../sim/rules/score.dart';
import 'bill_sheet.dart';
import 'dig_sheet.dart';
import 'draft_sheet.dart';
import 'funder_picker.dart';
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
    final leaks = actions.whereType<Leak>().toList();
    final digs = actions.whereType<Dig>().toList();
    // The empty draft only says a draft is possible (see legalActions).
    final canDraft = actions.whereType<Draft>().isNotEmpty;
    final toVote = actions.whereType<ToVote>();
    // Only a bill not yet paid for holds the vote back: say so.
    final bill = s.currentBill;
    final short = bill == null ? 0 : shortBy(s, c, bill);
    final why = short > 0 && toVote.isEmpty
        ? "You can't vote yet: the bill is short by $short."
        : null;
    final councillors = {for (final ch in council(s)) ch.id};
    final otherMeets = [
      for (final a in actions.whereType<Meet>())
        if (!councillors.contains(a.characterId)) a,
    ];

    final left = <Widget>[
      _SeatHeader(state: s, content: c),
      _NewsCard(state: s, content: c, dialogue: dialogue),
      _BillCard(state: s, content: c, onAction: onAction),
      _DigResults(state: s, content: c),
      _WorldCard(state: s),
      _ResourcesCard(state: s, content: c),
    ];
    final right = <Widget>[
      Section(
        title: 'Vote count',
        children: [
          VoteBoard(state: s, content: c, actions: actions, onAction: onAction),
        ],
      ),
      if (otherMeets.isNotEmpty)
        Section(
          title: 'Also taking meetings',
          children: [
            for (final a in otherMeets)
              _OtherMeet(state: s, content: c, meet: a, onAction: onAction),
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
              if (goPublic.isNotEmpty || leaks.isNotEmpty)
                OutlinedButton(
                  onPressed: () => _pick(
                    context,
                    (_) => GoPublicSheet(
                      state: s,
                      content: c,
                      actions: goPublic,
                      leaks: leaks,
                    ),
                  ),
                  child: const Text('Go public'),
                ),
              if (digs.isNotEmpty)
                OutlinedButton(
                  onPressed: () => _pick(
                    context,
                    (_) => DigSheet(state: s, content: c, actions: digs),
                  ),
                  child: const Text('Dig'),
                ),
              if (canDraft)
                OutlinedButton(
                  onPressed: () =>
                      _pick(context, (_) => DraftSheet(state: s, content: c)),
                  child: const Text('Draft'),
                ),
              for (final a in toVote)
                FilledButton(
                  onPressed: () => onAction(a),
                  child: const Text('Go to the vote'),
                ),
              if (why != null)
                Semantics(
                  key: const ValueKey('vote-off'),
                  container: true,
                  button: true,
                  enabled: false,
                  label: 'Go to the vote. $why',
                  excludeSemantics: true,
                  child: const FilledButton(
                    onPressed: null,
                    child: Text('Go to the vote'),
                  ),
                ),
            ],
          ),
          if (why != null)
            Padding(padding: const EdgeInsets.only(top: 8), child: Text(why)),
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
        return _column([...left.take(3), ...right, ...left.skip(3)]);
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
    // Tier 3: every seat is a party's, and a bill may be whipped.
    final parties = s.tier >= 3;
    final small = Theme.of(context).textTheme.bodySmall;
    var likely = 0;
    final rows = <Widget>[];
    for (final ch in council(s)) {
      if (ch.id == s.playerId) continue;
      final known = visibleStep(s, content, ch.id);
      final estimate = estimatedStep(s, content, ch.id);
      if (leansYes(known ?? estimate)) likely++;
      final meet = meets[ch.id];
      final party = parties ? partyTitle(content, ch.partyId) : null;
      final whip = parties && s.currentBill != null
          ? whipText(whipFor(s, ch.id))
          : null;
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
                    Text(content.archetype(ch.archetypeId).title, style: small),
                    if (placeName(content, ch) case final place?)
                      Text(
                        place,
                        key: ValueKey('place-${ch.id}'),
                        style: small,
                      ),
                    if (party != null || whip != null)
                      Text(
                        [?party, ?whip].join(' · '),
                        key: ValueKey('party-${ch.id}'),
                        style: small,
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
    final playerWhip = parties && s.currentBill != null
        ? whipFor(s, s.playerId)
        : 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...rows,
        const Divider(),
        Text(
          'Likely yes: $likely of ${rows.length}, plus your vote. '
          'Three votes pass a bill.',
        ),
        if (playerWhip != 0)
          Text(
            'Your party (${partyTitle(content, s.playerPartyId)}) whips '
            '${playerWhip > 0 ? 'yes' : 'no'} on this bill.',
          ),
      ],
    );
  }
}

/// Who holds the seat: the chamber's name, the map, and the player's party.
class _SeatHeader extends StatelessWidget {
  const _SeatHeader({required this.state, required this.content});
  final CareerState state;
  final ContentPack content;

  @override
  Widget build(BuildContext context) {
    final party = partyTitle(content, state.playerPartyId);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            seatName(state.tier),
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          Text(mapLabel(state.tier)),
          if (state.tier >= 3 && party != null) Text('Your party: $party'),
        ],
      ),
    );
  }
}

/// Someone outside the vote count who takes meetings: the journalist, a
/// media owner.
class _OtherMeet extends StatelessWidget {
  const _OtherMeet({
    required this.state,
    required this.content,
    required this.meet,
    required this.onAction,
  });
  final CareerState state;
  final ContentPack content;
  final Meet meet;
  final ValueChanged<PlayerAction> onAction;

  @override
  Widget build(BuildContext context) {
    final ch = character(state, meet.characterId);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(ch.name),
                Text(
                  content.archetype(ch.archetypeId).title,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          OutlinedButton(
            key: ValueKey('meet-${ch.id}'),
            onPressed: () => onAction(meet),
            child: const Text('Meet'),
          ),
        ],
      ),
    );
  }
}

/// What this week's digging turned up.
class _DigResults extends StatelessWidget {
  const _DigResults({required this.state, required this.content});
  final CareerState state;
  final ContentPack content;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final digs = [
      for (final e in s.log)
        if (e.tier == s.tier &&
            e.week == s.week &&
            (e.kind == LogKind.dug || e.kind == LogKind.digFailed))
          e,
    ];
    if (digs.isEmpty) return const SizedBox.shrink();
    return Section(
      title: 'Digging',
      children: [for (final e in digs) Text(digResultText(s, content, e))],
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

class _BillCard extends StatefulWidget {
  const _BillCard({
    required this.state,
    required this.content,
    required this.onAction,
  });
  final CareerState state;
  final ContentPack content;
  final ValueChanged<PlayerAction> onAction;

  @override
  State<_BillCard> createState() => _BillCardState();
}

class _BillCardState extends State<_BillCard> {
  /// The state the open bill sheet shows. A modal route is not rebuilt by
  /// its opener, so it listens to this instead, and choosing a site updates
  /// it in place.
  late final ValueNotifier<CareerState> _live = ValueNotifier(widget.state);

  @override
  void didUpdateWidget(_BillCard old) {
    super.didUpdateWidget(old);
    // Not now: this is the build phase and the sheet is listening.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _live.value = widget.state;
    });
  }

  @override
  void dispose() {
    _live.dispose();
    super.dispose();
  }

  /// Opens the bill, [atSite] scrolled to the site picker or [atFunder] to
  /// who pays.
  void _read({bool atSite = false, bool atFunder = false}) =>
      showGreyboxSheet<void>(
        context,
        (_) => ValueListenableBuilder<CareerState>(
          valueListenable: _live,
          builder: (_, s, _) => BillSheet(
            state: s,
            content: widget.content,
            onAction: widget.onAction,
            atSite: atSite,
            atFunder: atFunder,
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final content = widget.content;
    final bill = state.currentBill;
    if (bill == null) return const SizedBox.shrink();
    final noun = sitedClause(state, content, bill)?.site?.noun;
    final at = siteOf(state, content, bill);
    final short = shortBy(state, content, bill);
    final payer = funderOf(state, content, bill);
    final notNeeded = notNeededText(state, content, bill);
    const link = ButtonStyle(
      minimumSize: WidgetStatePropertyAll(Size(44, 44)),
      // Desktop density would shrink it under 44.
      visualDensity: VisualDensity.standard,
    );
    return Section(
      title: "This week's bill",
      children: [
        Text(bill.title, style: Theme.of(context).textTheme.titleSmall),
        Text(
          '${sponsorText(bill.sponsor)} · ${bill.clauseIds.length} clause(s)'
          '${bill.riderClauseIds.isEmpty ? '' : ' + ${bill.riderClauseIds.length} rider(s)'}',
        ),
        Text(
          'Impact if passed: ${effectsText(billImpact(state, content, bill))}',
        ),
        if (noun != null && at != null)
          Wrap(
            spacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                'The $noun goes to ${placeInSentence(content.place(at).name)}',
                key: const ValueKey('bill-site'),
              ),
              if (canChooseSite(state, content))
                TextButton(
                  style: link,
                  onPressed: () => _read(atSite: true),
                  child: Text(
                    'Change',
                    semanticsLabel: 'Change where the $noun goes',
                  ),
                ),
            ],
          ),
        if (usesPot(state, bill)) ...[
          Text(
            [
              ...budgetParts(state, content, bill),
              if (short == 0) fitText(state, content, bill),
            ].join(' · '),
          ),
          if (notNeeded != null) Text(notNeeded),
          if (short > 0 || (payer != null && canFund(state)))
            Wrap(
              spacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                if (short > 0)
                  Text(
                    fitText(state, content, bill),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                TextButton(
                  style: link,
                  onPressed: () => _read(atFunder: true),
                  child: payer == null
                      ? const Text('Who pays?')
                      : const Text('Change', semanticsLabel: 'Change who pays'),
                ),
              ],
            ),
        ],
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            onPressed: _read,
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
  const _ResourcesCard({required this.state, required this.content});
  final CareerState state;
  final ContentPack content;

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
    final party = s.tier >= 3 ? partyTitle(content, s.playerPartyId) : null;
    return Section(
      title: 'You',
      children: [
        Text('Money: ${money(r.money)}'),
        if (s.pot case final pot?)
          Text('Public pot: $pot of ${content.tunables.potMax}'),
        Text('Public opinion: ${r.publicOpinion}%'),
        Text('Heat: ${heatBand(r.heat)}'),
        if (s.endorsements.isNotEmpty)
          Text('Endorsed by: ${s.endorsements.map(name).join(', ')}'),
        if (party != null)
          Text(
            s.partyEndorsed
                ? '$party endorses you'
                : '$party no longer endorses you',
          ),
        for (final ch in s.characters)
          if (canLeak(s, ch)) Text("You know ${ch.name}'s secret"),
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
