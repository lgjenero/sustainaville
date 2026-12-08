import '../content/content.dart';
import '../model/career.dart';

/// Ids of Codex entries whose trigger `LogKind` appears in the career log;
/// an entry with a `triggerClauseId` needs a log entry about that clause.
List<String> unlockCodex(CareerState s, ContentPack c) {
  bool seen(CodexEntry entry) => s.log.any(
    (e) =>
        e.kind.name == entry.trigger &&
        (entry.triggerClauseId == null ||
            e.data['clauseId'] == entry.triggerClauseId),
  );
  return [
    for (final entry in c.codex)
      if (seen(entry)) entry.id,
  ];
}
