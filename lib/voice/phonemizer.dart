/// Text → the token sentences the Piper `en_GB-vctk-medium` voice reads,
/// without espeak: normalise, segment the way piper does, look words up.
library;

import 'package:sustainaville/voice/letter_to_sound.dart';
import 'package:sustainaville/voice/normalizer.dart';
import 'package:sustainaville/voice/pronunciation_dictionary.dart';
import 'package:sustainaville/voice/tokens.dart';

final RegExp _sentence = RegExp(r'[^.!?]+[.!?]*');
final RegExp _clause = RegExp(r'([^,;:.!?]+)([,;:.!?]*)');
final RegExp _word = RegExp(r"[A-Za-z]+(?:['-][A-Za-z]+)*");
const _stressMarks = 'ˈˌ';

class Phonemizer {
  Phonemizer(this.dictionary);

  final PronunciationDictionary dictionary;

  /// One list of single-codepoint tokens per sentence. Never throws; text
  /// with nothing to pronounce gives an empty list.
  List<List<String>> phonemize(String text) {
    final sentences = <List<String>>[];
    String normalized;
    try {
      normalized = normalizeForSpeech(text);
    } catch (_) {
      // Last resort: imperfect pronunciation, never silence or a crash.
      normalized = text.replaceAll(RegExp(r'\d'), ' ');
    }
    for (final sentence in _sentence.allMatches(normalized)) {
      final tokens = <String>[];
      for (final clause in _clause.allMatches(sentence[0]!)) {
        final words = [for (final w in _word.allMatches(clause[1]!)) w[0]!];
        final chunks = _clauseChunks(words);
        if (chunks.isEmpty) continue;
        final term = clause[2]!.isEmpty ? '' : clause[2]![0];
        tokens.addAll(_codepoints(chunks.join(VoiceTokens.space)));
        if (term.isNotEmpty) tokens.add(term);
        if (term == ',' || term == ';' || term == ':') {
          tokens.add(VoiceTokens.space);
        }
      }
      while (tokens.isNotEmpty && tokens.last == VoiceTokens.space) {
        tokens.removeLast();
      }
      if (tokens.isNotEmpty) sentences.add(tokens);
    }
    return sentences;
  }

  /// A clause's words as espeak would say them in a row: known pairs
  /// joined, small words weakened except at the end of the clause, and a
  /// linking r where a word spelled with a final r meets a vowel.
  List<String> _clauseChunks(List<String> words) {
    final chunks = <(String phonemes, String lastWord)>[];
    var i = 0;
    while (i < words.length) {
      final pair = i + 1 < words.length
          ? dictionary.lookupPair(words[i], words[i + 1])
          : null;
      if (pair != null) {
        chunks.add((pair, words[i + 1]));
        i += 2;
        continue;
      }
      final isLast = i == words.length - 1;
      final weak = isLast ? null : dictionary.lookupWeak(words[i]);
      final p = weak ?? pronounce(words[i]);
      if (p.isNotEmpty) chunks.add((p, words[i]));
      i++;
    }
    return [
      for (var j = 0; j < chunks.length; j++)
        j + 1 < chunks.length
            ? _beforeNext(chunks[j], chunks[j + 1])
            : chunks[j].$1,
    ];
  }

  /// Adjusts a chunk for the word after it: a linking r, and the weak
  /// "to" / "the" turning into `tʊ` / `ðɪ` before a vowel.
  static String _beforeNext((String, String) chunk, (String, String) next) {
    final p = chunk.$1;
    if (!_startsWithVowel(next.$1)) return p;
    if (p.endsWith('tə') && chunk.$2.toLowerCase() == 'to') {
      return '${p.substring(0, p.length - 1)}ʊ';
    }
    if (p.endsWith('ðə') && chunk.$2.toLowerCase() == 'the') {
      return '${p.substring(0, p.length - 1)}ɪ';
    }
    final following = next.$2.toLowerCase();
    if ((_links(chunk) || _intrusive(chunk)) &&
        following != 'and' &&
        following != 'or') {
      return '$pɹ';
    }
    return p;
  }

  /// espeak's intrusive r: after a final schwa, whatever the spelling
  /// ("idea is", "Henrietta is"), except on the small words a / the / to.
  static bool _intrusive((String, String) chunk) {
    final (phonemes, word) = chunk;
    if (const {'a', 'the', 'to'}.contains(word.toLowerCase())) return false;
    return phonemes.endsWith('ɐ') || phonemes.endsWith('ə');
  }

  static bool _startsWithVowel(String phonemes) {
    final first = phonemes.replaceFirst(RegExp('^[ˈˌ]'), '');
    return first.isNotEmpty && _vowelStarts.contains(first[0]);
  }

  static const _vowelStarts = 'aeiouæɐɑɒɔəɛɜɪʊʌ\ue000\ue001\ue002\ue003\ue004';

