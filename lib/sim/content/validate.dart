import 'content.dart';

/// Returns human-readable problems with [p]; empty means valid.
List<String> validateContent(ContentPack p) {
  final problems = <String>[...p.loadProblems];

  void oneOf(String what, String v, Set<String> allowed) {
    if (!allowed.contains(v)) {
      problems.add('$what "$v" is not one of ${allowed.join(', ')}');
    }
  }

  void range(String what, Map<String, int> tags) {
    for (final e in tags.entries) {
      if (e.value < -3 || e.value > 3) {
        problems.add('$what tag "${e.key}" value ${e.value} is outside -3..3');
      }
    }
  }

  void unique(String what, Iterable<String> ids) {
    final seen = <String>{};
    for (final id in ids) {
      if (!seen.add(id)) problems.add('Duplicate $what id "$id"');
    }
  }

  unique('archetype', p.archetypes.map((e) => e.id));
  unique('clause', p.clauses.map((e) => e.id));
  unique('bill', p.bills.map((e) => e.id));
  unique('event', p.events.map((e) => e.id));
  unique('donor', p.donors.map((e) => e.id));
  unique('campaign', p.campaigns.map((e) => e.id));
  unique('codex', p.codex.map((e) => e.id));
  unique('secret', p.secrets.map((e) => e.id));
  unique('faction', p.factions.map((e) => e.id));
  unique('party', p.parties.map((e) => e.id));
  unique('debate question', p.debate.map((e) => e.id));
  unique('background', p.backgrounds.map((e) => e.id));
  unique('funder', p.funders.map((e) => e.id));

  final clauseById = {for (final c in p.clauses) c.id: c};
  final archetypeIds = p.archetypes.map((a) => a.id).toSet();
  final billIds = p.bills.map((b) => b.id).toSet();

  for (final c in p.clauses) {
    range('Clause "${c.id}"', c.tags);
    if (c.isRider) {
      if (c.budgetCost < 0) {
        problems.add(
          'Rider "${c.id}" cost ${c.budgetCost} must not be negative',
        );
      }
    } else if (c.budgetCost < -3 || c.budgetCost > 5) {
      problems.add('Clause "${c.id}" cost ${c.budgetCost} is outside -3..5');
    }
  }

  for (final b in p.bills) {
    oneOf('Bill "${b.id}" sponsor', b.sponsor, {'player', 'rival', 'crisis'});
    for (final id in b.clausePool) {
      if (!clauseById.containsKey(id)) {
        problems.add('Bill "${b.id}" references unknown clause "$id"');
      }
    }
    if (b.minClauses < 1 || b.minClauses > b.maxClauses || b.maxClauses > 5) {
      problems.add(
        'Bill "${b.id}" needs 1 <= minClauses <= maxClauses <= 5 '
        '(got ${b.minClauses}..${b.maxClauses})',
      );
    }
  }

  for (final b in p.bills) {
    if (!b.clausePool.any((id) => clauseById[id]?.isRider == false)) {
      problems.add('Bill "${b.id}" has no non-rider clause in its pool');
    }
    // A bill holds at most one sited clause, so the rest of the pool must
    // be able to fill it.
    final unsited = b.clausePool
        .where(
          (id) =>
              clauseById[id]?.isRider == false && clauseById[id]?.site == null,
        )
        .length;
    if (unsited < b.minClauses) {
      problems.add(
        'Bill "${b.id}" has $unsited unsited non-rider clauses in its pool '
        'but needs ${b.minClauses}',
      );
    }
  }

  for (final e in p.events) {
    if (e.baseWeight <= 0) {
      problems.add('Event "${e.id}" baseWeight ${e.baseWeight} must be > 0');
    }
    final id = e.spawnsBillTemplateId;
    if (id != null && !billIds.contains(id)) {
      problems.add('Event "${e.id}" spawns unknown bill "$id"');
    }
  }

  for (final d in p.donors) {
    if (!archetypeIds.contains(d.archetypeId)) {
      problems.add(
        'Donor "${d.id}" references unknown archetype '
        '"${d.archetypeId}"',
      );
    }
  }

  for (final a in p.archetypes) {
    range('Archetype "${a.id}" agenda', a.agenda);
    // "retired" is assigned at runtime only, never authored.
    oneOf('Archetype "${a.id}" role', a.role, {
      'councillor',
      'donor',
      'journalist',
      'rival',
      'chief',
      'media',
      'moderator',
    });
    if (a.secretChance < 0 || a.secretChance > 1) {
      problems.add(
        'Archetype "${a.id}" secretChance ${a.secretChance} is outside 0..1',
      );
    }
    for (final f in a.fears) {
      oneOf('Archetype "${a.id}" fear', f, {
        'voters',
        'donor',
        'secret',
        'whip',
      });
    }
    // Only a tier-3 seat has a party whip to fear.
    if (a.fears.contains('whip') && a.tiers.any((tier) => tier != 3)) {
      problems.add(
        'Archetype "${a.id}" fear "whip" is for tier-3 archetypes only',
      );
    }
    // A baron has no bill to edit: no clause prices.
    if (a.role == 'media') {
      for (final price in a.prices) {
        if (price.kind == 'cutClauseTag' || price.kind == 'addClauseTag') {
          problems.add(
            'Archetype "${a.id}" is media and cannot have a ${price.kind} '
            'price',
          );
        }
      }
    }
    for (final price in a.prices) {
      oneOf('Archetype "${a.id}" price kind', price.kind, {
        'cutClauseTag',
        'addClauseTag',
        'rider',
        'money',
        'publicSupport',
      });
    }
    for (final price in a.prices) {
      final missing = switch (price.kind) {
        'money' when price.amount == null => 'amount',
        'publicSupport' when price.threshold == null => 'threshold',
        'rider' when price.riderClauseId == null => 'riderClauseId',
        'cutClauseTag' || 'addClauseTag' when price.tag == null => 'tag',
        _ => null,
      };
      if (missing != null) {
        problems.add(
          'Archetype "${a.id}" ${price.kind} price needs a $missing',
        );
      }
    }
    for (final price in a.prices) {
      final tag = price.tag;
      if (tag == null) continue;
      final weight = a.agenda[tag] ?? 0;
      if (price.kind == 'cutClauseTag' && weight >= 0) {
        problems.add(
          'Archetype "${a.id}" wants "$tag" clauses cut but its agenda '
          'does not oppose "$tag"',
        );
      }
      if (price.kind == 'addClauseTag' && weight <= 0) {
        problems.add(
          'Archetype "${a.id}" wants "$tag" clauses added but its agenda '
          'does not favour "$tag"',
        );
      }
    }
    // A journalist's price is only whether money moves them
    // ([Archetype.incorruptible]): they may have none.
    if (a.prices.isEmpty && a.role != 'journalist') {
      problems.add('Archetype "${a.id}" has no prices');
    }
    if (a.fears.isEmpty) problems.add('Archetype "${a.id}" has no fears');
    if (a.namePool.isEmpty) problems.add('Archetype "${a.id}" has no names');
    for (final n in a.namePool) {
      if (!voiceTags.contains(n.voice)) {
        problems.add(
          'Archetype "${a.id}" name "${n.name}" has voice "${n.voice}"; '
          'must be one of ${voiceTags.join(', ')}',
        );
      }
    }
    if (a.bioPool.isEmpty) problems.add('Archetype "${a.id}" has no bios');
    final style = a.voiceStyle;
    if (style != null && (style.trim().isEmpty || style.length > 80)) {
      problems.add('Archetype "${a.id}" voiceStyle must be 1 to 80 characters');
    }
    for (final price in a.prices) {
      final rid = price.riderClauseId;
      if (rid == null) continue;
      final c = clauseById[rid];
      if (c == null) {
        problems.add(
          'Archetype "${a.id}" price references unknown clause '
          '"$rid"',
        );
      } else if (!c.isRider) {
        problems.add('Archetype "${a.id}" price clause "$rid" is not a rider');
      }
    }
  }

  if (p.voices.f.isEmpty || p.voices.m.isEmpty) {
    problems.add('voices.json needs at least one "f" and one "m" speaker');
  }

  for (final role in ['chief', 'journalist']) {
    if (!p.archetypes.any((a) => a.role == role)) {
      problems.add('Need at least 1 $role archetype');
    }
  }

  for (final k in [...outcomeKeys, ...debateKeys]) {
    if ((p.lines.lines[k] ?? const []).isEmpty) {
      problems.add('Outcome key "$k" has no lines');
    }
  }
  // Each intro is its card, then its one-line reminder.
  for (final k in introKeys) {
    final n = (p.lines.lines[k] ?? const []).length;
    if (n != 2) {
      problems.add('Intro key "$k" needs 2 lines (card, reminder), has $n');
    }
  }
  for (final e in p.lines.archetypeOverrides.entries) {
    if (!archetypeIds.contains(e.key)) {
      problems.add('Line override references unknown archetype "${e.key}"');
    }
  }

  for (final c in p.codex) {
    if (c.sources.length < 2) {
      problems.add('Codex entry "${c.id}" needs at least 2 sources');
    }
    for (final src in c.sources) {
      if (!_isHttpUrl(src)) {
        problems.add(
          'Codex entry "${c.id}" source "$src" is not an http(s) URL',
        );
      }
    }
    final trigger = c.trigger;
    final known = trigger.startsWith(codexEndingTrigger)
        ? endingTitleNames.contains(
            trigger.substring(codexEndingTrigger.length),
          )
        : logKindNames.contains(trigger);
    if (!known) {
      problems.add('Codex entry "${c.id}" has unknown trigger "$trigger"');
    }
    if (trigger.startsWith(codexEndingTrigger) &&
        (c.triggerTier != null || c.triggerClauseId != null)) {
      problems.add(
        'Codex entry "${c.id}" has an ending trigger, which takes no trigger '
        'tier or clause',
      );
    }
    final tier = c.triggerTier;
    if (tier != null && (tier < 1 || tier > 3)) {
      problems.add('Codex entry "${c.id}" has trigger tier $tier, not 1..3');
    }
    final clauseId = c.triggerClauseId;
    if (clauseId != null && !clauseById.containsKey(clauseId)) {
      problems.add(
        'Codex entry "${c.id}" triggers on unknown clause "$clauseId"',
      );
    }
  }

  _validateBackgrounds(p, problems);
  _validatePlaces(p, problems);
  _validateFunders(p, problems);

  for (final f in p.factions) {
    range('Faction "${f.id}" agenda', f.agenda);
  }
  for (final x in p.parties) {
    range('Party "${x.id}" agenda', x.agenda);
  }
  _validateTiers(p, problems);

  final t = p.tunables;
  final divisors = {
    'trustToLeanDivisor': t.trustToLeanDivisor,
    'electionMoneyDivisor': t.electionMoneyDivisor,
  };
  for (final e in divisors.entries) {
    if (e.value <= 0) {
      problems.add('Divisor tunable "${e.key}" is ${e.value}; must be > 0');
    }
  }
  final fractions = {
    'appealBackfireChance': t.appealBackfireChance,
    'journalistBase': t.journalistBase,
    'journalistPerHeat': t.journalistPerHeat,
    'journalistMax': t.journalistMax,
    'campaignRepeatDecay': t.campaignRepeatDecay,
    'carryFactor': t.carryFactor,
    'promotionOpinionBlend': t.promotionOpinionBlend,
    'digBaseChance': t.digBaseChance,
    'digPerMoney': t.digPerMoney,
    'digTierPenalty': t.digTierPenalty,
    'digTieBonus': t.digTieBonus,
    'digMaxChance': t.digMaxChance,
    'threatLeakChance': t.threatLeakChance,
    'factionTieChance': t.factionTieChance,
    'rivalDigChance': t.rivalDigChance,
    'leakedChanceBonus': t.leakedChanceBonus,
    'dealPublishChance': t.dealPublishChance,
    'allyShare': t.allyShare,
    for (final (i, v) in t.journalistTierBase.indexed)
      'journalistTierBase[$i]': v,
  };
  for (final e in fractions.entries) {
    if (e.value < 0 || e.value > 1) {
      problems.add('Tunable "${e.key}" ${e.value} is outside 0..1');
    }
  }

  for (final e in {
    'journalistTierBase': t.journalistTierBase.length,
    'electionMoneyCaps': t.electionMoneyCaps.length,
    'siteLeanByClout': t.siteLeanByClout.length,
    'siteTurnout': t.siteTurnout.length,
  }.entries) {
    if (e.value != 3) {
      problems.add(
        'Tunable "${e.key}" needs 3 values, one per tier (got ${e.value})',
      );
    }
  }

  // The journalist only gets sharper as the player climbs: with only the
  // tier base varying by tier, this keeps the chance at any heat
  // non-decreasing from tier 1 to tier 3.
  final bases = t.journalistTierBase;
  for (var i = 1; i < bases.length; i++) {
    if (bases[i] < bases[i - 1]) {
      problems.add(
        'Tunable "journalistTierBase" must not fall from tier $i to '
        'tier ${i + 1} (${bases[i - 1]} > ${bases[i]})',
      );
    }
  }
  final nonNegative = {
    'disgraceSeverityPerTier': t.disgraceSeverityPerTier,
    for (final (i, v) in t.electionMoneyCaps.indexed)
      'electionMoneyCaps[$i]': v,
  };
  for (final e in nonNegative.entries) {
    if (e.value < 0) {
      problems.add('Tunable "${e.key}" is ${e.value}; must be >= 0');
    }
  }

  return problems;
}

