import '../content/content.dart';
import '../model/career.dart';

/// Ids of Codex entries whose trigger `LogKind` appears in the career log.
List<String> unlockCodex(CareerState s, ContentPack c) {
  final seen = {for (final e in s.log) e.kind.name};
  return [
    for (final entry in c.codex)
      if (seen.contains(entry.trigger)) entry.id,
  ];
}
