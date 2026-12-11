import 'package:flutter/material.dart';

import '../../sim/content/content.dart';
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import '../../sim/model/world.dart';
import '../../sim/rules/actions.dart' show donorCharacter;
import '../../sim/rules/budget.dart';
import '../../sim/rules/draft.dart' show askedToDrop;
import '../../sim/rules/journalist.dart' show dealsWouldDisgrace, hiddenDeals;
import '../../sim/rules/places.dart' show placeInSentence;
import 'choice_row.dart';
import 'greybox.dart';

/// Mood changes from here down read as "furious", and from [_angryFrom] down
/// as "angry". Presentation only, not balance.
const _furiousFrom = -20;
const _angryFrom = -10;

String _moodWord(int delta) => delta <= _furiousFrom
    ? 'Furious'
    : delta <= _angryFrom
    ? 'Angry'
    : delta < 0
    ? 'A little angry'
    : 'Pleased';

/// This term's places.
List<PlaceDef> _places(CareerState s, ContentPack c) => [
  for (final p in c.placesFor(s.tier))
    if (s.places.containsKey(p.id)) p,
];

/// "Calmer: Riverside flats, the uplands".
String _named(String word, List<String> places) =>
    '$word: ${[for (final (i, p) in places.indexed) i == 0 ? p : placeInSentence(p)].join(', ')}';

/// How this term's places take [tax], in words, the angriest first.
List<String> _moodLines(CareerState s, ContentPack c, FunderDef tax) {
  final places = _places(s, c);
  final moved = [
    for (final p in places)
      if ((tax.mood[p.wealth] ?? 0) != 0) (p.name, tax.mood[p.wealth]!),
  ]..sort((a, b) => a.$2.compareTo(b.$2));
  final byWord = <String, List<String>>{};
  for (final (name, delta) in moved) {
    (byWord[_moodWord(delta)] ??= []).add(name);
  }
  if (byWord.length == 1 && moved.length == places.length) {
    final word = byWord.keys.first;
    return ['Every place ${word[0].toLowerCase()}${word.substring(1)}'];
  }
  return [for (final e in byWord.entries) _named(e.key, e.value)];
}

/// What [tax] does if the bill it pays for passes, one line each; [world]
/// includes what it does to the world, and [opinion] what it costs in public
/// opinion.
List<String> taxLines(
  CareerState s,
  ContentPack c,
  FunderDef tax, {
  bool world = true,
  bool opinion = true,
}) => [
  if (world && tax.effects.values.any((v) => v != 0)) effectsText(tax.effects),
  ..._moodLines(s, c, tax),
  if (opinion && tax.opinion != 0) 'Public opinion ${signed(tax.opinion)}',
  if (tax.cutsDonors) 'Donors give less for the rest of the term',
];

/// What the Courier may do about the hidden deals, [another] one among them
/// if it has yet to be made. Says when finding them would end the career. No
/// full stop.
String dealRiskText(CareerState s, ContentPack c, {bool another = false}) {
  final hidden = hiddenDeals(s).length + (another ? 1 : 0);
  final over = dealsWouldDisgrace(s, c, another: another);
  return [
    'The Courier may look into it',
    if (hidden > 1)
      'If it finds one of your $hidden hidden deals, it finds '
          '${hidden == 2 ? 'both' : 'them all'}'
          '${over ? ', and your career is over' : ''}'
    else if (over)
      'If it finds out, your career is over',
  ].join('. ');
}

/// What a funder is called: a tax's title, or the donor of a deal.
String _funderName(CareerState s, ContentPack c, String id) {
  final donor = dealDonorId(id);
  return donor == null ? c.funder(id).title : donorCharacter(s, donor).name;
}

/// [bill] against the pot: "Short by 1", or "Leaves 1".
String fitText(CareerState s, ContentPack c, Bill bill) {
  final short = shortBy(s, c, bill);
  return short > 0 ? 'Short by $short' : 'Leaves ${potAfter(s, c, bill)}';
}