/// Unlocks: exactly one background (the activist) is open from the start;
/// the rest unlock at tier 2 or 3, or on reaching an ending title.
void _validateBackgrounds(ContentPack p, List<String> problems) {
  final starts = [
    for (final b in p.backgrounds)
      if (b.unlock.kind == 'start') b.id,
  ];
  if (starts.length != 1) {
    problems.add(
      'Exactly one background must unlock at the start (found '
      '${starts.length})',
    );
  } else if (starts.single != defaultBackgroundId) {
    problems.add(
      'The start background must be "$defaultBackgroundId", not '
      '"${starts.single}"',
    );
  }
  for (final b in p.backgrounds) {
    final u = b.unlock;
    switch (u.kind) {
      case 'start':
        break;
      case 'tier':
        if (u.tier != 2 && u.tier != 3) {
          problems.add(
            'Background "${b.id}" unlock tier ${u.tier} must be 2 or 3',
          );
        }
      case 'title':
        if (u.titles.isEmpty) {
          problems.add('Background "${b.id}" title unlock names no title');
        }
        for (final x in u.titles) {
          if (!endingTitleNames.contains(x)) {
            problems.add(
              'Background "${b.id}" unlock title "$x" is not an ending title',
            );
          }
        }
      default:
        problems.add(
          'Background "${b.id}" unlock kind "${u.kind}" is not one of '
          'start, tier, title',
        );
    }
  }
}

