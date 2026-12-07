/// Streaming helpers: the character's reply text out of the model's JSON as it
/// is written, and complete sentences out of that text.
library;

/// Extracts the top-level `"reply"` string from a JSON object that arrives
/// in chunks. [add] returns the reply characters decoded from each chunk.
class ReplyStreamParser {
  int _depth = 0;
  bool _expectKey = false;
  bool _inString = false;
  bool _escape = false;
  String? _unicode; // hex digits of a \uXXXX escape being read
  int? _highSurrogate;
  final _key = StringBuffer();
  bool _stringIsKey = false;
  bool _stringIsReply = false;
  bool _replyKeySeen = false; // key "reply" read; its value comes next
  bool _done = false;

  String add(String chunk) {
    final out = StringBuffer();
    for (final unit in chunk.codeUnits) {
      if (_done) break;
      if (_inString) {
        _stringChar(unit, out);
        continue;
      }
      switch (unit) {
        case 0x7B: // {
          _depth++;
          if (_depth == 1) _expectKey = true;
        case 0x5B: // [
          _depth++;
        case 0x7D || 0x5D: // } ]
          _depth--;
        case 0x2C: // ,
          if (_depth == 1) _expectKey = true;
        case 0x22: // "
          _inString = true;
          _stringIsKey = _depth == 1 && _expectKey;
          _stringIsReply = _depth == 1 && !_expectKey && _replyKeySeen;
          _key.clear();
          if (_stringIsKey) _expectKey = false;
        case 0x3A: // :
          break;
        default:
          // A non-string value after the reply key: there is no reply text.
          if (_replyKeySeen && _depth == 1 && unit > 0x20)
            _replyKeySeen = false;
      }
    }
    return out.toString();
  }

  void _stringChar(int unit, StringBuffer out) {
    final hex = _unicode;
    if (hex != null) {
      final h = hex + String.fromCharCode(unit);
      if (h.length < 4) {
        _unicode = h;
        return;
      }
      _unicode = null;
      _emit(int.tryParse(h, radix: 16) ?? 0xFFFD, out);
      return;
    }
    if (_escape) {
      _escape = false;
      switch (unit) {
        case 0x6E: // n
          _emit(0x0A, out);
        case 0x74: // t
          _emit(0x09, out);
        case 0x72: // r
          _emit(0x0D, out);
        case 0x62 || 0x66: // b f
          break;
        case 0x75: // u
          _unicode = '';
        default: // " \ /
          _emit(unit, out);
      }
      return;
    }
    if (unit == 0x5C) {
      _escape = true;
      return;
    }
    if (unit == 0x22) {
      _inString = false;
      if (_stringIsKey) {
        _replyKeySeen = _key.toString() == 'reply';
      } else if (_stringIsReply) {
        _done = true;
      } else {
        _replyKeySeen = false;
      }
      return;
    }
    _emit(unit, out);
  }

  void _emit(int unit, StringBuffer out) {
    if (_stringIsKey) {
      _key.writeCharCode(unit);
      return;
    }
    if (!_stringIsReply) return;
    // Keep surrogate pairs together so every returned string is valid.
    if (unit >= 0xD800 && unit <= 0xDBFF) {
      _highSurrogate = unit;
      return;
    }
    final high = _highSurrogate;
    if (high != null) {
      _highSurrogate = null;
      out.writeCharCode(high);
    }
    out.writeCharCode(unit);
  }
}

/// Splits streamed text into complete sentences.
class SentenceSplitter {
  final _buffer = StringBuffer();

  /// Titles whose full stop doesn't end a sentence.
  static const Set<String> titles = {
    'Mr',
    'Mrs',
    'Ms',
    'Dr',
    'St',
    'Col',
    'Capt',
    'Rev',
    'Mme',
    'Mlle',
    'Insp',
    'Sgt',
    'Prof',
    'Gen',
    'Lt', //
    'Maj', 'Supt',
  };

  static final RegExp _end = RegExp('[.!?]+["\'”’)]*(?=\\s)');

  /// Complete sentences now available (a sentence completes once whitespace
  /// follows its terminator).
  List<String> add(String text) {
    _buffer.write(text);
    final s = _buffer.toString();
    final sentences = <String>[];
    var start = 0;
    for (final m in _end.allMatches(s)) {
      if (m.start < start) continue;
      if (_isAbbreviation(s, m.start, m.end)) continue;
      final sentence = s.substring(start, m.end).trim();
      if (sentence.isNotEmpty) sentences.add(sentence);
      start = m.end;
    }
    _buffer
      ..clear()
      ..write(s.substring(start));
    return sentences;
  }

  /// The rest, when the stream has ended.
  List<String> flush() {
    final rest = _buffer.toString().trim();
    _buffer.clear();
    return rest.isEmpty ? const [] : [rest];
  }

  static bool _isAbbreviation(String s, int dot, int end) {
    if (s[dot] != '.' || end - dot > 1) return false;
    var i = dot;
    while (i > 0 && !RegExp(r'\s').hasMatch(s[i - 1])) {
      i--;
    }
    final word = s.substring(i, dot).replaceAll(RegExp(r'^["“‘(]+'), '');
    if (titles.contains(word)) return true;
    if (word.toLowerCase() == 'e.g' || word.toLowerCase() == 'i.e') return true;
    if (word == 'No') {
      final next = s.substring(end).trimLeft();
      return next.isNotEmpty && RegExp(r'\d').hasMatch(next[0]);
    }
    return false;
  }
}
