import '../sim/content/content.dart';
import '../sim/model/career.dart';

/// The key of the exchange at [index] of the transcript of the meeting
/// numbered [ordinal] (`MeetingState.ordinal`).
String exchangeKey(int ordinal, int index) => 'm$ordinal:$index';

/// The key of the player's own words for the exchange keyed [exchangeKey].
String playerWordsKey(String exchangeKey) => 'you:$exchangeKey';

/// The key of [characterId]'s re-voiced bio.
String bioKey(String characterId) => 'bio:$characterId';

/// The key of the reworded news of [eventId] in [week] of [tier]: an event
/// that came round again in another week gets its own line. Tier-1 keys keep
/// their M2 form, so stored text still matches.
String newsKey(int week, String eventId, {int tier = 1}) =>
    tier == 1 ? 'news:w$week:$eventId' : 'news:t$tier:w$week:$eventId';

/// The [bioKey]s of characters of [before] whose role or archetype [after]
/// changed: a councillor back as a donor, or retired.
List<String> rerolledBioKeys(CareerState before, CareerState after) {
  final was = {for (final ch in before.characters) ch.id: ch};
  return [
    for (final ch in after.characters)
      if (was[ch.id] case final old?
          when old.role != ch.role || old.archetypeId != ch.archetypeId)
        bioKey(ch.id),
  ];
}

/// AI-written lines beside the save: exchange key to the character's line,
/// [playerWordsKey] to what the player said, and the run's flavour
/// ([bioKey], [newsKey]). The sim never reads it.
class DialogueStore {
  const DialogueStore([this.lines = const {}]);

  factory DialogueStore.fromJson(Map<String, dynamic> json) => DialogueStore({
    for (final e in json.entries)
      if (e.value is String) e.key: e.value as String,
  });

  final Map<String, String> lines;

  String? operator [](String key) => lines[key];

  /// The line to show for [exchange]: the AI's when stored, else the
  /// hand-written one.
  String displayLine(Exchange exchange, String key) =>
      lines[key] ?? exchange.line;

  /// [ch]'s bio: re-voiced when stored, else the hand-written one.
  String bioOf(SimCharacter ch) => lines[bioKey(ch.id)] ?? ch.bio;

  /// The news text of [event] in [week] of [tier]: reworded when stored,
  /// else the hand-written one.
  String newsOf(int week, EventDef event, {int tier = 1}) =>
      lines[newsKey(week, event.id, tier: tier)] ?? event.text;

  DialogueStore withLines(Map<String, String> more) =>
      DialogueStore({...lines, ...more});

  /// This store without [keys].
  DialogueStore without(Iterable<String> keys) {
    final drop = keys.toSet();
    return DialogueStore({
      for (final e in lines.entries)
        if (!drop.contains(e.key)) e.key: e.value,
    });
  }

  Map<String, dynamic> toJson() => lines;
}