/// The bill sponsors each tier's schedule asks for (crisis slots fall back
/// to a player bill, so crisis bills are optional).
const _scheduledSponsors = ['player', 'rival'];

/// Per-tier pools, tier-2/3 content and the references between them.
void _validateTiers(ContentPack p, List<String> problems) {
  void tiersInRange(String what, List<int> tiers) {
    if (tiers.isEmpty || tiers.any((t) => t < 1 || t > 3)) {
      problems.add('$what tiers $tiers must be non-empty and within 1..3');
    }
  }

  for (final a in p.archetypes) {
    tiersInRange('Archetype "${a.id}"', a.tiers);
  }
  for (final c in p.clauses) {
    tiersInRange('Clause "${c.id}"', c.tiers);
  }
  for (final b in p.bills) {
    tiersInRange('Bill "${b.id}"', b.tiers);
  }
  for (final e in p.events) {
    tiersInRange('Event "${e.id}"', e.tiers);
  }
  for (final d in p.donors) {
    tiersInRange('Donor "${d.id}"', d.tiers);
  }
  for (final c in p.campaigns) {
    tiersInRange('Campaign "${c.id}"', c.tiers);
  }
  for (final s in p.secrets) {
    tiersInRange('Secret "${s.id}"', s.tiers);
    if (s.severity < 1 || s.severity > 3) {
      problems.add('Secret "${s.id}" severity ${s.severity} is outside 1..3');
    }
  }
  for (final q in p.debate) {
    tiersInRange('Debate question "${q.id}"', q.tiers);
  }

  for (var tier = 1; tier <= 3; tier++) {
    final councillors = p
        .archetypesFor(tier)
        .where((a) => a.role == 'councillor')
        .length;
    if (councillors < 4) {
      problems.add(
        'Tier $tier needs at least 4 councillor archetypes '
        '(found $councillors)',
      );
    }
    for (final sponsor in _scheduledSponsors) {
      if (!p.billsFor(tier).any((b) => b.sponsor == sponsor)) {
        problems.add('Tier $tier needs at least 1 $sponsor bill template');
      }
    }
    if (p.eventsFor(tier).isEmpty) {
      problems.add('Tier $tier needs at least 1 event');
    }
    if (!p.worlds.containsKey(tier)) {
      problems.add('world.json has no entry for tier $tier');
    }
  }

  final donorById = {for (final d in p.donors) d.id: d};
  for (var tier = 2; tier <= 3; tier++) {
    final hasFaction = p.factions.any(
      (f) =>
          f.donorIds.any((id) => donorById[id]?.tiers.contains(tier) ?? false),
    );
    if (!hasFaction) {
      problems.add(
        'Tier $tier needs at least 1 faction with a tier-$tier donor',
      );
    }
    if (p.secretsFor(tier).isEmpty) {
      problems.add('Tier $tier needs at least 1 secret');
    }
  }

  if (p.parties.length != 2) {
    problems.add('Need exactly 2 parties (found ${p.parties.length})');
  }
  final tier3 = p.archetypesFor(3);
  for (final role in ['media', 'moderator']) {
    if (!tier3.any((a) => a.role == role)) {
      problems.add('Tier 3 needs at least 1 $role archetype');
    }
  }
  final questions = p.debateFor(3).length;
  if (questions < p.tunables.debateQuestions) {
    problems.add(
      'Tier 3 needs at least ${p.tunables.debateQuestions} debate questions '
      '(found $questions)',
    );
  }
  for (final b in p.bills) {
    final whip = b.whip;
    if (whip != null && !{'yes', 'no', 'free'}.contains(whip)) {
      problems.add('Bill "${b.id}" whip "$whip" is not one of yes, no, free');
    }
    if (whip == null && b.tiers.contains(3)) {
      problems.add('Tier 3 bill "${b.id}" needs a whip');
    }
    // whipFor reads a crisis whip as yes for both parties.
    if (b.sponsor == 'crisis' && whip == 'no') {
      problems.add('Crisis bill "${b.id}" may not whip no');
    }
  }

  // References stay inside a tier: what a tier draws must be drawable there.
  String notIn(List<int> need, List<int> have) => [
    for (final t in need)
      if (!have.contains(t)) t,
  ].join(', ');
  final clauseById = {for (final c in p.clauses) c.id: c};
  final archetypeById = {for (final a in p.archetypes) a.id: a};
  final billById = {for (final b in p.bills) b.id: b};
  for (final b in p.bills) {
    for (final id in b.clausePool) {
      final missing = notIn(b.tiers, clauseById[id]?.tiers ?? b.tiers);
      if (missing.isNotEmpty) {
        problems.add(
          'Bill "${b.id}" uses clause "$id", which is not in tier $missing',
        );
      }
    }
  }
  for (final d in p.donors) {
    final a = archetypeById[d.archetypeId];
    final missing = notIn(d.tiers, a?.tiers ?? d.tiers);
    if (missing.isNotEmpty) {
      problems.add(
        'Donor "${d.id}" uses archetype "${d.archetypeId}", which is not in '
        'tier $missing',
      );
    }
  }
  for (final a in p.archetypes) {
    for (final price in a.prices) {
      final id = price.riderClauseId;
      if (id == null) continue;
      final missing = notIn(a.tiers, clauseById[id]?.tiers ?? a.tiers);
      if (missing.isNotEmpty) {
        problems.add(
          'Archetype "${a.id}" price uses rider "$id", which is not in '
          'tier $missing',
        );
      }
    }
  }
  for (final e in p.events) {
    final id = e.spawnsBillTemplateId;
    if (id == null) continue;
    final missing = notIn(e.tiers, billById[id]?.tiers ?? e.tiers);
    if (missing.isNotEmpty) {
      problems.add(
        'Event "${e.id}" spawns bill "$id", which is not in tier $missing',
      );
    }
  }
  // Councillors at tiers 2 and 3 are tied to any faction, so every faction
  // needs a donor at both.
  for (final f in p.factions) {
    for (var tier = 2; tier <= 3; tier++) {
      if (!f.donorIds.any(
        (id) => donorById[id]?.tiers.contains(tier) ?? false,
      )) {
        problems.add('Faction "${f.id}" has no tier-$tier donor');
      }
    }
  }

  final factionById = {for (final f in p.factions) f.id: f};
  final partyIds = p.parties.map((x) => x.id).toSet();
  for (final d in p.donors) {
    final id = d.factionId;
    if (id == null) continue;
    final f = factionById[id];
    if (f == null) {
      problems.add('Donor "${d.id}" references unknown faction "$id"');
    } else if (!f.donorIds.contains(d.id)) {
      problems.add(
        'Donor "${d.id}" is in faction "$id" but not in its donorIds',
      );
    }
  }
  for (final f in p.factions) {
    for (final id in f.donorIds) {
      final d = donorById[id];
      if (d == null) {
        problems.add('Faction "${f.id}" references unknown donor "$id"');
      } else if (d.factionId != f.id) {
        problems.add(
          'Faction "${f.id}" lists donor "$id" whose factionId is '
          '"${d.factionId}"',
        );
      }
    }
  }
  for (final a in p.archetypes) {
    final id = a.partyId;
    if (id != null && !partyIds.contains(id)) {
      problems.add('Archetype "${a.id}" references unknown party "$id"');
    }
  }
}

