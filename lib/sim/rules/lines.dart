import '../content/content.dart';
import '../rng.dart';

/// Picks a line for [outcomeKey]: the archetype's override list if it has one,
/// else the generic list. Fills `{name}`, `{clause}`, `{amount}` and
/// `{title}` (how the player is addressed: `seatTitle` of their tier) from
/// [slots]; unfilled `{slot}` placeholders are removed.
String renderLine(
  LineBank bank,
  String archetypeId,
  String outcomeKey,
  Map<String, String> slots,
  SimRng rng,
) {
  final override = bank.archetypeOverrides[archetypeId]?[outcomeKey];
  final pool = (override != null && override.isNotEmpty)
      ? override
      : bank.lines[outcomeKey];
  if (pool == null || pool.isEmpty) {
    throw ArgumentError.value(outcomeKey, 'outcomeKey', 'no lines');
  }
  var line = rng.pick(pool);
  for (final e in slots.entries) {
    line = line.replaceAll('{${e.key}}', e.value);
  }
  return line.replaceAll(RegExp(r'\{[a-z]+\}'), '');
}
