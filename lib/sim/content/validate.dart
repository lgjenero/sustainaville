import 'content.dart';

/// Returns human-readable problems with [p]; empty means valid.
List<String> validateContent(ContentPack p) {
  final problems = <String>[];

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

  final clauseById = {for (final c in p.clauses) c.id: c};
  final archetypeIds = p.archetypes.map((a) => a.id).toSet();
  final billIds = p.bills.map((b) => b.id).toSet();

  for (final b in p.bills) {
    for (final id in b.clausePool) {
      if (!clauseById.containsKey(id)) {
        problems.add('Bill "${b.id}" references unknown clause "$id"');
      }
    }
    if (b.minClauses < 1 || b.minClauses > b.maxClauses || b.maxClauses > 5) {
      problems.add('Bill "${b.id}" needs 1 <= minClauses <= maxClauses <= 5 '
          '(got ${b.minClauses}..${b.maxClauses})');
    }
  }

  for (final e in p.events) {
    final id = e.spawnsBillTemplateId;
    if (id != null && !billIds.contains(id)) {
      problems.add('Event "${e.id}" spawns unknown bill "$id"');
    }
  }

  for (final d in p.donors) {
    if (!archetypeIds.contains(d.archetypeId)) {
      problems.add('Donor "${d.id}" references unknown archetype '
          '"${d.archetypeId}"');
    }
  }

  for (final a in p.archetypes) {
    if (a.prices.isEmpty) problems.add('Archetype "${a.id}" has no prices');
    if (a.fears.isEmpty) problems.add('Archetype "${a.id}" has no fears');
    if (a.namePool.isEmpty) problems.add('Archetype "${a.id}" has no names');
    if (a.bioPool.isEmpty) problems.add('Archetype "${a.id}" has no bios');
    for (final price in a.prices) {
      final rid = price.riderClauseId;
      if (rid == null) continue;
      final c = clauseById[rid];
      if (c == null) {
        problems.add('Archetype "${a.id}" price references unknown clause '
            '"$rid"');
      } else if (!c.isRider) {
        problems.add('Archetype "${a.id}" price clause "$rid" is not a rider');
      }
    }
  }

  for (final k in outcomeKeys) {
    if ((p.lines.lines[k] ?? const []).isEmpty) {
      problems.add('Outcome key "$k" has no lines');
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
    if (!logKindNames.contains(c.trigger)) {
      problems.add('Codex entry "${c.id}" has unknown trigger "${c.trigger}"');
    }
  }

  return problems;
}
