import '../content/content.dart';
import '../model/career.dart';
import '../rng.dart';

/// Salts the stream places are dealt from, so seating councillors draws
/// nothing from the career's own stream: every seed keeps its cast, bills
/// and events. Mixed with the seed and the tier.
const placesSalt = 0x91ACE5;

/// A fresh state for each of [tier]'s places: its starting burden, no mood.
/// Empty when the pack has no places for the tier.
Map<String, PlaceState> startPlaces(ContentPack c, int tier) => {
  for (final p in c.placesFor(tier)) p.id: PlaceState(burden: p.burden),
};

/// [councillors] seated at [tier]'s places, one each. A councillor whose
/// archetype lists a free place takes one of those (in councillor order);
/// the rest are dealt what remains. Draws only from [rng].
List<SimCharacter> assignPlaces(
  List<SimCharacter> councillors,
  ContentPack c,
  int tier,
  SimRng rng,
) {
  final free = [for (final p in c.placesFor(tier)) p.id];
  if (free.isEmpty) return councillors;
  final seat = <String, String>{};
  for (final ch in councillors) {
    final home = [
      for (final a in c.archetypes.where((a) => a.id == ch.archetypeId))
        for (final id in a.places)
          if (free.contains(id)) id,
    ];
    if (home.isEmpty) continue;
    final id = rng.pick(home);
    free.remove(id);
    seat[ch.id] = id;
  }
  for (final ch in councillors) {
    if (seat.containsKey(ch.id) || free.isEmpty) continue;
    final id = rng.pick(free);
    free.remove(id);
    seat[ch.id] = id;
  }
  return [for (final ch in councillors) ch.copyWith(placeId: seat[ch.id])];
}
