/// Word → phoneme lookup for the voice, built offline from espeak-ng
/// (`tool/voice/build_dictionary.py`). Pure Dart: no espeak in the app.
///
/// Three kinds of line: `word<TAB>phonemes` (said on its own),
/// `~word<TAB>phonemes` (said mid-sentence, where small words weaken) and
/// `w1 w2<TAB>phonemes` (how a pair of small words is said together).
library;

import 'dart:convert';
import 'dart:io' show gzip;

class PronunciationDictionary {
  PronunciationDictionary._(this._words, this._weak, this._pairs);

  /// Blank or malformed lines are skipped.
  factory PronunciationDictionary.parse(String tsv) {
    final words = <String, String>{};
    final weak = <String, String>{};
    final pairs = <String, String>{};
    for (final line in const LineSplitter().convert(tsv)) {
      final tab = line.indexOf('\t');
      if (tab <= 0 || tab == line.length - 1) continue;
      final key = _key(line.substring(0, tab));
      final value = line.substring(tab + 1);
      if (key.startsWith('~')) {
        weak[key.substring(1)] = value;
      } else if (key.contains(' ')) {
        pairs[key] = value;
      } else {
        words[key] = value;
      }
    }
    return PronunciationDictionary._(words, weak, pairs);
  }

  factory PronunciationDictionary.fromGzip(List<int> bytes) =>
      PronunciationDictionary.parse(utf8.decode(gzip.decode(bytes)));

  final Map<String, String> _words;
  final Map<String, String> _weak;
  final Map<String, String> _pairs;

  /// Number of plain word entries.
  int get length => _words.length;

  /// The phonemes for [word] said on its own, or null when unknown.
  String? lookup(String word) => _words[_key(word)];

  /// How [word] is said mid-sentence, when that differs from [lookup].
  String? lookupWeak(String word) => _weak[_key(word)];

  /// How [first] followed by [second] is said, when it isn't simply the two
  /// mid-sentence forms (e.g. "in the" → `ɪnðə`).
  String? lookupPair(String first, String second) =>
      _pairs['${_key(first)} ${_key(second)}'];

  static String _key(String word) => word.toLowerCase().replaceAll('’', "'");
}
