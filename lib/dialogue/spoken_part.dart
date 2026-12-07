/// What of a hand-written line a character says aloud.
library;

/// Narration, then the character's quoted words: "Dennis nods. 'Fine.'"
/// Apostrophes inside the quote are fine; it must close the line.
final RegExp _narratedQuote = RegExp(r"^(.*?[.!?])\s+'(.+)'$");

/// The words [line] has the character called [name] say: the quote of a
/// narration-then-quote line, nothing (null) for narration alone (a line
/// that starts with their name and quotes nothing), and plain speech
/// unchanged.
String? spokenPart(String line, String name) {
  final text = line.trim();
  final quoted = _narratedQuote.firstMatch(text);
  if (quoted != null) return quoted.group(2)!.trim();
  if (name.isNotEmpty && text.startsWith(name)) return null;
  return text;
}