/// Tags in [p] outside [known]: archetype, faction and party agendas, clause
/// tags, price tags, donor demands and debate topics. The shipped content
/// must use [agendaTags]; test packs may bring their own vocabulary.
List<String> unknownTags(ContentPack p, {Set<String> known = agendaTags}) {
  final problems = <String>[];
  void check(String where, Iterable<String?> tags) {
    for (final tag in tags) {
      if (tag != null && !known.contains(tag)) {
        problems.add('$where uses unknown tag "$tag"');
      }
    }
  }

  for (final a in p.archetypes) {
    check('Archetype "${a.id}" agenda', a.agenda.keys);
    check('Archetype "${a.id}" price', a.prices.map((x) => x.tag));
  }
  for (final c in p.clauses) {
    check('Clause "${c.id}"', c.tags.keys);
  }
  for (final d in p.donors) {
    check('Donor "${d.id}" demand', [d.demandTag]);
  }
  for (final f in p.funders) {
    check('Funder "${f.id}"', f.tags.keys);
  }
  for (final f in p.factions) {
    check('Faction "${f.id}" agenda', f.agenda.keys);
  }
  for (final x in p.parties) {
    check('Party "${x.id}" agenda', x.agenda.keys);
  }
  for (final q in p.debate) {
    check('Debate question "${q.id}" topic', [q.topicTag]);
  }
  return problems;
}

