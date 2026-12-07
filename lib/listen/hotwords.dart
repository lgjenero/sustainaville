/// The words the recogniser is told to listen for in a meeting: the other
/// characters' names, the clause titles on the bill and in its pool, and the
/// words of the moves the player can make. One upper-case phrase each, the
/// recogniser's hotword format.
library;

import '../sim/content/content.dart';
import '../sim/model/career.dart';

/// Words that name moves and are easily misheard as commoner ones.
const List<String> moveHotwords = ['FAVOUR', 'ENDORSE', 'CAMPAIGN', 'RIDER'];

/// Accented letters the recogniser's English vocabulary spells plainly.
const Map<String, String> _plain = {
  'À': 'A', 'Á': 'A', 'Â': 'A', 'Ã': 'A', 'Ä': 'A', 'Å': 'A', 'Æ': 'AE', //
  'Ç': 'C', 'È': 'E', 'É': 'E', 'Ê': 'E', 'Ë': 'E', 'Ì': 'I', 'Í': 'I',
  'Î': 'I', 'Ï': 'I', 'Ñ': 'N', 'Ò': 'O', 'Ó': 'O', 'Ô': 'O', 'Õ': 'O',
  'Ö': 'O', 'Ø': 'O', 'Œ': 'OE', 'Ù': 'U', 'Ú': 'U', 'Û': 'U', 'Ü': 'U',
  'Ý': 'Y', 'Ÿ': 'Y', 'ß': 'SS', '’': "'",
};

String _clean(String s) => s
    .toUpperCase()
    .split('')
    .map((ch) => _plain[ch] ?? ch)
    .join()
    .replaceAll(RegExp(r"[^A-Z' ]"), ' ')
    .replaceAll(RegExp(r' +'), ' ')
    .trim();

List<String> hotwordsFor(CareerState s, ContentPack c) {
  final bill = s.currentBill;
  final pool = [
    if (bill != null)
      for (final t in c.bills)
        if (t.id == bill.templateId) ...t.clausePool,
  ];
  final phrases = <String>[
    // Not the player's own name ("You").
    for (final ch in s.characters)
      if (ch.id != s.playerId) ...[ch.name, ...ch.name.split(' ')],
    if (bill != null)
      for (final id in {...bill.clauseIds, ...bill.riderClauseIds, ...pool})
        c.clause(id).title,
    ...moveHotwords,
  ];
  return {for (final p in phrases) _clean(p)}
      .where((p) => p.isNotEmpty)
      .toList();
}
