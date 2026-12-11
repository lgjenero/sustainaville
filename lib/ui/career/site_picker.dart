import 'package:flutter/material.dart';

import '../../sim/content/content.dart';
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import '../../sim/rules/lean.dart';
import '../../sim/rules/places.dart';
import 'choice_row.dart';
import 'greybox.dart';

/// Where the bill's sited clause goes: one row per place with what it costs
/// the player. Tappable (a [ChooseSite] to [onAction]) while the player may
/// still choose; otherwise, and with a null [onAction], read-only and showing
/// only the place it goes to. Nothing when there is no sited clause or no
/// places.
class SitePicker extends StatelessWidget {
  const SitePicker({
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
    final clause = bill == null ? null : sitedClause(s, c, bill);
    if (bill == null || clause == null) return const SizedBox.shrink();
    final at = siteOf(s, c, bill);
    final choose = onAction != null && canChooseSite(s, c);
    final noun = clause.site!.noun;
    final suggested = choose ? suggestedSite(s, c, bill) : null;
    final rows = [
      for (final p in c.placesFor(s.tier))
        if (s.places.containsKey(p.id) && (choose || p.id == at))
          _SiteRow(
            key: ValueKey('site-${p.id}'),
            state: s,
            content: c,
            clause: clause,
            place: p,
            chosen: p.id == at,
            suggested: p.id == suggested,
            rival: bill.sponsor == 'rival',
            interactive: choose,
            onTap: choose && p.id != at
                ? () => onAction!(PlayerAction.chooseSite(p.id))
                : null,
          ),
    ];
    if (rows.isEmpty) return const SizedBox.shrink();
    return Section(
      title: choose ? 'Where does the $noun go?' : 'Where the $noun goes',
      children: rows,
    );
  }
}

/// "Few will fight it", "Some will fight it", "Will fight hard"; for a
/// benefit "Few / Some / Many will thank you". [clout] is the effective one.
String _cloutText(SiteKind kind, int clout) => kind == SiteKind.benefit
    ? const [
        'Few will thank you',
        'Some will thank you',
        'Many will thank you',
      ][clout - 1]
    : const [
        'Few will fight it',
        'Some will fight it',
        'Will fight hard',
      ][clout - 1];

String _burdenText(int burden) => burden <= 0
    ? 'Nothing dumped here'
    : burden <= 2
    ? 'Some already'
    : 'A lot already';

class _SiteRow extends StatelessWidget {
  const _SiteRow({
    required this.state,
    required this.content,
    required this.clause,
    required this.place,
    required this.chosen,
    required this.suggested,
    required this.rival,
    required this.interactive,
    required this.onTap,
    super.key,
  });

  final CareerState state;
  final ContentPack content;
  final ClauseDef clause;
  final PlaceDef place;
  final bool chosen;

  /// The place the chief of staff suggests, whichever is chosen.
  final bool suggested;

  /// A rival's bill: the player answers for it only by voting yes.
  final bool rival;

  /// Whether the picker is open: the row is a button, tapped or not.
  final bool interactive;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final c = content;
    final kind = clause.site!.kind;
    final tt = Theme.of(context).textTheme;
    final small = tt.bodySmall;
    final burden = s.places[place.id]!.burden;
    final clout = effectiveClout(s, c, place.id);
    final ifYes = rival ? ' if you vote yes' : '';
    final votes = 'Votes ${votesText(siteVotes(s, c, clause, place.id))}$ifYes';
    final t = c.tunables;
    // Costs that follow the player's blame: spelt out before they commit.
    final after = placeAfterSite(s, c, clause, place.id, blamed: true);
    final risks = [
      if (siteLeavesEvidence(
        t,
        kind,
        blamed: true,
        clout: clout,
        burden: burden,
      ))
        'The Courier may look into it$ifYes',
      if (canOrganise(t, after)) 'People there may organise$ifYes',
    ];
    final air = kind == SiteKind.pollution
        ? siteAirCost(s, c, clause, place.id)
        : null;
    // Extra: the bill's projected impact does not count it.
    final airText = air == null
        ? null
        : air == 0
        ? 'Extra air 0'
        : 'Extra air −${air.toStringAsFixed(1)}';
    final holder = council(s).where((ch) => ch.placeId == place.id).firstOrNull;
    final known = holder == null ? null : visibleStep(s, c, holder.id);
    final lean = known == null
        ? '?'
        : '${leanSymbol(known)} ${leanWords(known)}';
    final fight = _cloutText(kind, clout);
    // Why, in votes: the suggestion is the cheap answer, not the right one.
    final hint = !suggested
        ? null
        : 'Your chief of staff suggests here: '
              '${kind == SiteKind.benefit ? 'most votes won' : 'fewest votes lost'}';
    final label = [
      place.name,
      ?hint,
      '${place.voters}% of voters',
      fight,
      _burdenText(burden),
      votes,
      ?airText,
      ...risks,
      if (holder != null) '${holder.name}, lean $lean',
    ].join('. ');
    return ChoiceRow(
      label: label,
      chosen: chosen,
      interactive: interactive,
      onTap: onTap,
      children: [
        Wrap(
          spacing: 12,
          children: [
            Text(
              place.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text('${place.voters}% of voters'),
          ],
        ),
        Text(place.blurb, style: small),
        if (hint != null) Text(hint, style: small),
        Wrap(
          spacing: 12,
          children: [
            Text(fight),
            Text(_burdenText(burden)),
            Text(votes),
            if (airText != null) Text(airText),
          ],
        ),
        for (final r in risks) Text(r, style: small),
        if (holder != null)
          Wrap(
            spacing: 8,
            children: [
              Text(nameWithRole(s, holder), style: small),
              Text(lean, key: ValueKey('site-lean-${place.id}'), style: small),
            ],
          ),
      ],
    );
  }
}
