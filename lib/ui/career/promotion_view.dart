import 'package:flutter/material.dart';

import '../../game/profile.dart';
import '../../game/unlocks.dart';
import '../../sim/content/content.dart';
import '../../sim/model/career.dart';
import '../../sim/model/world.dart';
import '../../sim/rules/places.dart';
import '../../sim/rules/promotion.dart';
import 'greybox.dart';

/// The way up after a won election: the term's score against its targets,
/// what carries up, and the new seat with its chamber. The new chamber is
/// the one `promote` will seat (the sim is pure, so the preview is exact).
/// With the [profile], it also names the backgrounds the new seat unlocks.
class PromotionView extends StatelessWidget {
  const PromotionView({
    required this.state,
    required this.content,
    required this.onPromote,
    this.profile,
    super.key,
  });

  final CareerState state;
  final ContentPack content;
  final VoidCallback onPromote;

  /// The saved profile; null while it loads (then no unlocks are shown).
  final Profile? profile;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final c = content;
    final tt = Theme.of(context).textTheme;
    final next = promoteCareer(s, c);
    final p = profile;
    final unlocked = p == null
        ? const <BackgroundDef>[]
        : newlyUnlocked(p, recordPromotion(p, next), c);
    final score = s.tierScores.isEmpty ? 0 : s.tierScores.last.round();
    String name(String id) =>
        s.characters.where((x) => x.id == id).firstOrNull?.name ?? id;
    final ious = [
      for (final i in s.ious)
        if (!i.calledIn) i,
    ];
    final burdens = whoLivesWithIt(s, tier: s.tier, blamedOnly: true);
    final open = [
      for (final e in s.evidence)
        if (!e.published && !e.buried) e,
    ];
    // Someone the player has dealt with before, in a seat or a donor's shoes.
    bool known(SimCharacter ch) =>
        s.characters.any((x) => x.id == ch.id && x.role != 'retired');
    final chamber = [
      for (final ch in council(next))
        if (ch.id != next.playerId) ch,
    ];
    final donors = [
      for (final ch in next.characters)
        if (ch.role == 'donor') ch,
    ];
    Widget face(SimCharacter ch) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text(
        [
          nameWithRole(next, ch),
          c.archetype(ch.archetypeId).title,
          if (known(ch)) 'You know them',
        ].join(' · '),
        key: ValueKey('face-${ch.id}'),
      ),
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Re-elected', style: tt.headlineMedium),
          for (final b in unlocked) ...[
            Text('Unlocked: ${b.title}'),
            const Text('Pick it when you start your next career.'),
          ],
          Section(
            title: 'Your term on the ${seatName(s.tier)}',
            children: [
              Text('World fixed: $score% of the way to the targets'),
              for (final stat in sustainabilityStats)
                Text(
                  '${statLabel(stat)}: ${s.world[stat].round()} '
                  '(target ${s.worldTarget[stat].round()})',
                ),
            ],
          ),
          Section(
            title: 'What carries up',
            children: [
              Text(
                s.rivalDestroyed
                    ? 'Your rival is finished.'
                    : 'Your rival, ${name(s.rivalId)}, climbs with you.',
              ),
              if (ious.isEmpty) const Text('No favours outstanding.'),
              for (final i in ious)
                Text(
                  i.debtorId == s.playerId
                      ? 'You owe ${name(i.creditorId)} a favour'
                      : '${name(i.debtorId)} owes you a favour',
                ),
              Text(
                open.isEmpty
                    ? 'Nothing on the record that could still come out.'
                    : '${open.length} ${open.length == 1 ? 'thing' : 'things'} '
                          'on the record that could still come out.',
              ),
            ],
          ),
          if (burdens.isNotEmpty)
            Section(
              title: 'What follows you',
              children: [for (final e in burdens) Text(livesWithText(e, c))],
            ),
          Section(
            title: 'Your new seat: ${seatName(next.tier)}',
            children: [
              Text(mapLabel(next.tier)),
              const SizedBox(height: 6),
              Text('The chamber', style: tt.titleSmall),
              for (final ch in chamber) face(ch),
              if (donors.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text('Donors', style: tt.titleSmall),
                for (final ch in donors) face(ch),
              ],
            ],
          ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: onPromote,
            child: Text('Take your seat on the ${seatName(next.tier)}'),
          ),
        ],
      ),
    );
  }
}