/// Whether [s] is a bare absolute http(s) URL with a host.
bool _isHttpUrl(String s) {
  final u = Uri.tryParse(s);
  return u != null &&
      (u.scheme == 'http' || u.scheme == 'https') &&
      u.host.isNotEmpty &&
      !s.contains(' ');
}

/// Funders: a real raise, no gain in opinion, a rebate of a real funder, and
/// places for them to move.
void _validateFunders(ContentPack p, List<String> problems) {
  if (p.funders.isNotEmpty && p.places.isEmpty) {
    problems.add('Funders need places: this pack has none');
  }
  final ids = p.funders.map((f) => f.id).toSet();
  for (final f in p.funders) {
    if (f.raises < 1) {
      problems.add('Funder "${f.id}" raises ${f.raises}; must be at least 1');
    }
    if (f.opinion > 0) {
      problems.add('Funder "${f.id}" opinion ${f.opinion} must not be above 0');
    }
    final base = f.rebateOf;
    if (base != null && !ids.contains(base)) {
      problems.add('Funder "${f.id}" is a rebate of unknown funder "$base"');
    }
  }
}

/// Places: four to a tier, voters totalling 100; sites well formed.
void _validatePlaces(ContentPack p, List<String> problems) {
  final seen = <String>{};
  for (final pl in p.places) {
    if (!seen.add(pl.id)) problems.add('Duplicate place id "${pl.id}"');
    if (pl.tier < 1 || pl.tier > 3) {
      problems.add('Place "${pl.id}" tier ${pl.tier} is outside 1..3');
    }
    if (pl.clout < 1 || pl.clout > 3) {
      problems.add('Place "${pl.id}" clout ${pl.clout} is outside 1..3');
    }
    if (pl.burden < 0 || pl.burden > 5) {
      problems.add('Place "${pl.id}" burden ${pl.burden} is outside 0..5');
    }
  }
  for (var tier = 1; tier <= 3; tier++) {
    final here = p.placesFor(tier);
    if (here.isEmpty) continue;
    if (here.length != 4) {
      problems.add('Tier $tier needs exactly 4 places (found ${here.length})');
    }
    final voters = here.fold<int>(0, (a, pl) => a + pl.voters);
    if (voters != 100) {
      problems.add('Tier $tier place voters total $voters; must be 100');
    }
  }
  for (final c in p.clauses) {
    final site = c.site;
    if (site == null) continue;
    if (site.size < 1 || site.size > 3) {
      problems.add('Clause "${c.id}" site size ${site.size} is outside 1..3');
    }
    if (site.noun.trim().isEmpty) {
      problems.add('Clause "${c.id}" site has an empty noun');
    }
    if (c.isRider) problems.add('Clause "${c.id}" is a rider and has a site');
  }
  final placeIds = p.places.map((pl) => pl.id).toSet();
  for (final a in p.archetypes) {
    for (final id in a.places) {
      if (!placeIds.contains(id)) {
        problems.add('Archetype "${a.id}" lists unknown place "$id"');
      }
    }
  }
}
