import 'dart:convert';

import '../model/career.dart';
import '../model/world.dart';
import 'content.dart';
import 'tunables.dart';

/// The content files a pack is parsed from, without the `.json` suffix.
const contentFileNames = [
  'archetypes',
  'clauses',
  'bills',
  'events',
  'donors',
  'campaigns',
  'codex',
  'lines',
  'tunables',
  'world',
  'voices',
  'secrets',
  'factions',
  'parties',
  'debate',
  'backgrounds',
  'places',
  'funders',
];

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
  final rawBackgrounds = (read('backgrounds.json') as List)
      .cast<Map<String, dynamic>>();
  final effectKeys = const BackgroundEffects().toJson().keys.toSet();
  final loadProblems = [
    for (final k in rawTunables.keys)
      if (!expected.contains(k)) 'tunables.json has unknown key "$k"',
    for (final k in expected)
      if (!rawTunables.containsKey(k)) 'tunables.json is missing key "$k"',
    for (final b in rawBackgrounds)
      for (final k in (b['effects'] as Map<String, dynamic>? ?? {}).keys)
        if (!effectKeys.contains(k))
          'Background "${b['id']}" has unknown effect "$k"',
  ];

  ({WorldStats start, WorldStats target}) world(Map<String, dynamic> w) => (
    start: WorldStats.fromJson(w['start'] as Map<String, dynamic>),
    target: WorldStats.fromJson(w['target'] as Map<String, dynamic>),
  );
  final worldJson = read('world.json');
  final worldTiers = worldJson is Map<String, dynamic>
      ? worldJson['tiers']
      : null;
  if (worldTiers is! Map<String, dynamic>) {
    throw const FormatException(
      'world.json must be {"tiers": {"1": {"start", "target"}, ...}}',
    );
  }
  for (final key in worldTiers.keys) {
    final tier = int.tryParse(key);
    if (tier == null || tier < 1 || tier > 3) {
      throw FormatException('world.json has tier key "$key"; must be 1..3');
    }
  }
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
    worlds: {
      for (final MapEntry(:key, :value) in worldTiers.entries)
        int.parse(key): world(value as Map<String, dynamic>),
    },
    secrets: list('secrets.json', SecretDef.fromJson),
    factions: list('factions.json', FactionDef.fromJson),
    parties: list('parties.json', PartyDef.fromJson),
    debate: list('debate.json', DebateQuestion.fromJson),
    places: list('places.json', PlaceDef.fromJson),
    funders: list('funders.json', FunderDef.fromJson),
    backgrounds: [for (final b in rawBackgrounds) BackgroundDef.fromJson(b)],
    voices: VoiceCast.fromJson(read('voices.json') as Map<String, dynamic>),
    loadProblems: loadProblems,
  );
}