  /// Whether [chunk] ends in a vowel its spelling closes with an r.
  static bool _links((String, String) chunk) {
    final (phonemes, word) = chunk;
    final spelledR = RegExp(r'(r|re)$', caseSensitive: false).hasMatch(word);
    if (!spelledR || phonemes.isEmpty || phonemes.endsWith('ɹ')) return false;
    final last = phonemes[phonemes.length - 1];
    return _vowelStarts.contains(last) || last == 'ː';
  }

  /// Phonemes for one word: the dictionary, then a known stem plus suffix,
  /// then hyphen or compound parts, then spelling out short acronyms, then
  /// letter-to-sound rules.
  String pronounce(String word) {
    final w = word.replaceAll('’', "'");
    final known = dictionary.lookup(w);
    if (known != null) return known;
    if (w.contains('-')) {
      // espeak says a hyphenated word as one (each part keeps its stress).
      return [
        for (final p in w.split('-'))
          if (p.isNotEmpty) pronounce(p),
      ].join();
    }
    return _suffixed(w.toLowerCase()) ??
        _compound(w.toLowerCase()) ??
        _spelled(w) ??
        letterToSound(w);
  }

  /// Whether [word] is pronounced from the dictionary: directly, as a known
  /// stem with a suffix ("Hale's"), or from known parts — never guessed by
  /// spelling it out or by letter-to-sound rules.
  bool knows(String word) {
    final w = word.replaceAll('’', "'");
    if (dictionary.lookup(w) != null) return true;
    if (w.contains('-')) {
      return w.split('-').where((p) => p.isNotEmpty).every(knows);
    }
    return _suffixed(w.toLowerCase()) != null ||
        _compound(w.toLowerCase()) != null;
  }

  // --- unknown words ----------------------------------------------------------

  static const _voiceless = {'p', 't', 'k', 'f', 'θ'};
  static const _sibilant = {'s', 'z', 'ʃ', 'ʒ'};

  String _lastSound(String p) {
    final sounds = p.replaceAll(RegExp('[$_stressMarks:ː]'), '').characters;
    return sounds.isEmpty ? '' : sounds.last;
  }

  String? _suffixed(String w) {
    // Possessive / plural.
    for (final end in ["'s", "s'", 'es', 's']) {
      if (w.length > end.length + 1 && w.endsWith(end)) {
        final stem = _stem(w.substring(0, w.length - end.length));
        if (stem != null) {
          final last = _lastSound(stem);
          final suffix = _sibilant.contains(last) || (last == 'ʒ')
              ? 'ɪz'
              : _voiceless.contains(last)
              ? 's'
              : 'z';
          return '$stem$suffix';
        }
      }
    }
    if (w.endsWith('ed') && w.length > 4) {
      final stem =
          _stem(w.substring(0, w.length - 2)) ??
          _stem(w.substring(0, w.length - 1));
      if (stem != null) {
        final last = _lastSound(stem);
        return '$stem${last == 't' || last == 'd'
            ? 'ɪd'
            : _voiceless.contains(last) || _sibilant.contains(last)
            ? 't'
            : 'd'}';
      }
    }
    const suffixes = {
      'ing': 'ɪŋ',
      'ly': 'li',
      'er': 'ɐ',
      'est': 'ɪst',
      'ness': 'nəs',
      'ment': 'mənt', //
      'ful': 'fʊl', 'less': 'ləs',
    };
    for (final e in suffixes.entries) {
      if (w.length > e.key.length + 2 && w.endsWith(e.key)) {
        final base = w.substring(0, w.length - e.key.length);
        final stem =
            _stem(base) ??
            _stem('${base}e') ??
            (base.endsWith('i')
                ? _stem('${base.substring(0, base.length - 1)}y')
                : null);
        if (stem != null) return '$stem${e.value}';
      }
    }
    return null;
  }

  /// A dictionary stem, allowing a doubled final consonant ("stopp" → "stop").
  String? _stem(String s) {
    if (s.length < 2) return null;
    final direct = dictionary.lookup(s);
    if (direct != null) return direct;
    if (s.length > 3 && s[s.length - 1] == s[s.length - 2]) {
      return dictionary.lookup(s.substring(0, s.length - 1));
    }
    return null;
  }

  String? _compound(String w) {
    for (var i = w.length - 3; i >= 3; i--) {
      final a = dictionary.lookup(w.substring(0, i));
      final b = dictionary.lookup(w.substring(i));
      if (a != null && b != null) return '$a${b.replaceAll('ˈ', 'ˌ')}';
    }
    return null;
  }

  String? _spelled(String w) {
    if (w.length > 5 ||
        w.toUpperCase() != w ||
        !RegExp(r'^[A-Z]+$').hasMatch(w)) {
      return null;
    }
    final letters = [
      for (final c in w.split(''))
        dictionary.lookup(c.toLowerCase()) ?? letterToSound(c),
    ];
    return letters.join(VoiceTokens.space);
  }

  static List<String> _codepoints(String s) => [
    for (final r in s.runes) String.fromCharCode(r),
  ];
}

extension on String {
  Iterable<String> get characters => runes.map(String.fromCharCode);
}
