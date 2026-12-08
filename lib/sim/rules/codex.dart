import '../content/content.dart';
import '../model/career.dart';
import 'ending.dart';

/// Ids of Codex entries this career unlocks: those whose trigger `LogKind`
/// appears in the career log, and, given the career's ending [title], those
/// triggered by that title (`ending:<title>`). An entry with a
/// `triggerClauseId` needs a log entry about that clause; one with a
/// `triggerTier`, a log entry from that tier.
List<String> unlockCodex(CareerState s, ContentPack c, {EndingTitle? title}) {
  bool logged(CodexEntry entry) => s.log.any(
    (e) =>
        e.kind.name == entry.trigger &&
        (entry.triggerTier == null || e.tier == entry.triggerTier) &&
        (entry.triggerClauseId == null ||
            e.data['clauseId'] == entry.triggerClauseId),
  );
  bool unlocked(CodexEntry entry) =>
      (title != null && entry.trigger == '$codexEndingTrigger${title.name}') ||
      logged(entry);
  return [
    for (final entry in c.codex)
      if (unlocked(entry)) entry.id,
  ];
}