/// What goes into [bill]'s sum: its cost, the pot and whoever pays the rest.
/// [fitText] says what it comes to.
List<String> budgetParts(CareerState s, ContentPack c, Bill bill) {
  final id = funderOf(s, c, bill);
  final verb = dealDonorId(id) == null ? 'raises' : 'pays';
  return [
    publicCostText(billCost(c, bill)),
    'Pot ${s.pot}',
    if (id != null) '${_funderName(s, c, id)}: $verb ${raisedBy(s, c, bill)}',
  ];
}

/// What [bill] does to the world if it passes: its clauses, its riders and
/// the tax that pays for it. A deal adds nothing.
Map<Stat, double> billImpact(CareerState s, ContentPack c, Bill bill) {
  final out = sumEffects(c, [...bill.clauseIds, ...bill.riderClauseIds]);
  final id = funderOf(s, c, bill);
  if (id != null && dealDonorId(id) == null) {
    c.funder(id).effects.forEach((x, v) => out[x] = (out[x] ?? 0) + v);
  }
  return out;
}

/// Says that the pot alone covers [bill], though someone is set to pay;
/// null while they are needed, and when nobody is set.
String? notNeededText(CareerState s, ContentPack c, Bill bill) {
  final id = funderOf(s, c, bill);
  if (id == null || shortBy(s, c, bill.copyWith(funderId: null)) > 0) {
    return null;
  }
  // A deal binds even when it pays nothing.
  return dealDonorId(id) == null
      ? "The bill doesn't need this tax."
      : "The bill doesn't need ${_funderName(s, c, id)}. If it passes, "
            "the deal still counts: you'll owe them a favour.";
}

/// The current bill's sum: "Costs 9", "Pot 4", "Short by 5".
class BudgetLine extends StatelessWidget {
  const BudgetLine({required this.state, required this.content, super.key});

  final CareerState state;
  final ContentPack content;

