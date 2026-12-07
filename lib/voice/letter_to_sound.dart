/// Last-resort pronunciation for words the dictionary doesn't know:
/// English spelling patterns → RP phonemes in the voice's symbol set.
///
/// Rough by design — it only has to keep an unknown name sounding like a
/// word. Known words always come from the dictionary.
library;

// Longest patterns first. Values use the voice's symbols; merged vowels are
// the private-use characters (see VoiceTokens).
const _aI = '\ue000',
    _aU = '\ue001',
    _oI = '\ue002',
    _eI = '\ue003',
    _oU = '\ue004';

const List<(String, String)> _patterns = [
  ('tion', 'ʃən'),
  ('sion', 'ʒən'),
  ('ough', 'ɔː'),
  ('augh', 'ɔː'),
  ('eigh', _eI),
  ('igh', _aI),
  ('tch', 'tʃ'),
  ('dge', 'dʒ'),
  ('sch', 'sk'),
  ('ture', 'tʃɐ'),
  ('ch', 'tʃ'),
  ('sh', 'ʃ'),
  ('th', 'θ'),
  ('ph', 'f'),
  ('ck', 'k'),
  ('ng', 'ŋ'),
  ('qu', 'kw'),
  ('wh', 'w'),
  ('wr', 'ɹ'),
  ('kn', 'n'),
  ('gh', 'ɡ'),
  ('ff', 'f'),
  ('ll', 'l'),
  ('ss', 's'),
  ('tt', 't'),
  ('pp', 'p'),
  ('bb', 'b'),
  ('dd', 'd'),
  ('mm', 'm'),
  ('nn', 'n'),
  ('rr', 'ɹ'),
  ('zz', 'z'),
  ('cc', 'k'),
  ('ee', 'iː'),
  ('ea', 'iː'),
  ('oo', 'uː'),
  ('ou', _aU),
  ('ow', _aU),
  ('ai', _eI),
  ('ay', _eI),
  ('oi', _oI),
  ('oy', _oI),
  ('au', 'ɔː'),
  ('aw', 'ɔː'),
  ('oa', _oU),
  ('ie', 'iː'),
  ('ey', 'iː'),
  ('ew', 'juː'),
  ('ar', 'ɑː'),
  ('or', 'ɔː'),
  ('er', 'ɜː'),
  ('ir', 'ɜː'),
  ('ur', 'ɜː'),
];

const Map<String, String> _single = {
  'a': 'a',
  'b': 'b',
  'c': 'k',
  'd': 'd',
  'e': 'ɛ',
  'f': 'f',
  'g': 'ɡ',
  'h': 'h',
  'i': 'ɪ',
  'j': 'dʒ',
  'k': 'k',
  'l': 'l',
  'm': 'm',
  'n': 'n',
  'o': 'ɒ',
  'p': 'p',
  'q': 'k',
  'r': 'ɹ',
  's': 's',
  't': 't',
  'u': 'ʌ',
  'v': 'v',
  'w': 'w',
  'x': 'ks',
  'y': 'ɪ',
  'z': 'z',
};

const _vowels = 'aeiouy';
const _vowelSounds = {
  'a',
  'ɛ',
  'ɪ',
  'ɒ',
  'ʌ',
  'ə',
  'i',
  'u',
  'ɑ',
  'ɔ',
  'ɜ',
  'ɐ',
  _aI,
  _aU,
  _oI,
  _eI,
  _oU,
};

String letterToSound(String word) {
  final w = word.toLowerCase().replaceAll(RegExp('[^a-z]'), '');
  if (w.isEmpty) return '';
  final out = StringBuffer();
  var i = 0;
  while (i < w.length) {
    final rest = w.substring(i);
    final next = i + 1 < w.length ? w[i + 1] : '';
    // Silent final e (but not in "the" or a lone "e").
    if (rest == 'e' && i > 1) break;
    // Soft c and g before e, i, y.
    if ((w[i] == 'c' || w[i] == 'g') &&
        'eiy'.contains(next) &&
        next.isNotEmpty) {
      out.write(w[i] == 'c' ? 's' : 'dʒ');
      i++;
      continue;
    }
    // y at the start is a consonant; at the end of a short word it is "aɪ".
    if (w[i] == 'y' && i == 0) {
      out.write('j');
      i++;
      continue;
    }
    if (w[i] == 'y' && i == w.length - 1) {
      out.write(w.length <= 3 ? _aI : 'i');
      i++;
      continue;
    }
    final match = _patterns.where((p) => rest.startsWith(p.$1)).firstOrNull;
    if (match != null) {
      out.write(match.$2);
      i += match.$1.length;
      continue;
    }
    // r after a vowel and not before one is silent (non-rhotic RP).
    if (w[i] == 'r' &&
        i > 0 &&
        _vowels.contains(w[i - 1]) &&
        !_vowels.contains(next)) {
      out.write('ː');
      i++;
      continue;
    }
    out.write(_single[w[i]] ?? '');
    i++;
  }
  return _stress(out.toString().replaceAll('ːː', 'ː'));
}

/// Primary stress before the first vowel sound, like espeak marks it.
String _stress(String p) {
  for (var i = 0; i < p.length; i++) {
    if (_vowelSounds.contains(p[i])) {
      return '${p.substring(0, i)}ˈ${p.substring(i)}';
    }
  }
  return p;
}
