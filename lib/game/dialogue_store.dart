import '../sim/model/career.dart';

/// The key of the exchange at [index] of the transcript of the meeting with
/// [characterId] in [week].
String exchangeKey(int week, String characterId, int index) =>
    'w$week:$characterId:$index';

/// The key of the player's own words for the exchange keyed [exchangeKey].
String playerWordsKey(String exchangeKey) => 'you:$exchangeKey';

/// AI-written lines beside the save: exchange key to the character's line,
/// and [playerWordsKey] to what the player said. The sim never reads it.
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

  DialogueStore withLines(Map<String, String> more) =>
      DialogueStore({...lines, ...more});

  Map<String, dynamic> toJson() => lines;
}