  @override
  Widget build(BuildContext context) {
    final bill = state.currentBill!;
    // One thing to a screen reader, not run together with what is around it.
    return Semantics(
      container: true,
      child: Wrap(
        spacing: 16,
        children: [
          for (final part in budgetParts(state, content, bill)) Text(part),
          Text(
            fitText(state, content, bill),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

/// Who pays for the player's bill: one row per choice with what it raises
/// and what it costs the player, then the clauses that could be dropped.
/// Tappable ([ChooseFunder] and [DropClause] to [onAction]) while the player
/// may still choose; otherwise, and with a null [onAction], read-only and
/// showing only the choice made. Nothing for a bill the pot does not pay
/// for.
class FunderPicker extends StatelessWidget {
  const FunderPicker({
    required this.state,
    required this.content,
    this.onAction,
    super.key,
  });

  final CareerState state;
  final ContentPack content;
  final ValueChanged<PlayerAction>? onAction;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final c = content;
    final bill = s.currentBill;
    final pot = s.pot;
    if (bill == null || pot == null || !usesPot(s, bill)) {
      return const SizedBox.shrink();
    }
    final choose = onAction != null && canFund(s);
    final funder = funderOf(s, c, bill);
    final cost = billCost(c, bill);
    final taxes = {for (final f in c.funders) f.id: f};
    final rebates = [
      for (final f in c.funders)
        if (taxes.containsKey(f.rebateOf)) f,
    ];
    // A tax and its rebate share a row: this is the tax.
    String? row(String? id) =>
        rebates.where((r) => r.id == id).firstOrNull?.rebateOf ?? id;
    return Section(
      title: choose ? 'Who pays?' : 'Who pays',
      children: [
        BudgetLine(state: s, content: c),
        if (choose && cost <= pot)
          Text(
            cost > 0
                ? 'The pot covers it. Nobody needs to pay.'
                : 'Nobody needs to pay.',
          ),
        for (final id in [null, ...funderChoices(s, c)])
          if (id == row(id) && (choose || id == row(funder)))
            _FunderRow(
              key: ValueKey('funder-${id ?? 'nobody'}'),
              state: s,
              content: c,
              bill: bill,
              id: id,
              chosen: id == row(funder) ? funder : null,
              isChosen: id == row(funder),
              rebates: [
                if (choose && id != null)
                  for (final r in rebates)
                    if (r.rebateOf == id) r,
              ],
              onChoose: choose
                  ? (x) => onAction!(PlayerAction.chooseFunder(x))
                  : null,
            ),
        if (choose && bill.clauseIds.length > 1)
          _DropClause(
            state: s,
            content: c,
            onDrop: (id) => onAction!(PlayerAction.dropClause(id)),
          ),
      ],
    );
  }
}

/// One way to pay, with a toggle for each rebate it can come with.
class _FunderRow extends StatelessWidget {
  const _FunderRow({
    required this.state,
    required this.content,
    required this.bill,
    required this.id,
    required this.isChosen,
    required this.chosen,
    required this.rebates,
    required this.onChoose,
    super.key,
  });

  final CareerState state;
  final ContentPack content;
  final Bill bill;

  /// The funder, or null for nobody.
  final String? id;
  final bool isChosen;

  /// The funder chosen when this row is: [id], or a rebate of it.
  final String? chosen;
  final List<FunderDef> rebates;

  /// Null when read-only.
  final ValueChanged<String?>? onChoose;

  @override
  Widget build(BuildContext context) {
    final onChoose = this.onChoose;
    final small = Theme.of(context).textTheme.bodySmall;
    // With a rebate on, the row says what that leaves.
    final shown = isChosen ? chosen : id;
    final title = shown == null ? 'Nobody' : _funderName(state, content, shown);
    final figures = _figures(shown);
    final lines = _lines(shown);
    final row = ChoiceRow(
      label: [title, ...figures, ...lines].join('. '),
      chosen: isChosen,
      interactive: onChoose != null,
      onTap: onChoose != null && !isChosen ? () => onChoose(id) : null,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        Wrap(spacing: 12, children: [for (final f in figures) Text(f)]),
        for (final line in lines) Text(line, style: small),
      ],
    );
    if (rebates.isEmpty) return row;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        row,
        for (final r in rebates)
          Padding(
            padding: const EdgeInsets.only(left: 28),
            child: _rebate(r, small),
          ),
      ],
    );
  }

  Widget _rebate(FunderDef r, TextStyle? small) {
    const title = 'Pay a rebate';
    final on = chosen == r.id;
    final parent = content.funder(id!);
    final calmer = [
      for (final p in _places(state, content))
        if ((r.mood[p.wealth] ?? 0) > (parent.mood[p.wealth] ?? 0)) p.name,
    ];
    final raises = 'Raises ${r.raises} instead of ${parent.raises}';
    // Once it is on, the row above says the rest.
    final figures = [raises, if (!on) ..._figures(r.id).skip(1)];
    final lines = [
      if (!on && r.effects.values.any((v) => v != 0)) effectsText(r.effects),
      if (!on) ..._populistLines(r.id),
      if (calmer.isNotEmpty) _named('Calmer', calmer),
    ];
    return ChoiceRow(
      key: ValueKey('rebate-${r.id}'),
      checkbox: true,
      label: [title, ...figures, ...lines].join('. '),
      chosen: on,
      interactive: onChoose != null,
      onTap: () => onChoose!(on ? id : r.id),
      children: [
        const Text(title),
        Wrap(spacing: 12, children: [for (final f in figures) Text(f)]),
        for (final line in lines) Text(line, style: small),
      ],
    );
  }

  /// What [funderId] raises, whether that is enough, and its votes.
  List<String> _figures(String? funderId) {
    final s = state;
    final c = content;
    final hypo = bill.copyWith(funderId: funderId);
    final raised = raisedBy(s, c, hypo);
    return [
      if (dealDonorId(funderId) != null)
        raised > 0 ? 'Pays it all' : 'Nothing to pay'
      else if (funderId != null)
        'Raises $raised',
      fitText(s, c, hypo),
      if (funderId != null) 'Votes ${votesText(funderVotes(s, c, funderId))}',
    ];
  }

  /// The election penalty [funderId] would bring, which its votes leave out.
  List<String> _populistLines(String funderId) {
    final t = content.tunables;
    return [
      for (final x in funderPopulist(state, content, bill, funderId))
        x == Stat.jobs
            ? 'Voters punish jobs below ${t.populistJobsBelow}'
            : 'Voters punish a cost of living above ${t.populistCostAbove}',
    ];
  }

  /// What choosing [funderId] does, if the bill passes.
  List<String> _lines(String? funderId) {
    if (funderId == null) return const [];
    final donor = dealDonorId(funderId);
    if (donor == null) {
      return [
        ...taxLines(state, content, content.funder(funderId)),
        ..._populistLines(funderId),
      ];
    }
    final wants = content.donor(donor).demandTag?.replaceAll('_', ' ');
    final who = donorCharacter(state, donor);
    return [
      content.archetype(who.archetypeId).title,
      "No tax. You'll owe them a favour${wants == null ? '' : ' ($wants)'}",
      // This one is hidden too, once the bill passes.
      dealRiskText(state, content, another: true),
    ];
  }
}

/// The bill's clauses, each a button that drops it. Folded away at first:
/// a drop cannot be taken back. Folds again after each one, so that a second
/// tap cannot land on the clause that moved up.
class _DropClause extends StatefulWidget {
  const _DropClause({
    required this.state,
    required this.content,
    required this.onDrop,
  });

  final CareerState state;
  final ContentPack content;
  final ValueChanged<String> onDrop;

  @override
  State<_DropClause> createState() => _DropClauseState();
}

class _DropClauseState extends State<_DropClause> {
  bool _open = false;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Align(
        alignment: Alignment.centerLeft,
        child: MergeSemantics(
          child: Semantics(
            expanded: _open,
            child: TextButton.icon(
              style: const ButtonStyle(
                minimumSize: WidgetStatePropertyAll(Size(44, 44)),
                visualDensity: VisualDensity.standard,
              ),
              onPressed: () => setState(() => _open = !_open),
              icon: Icon(_open ? Icons.expand_less : Icons.expand_more),
              label: const Text('Drop a clause'),
            ),
          ),
        ),
      ),
      if (_open) ...[
        Semantics(
          container: true,
          child: Text(
            "Free, but you can't undo it here.",
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        for (final id in widget.state.currentBill!.clauseIds)
          _row(widget.content.clause(id)),
      ],
    ],
  );

  /// Says that a councillor who wants [clauseId] gone gives no credit for
  /// dropping it here; null when the player knows of none.
  String? _credit(String clauseId) {
    final names = [
      for (final ch in askedToDrop(widget.state, widget.content, clauseId))
        ch.name,
    ];
    if (names.isEmpty) return null;
    final who = names.length == 1
        ? '${names.single} wants'
        : '${names.sublist(0, names.length - 1).join(', ')} and '
              '${names.last} want';
    return '$who this dropped. It only counts if you drop it in a meeting '
        'with them.';
  }

  Widget _row(ClauseDef clause) {
    final cost = publicCostText(clause.budgetCost);
    final credit = _credit(clause.id);
    void drop() {
      if (!_open) return;
      setState(() => _open = false);
      widget.onDrop(clause.id);
    }

    return Semantics(
      key: ValueKey('drop-${clause.id}'),
      container: true,
      button: true,
      label: ['Drop ${clause.title}', cost, ?credit].join('. '),
      excludeSemantics: true,
      onTap: drop,
      child: InkWell(
        onTap: drop,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                const Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: Icon(Icons.remove_circle_outline, size: 20),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 12,
                        children: [Text(clause.title), Text(cost)],
                      ),
                      if (credit != null)
                        Text(
                          credit,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
