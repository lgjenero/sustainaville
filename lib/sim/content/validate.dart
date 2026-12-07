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

  final clauseById = {for (final c in p.clauses) c.id: c};
  final archetypeIds = p.archetypes.map((a) => a.id).toSet();
  final billIds = p.bills.map((b) => b.id).toSet();

  for (final c in p.clauses) {
    range('Clause "${c.id}"', c.tags);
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

  for (final sponsor in ['player', 'rival']) {
    if (!p.bills.any((b) => b.sponsor == sponsor)) {
      problems.add('Need at least 1 $sponsor bill template');
    }
  }
  for (final b in p.bills) {
    if (!b.clausePool.any((id) => clauseById[id]?.isRider == false)) {
      problems.add('Bill "${b.id}" has no non-rider clause in its pool');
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
    oneOf('Archetype "${a.id}" role', a.role, {
      'councillor',
      'donor',
      'journalist',
      'rival',
      'chief',
    });
    for (final f in a.fears) {
      oneOf('Archetype "${a.id}" fear', f, {'voters', 'donor', 'secret'});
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
    if (a.prices.isEmpty) problems.add('Archetype "${a.id}" has no prices');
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

  final councillors = p.archetypes.where((a) => a.role == 'councillor').length;
  if (councillors < 4) {
    problems.add('Need at least 4 councillor archetypes (found $councillors)');
  }
  for (final role in ['chief', 'journalist']) {
    if (!p.archetypes.any((a) => a.role == role)) {
      problems.add('Need at least 1 $role archetype');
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
  };
  for (final e in fractions.entries) {
    if (e.value < 0 || e.value > 1) {
      problems.add('Tunable "${e.key}" ${e.value} is outside 0..1');
    }
  }

  return problems;
}
