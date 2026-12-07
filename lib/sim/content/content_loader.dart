import 'dart:convert';

import '../model/world.dart';
import 'content.dart';
import 'tunables.dart';

/// Parses a content pack from raw JSON file contents keyed by file name
/// (`archetypes.json`, `clauses.json`, ...). Pure: performs no I/O.
ContentPack parseContent(Map<String, String> filesByName) {
  dynamic read(String name) {
    final raw = filesByName[name];
    if (raw == null) throw FormatException('Missing content file $name');
    return jsonDecode(raw);
  }

  List<T> list<T>(String name, T Function(Map<String, dynamic>) f) => [
    for (final e in read(name) as List) f(e as Map<String, dynamic>),
  ];

  final rawTunables = read('tunables.json') as Map<String, dynamic>;
  final expected = Tunables().toJson().keys.toSet();
  final loadProblems = [
    for (final k in rawTunables.keys)
      if (!expected.contains(k)) 'tunables.json has unknown key "$k"',
    for (final k in expected)
      if (!rawTunables.containsKey(k)) 'tunables.json is missing key "$k"',
  ];

  final world = read('world.json') as Map<String, dynamic>;
  return ContentPack(
    archetypes: list('archetypes.json', Archetype.fromJson),
    clauses: list('clauses.json', ClauseDef.fromJson),
    bills: list('bills.json', BillTemplate.fromJson),
    events: list('events.json', EventDef.fromJson),
    donors: list('donors.json', DonorDef.fromJson),
    campaigns: list('campaigns.json', CampaignDef.fromJson),
    codex: list('codex.json', CodexEntry.fromJson),
    lines: LineBank.fromJson(read('lines.json') as Map<String, dynamic>),
    tunables: Tunables.fromJson(rawTunables),
    tier1Start: WorldStats.fromJson(
      world['tier1Start'] as Map<String, dynamic>,
    ),
    tier1Target: WorldStats.fromJson(
      world['tier1Target'] as Map<String, dynamic>,
    ),
    voices: VoiceCast.fromJson(read('voices.json') as Map<String, dynamic>),
    loadProblems: loadProblems,
  );
}
