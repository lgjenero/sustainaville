/// Rewrites text so every word can be pronounced: typographic punctuation
/// to plain, numbers, money and abbreviations to words (British usage).
library;

const _ones = [
  'zero',
  'one',
  'two',
  'three',
  'four',
  'five',
  'six',
  'seven',
  'eight',
  'nine',
  'ten', //
  'eleven',
  'twelve',
  'thirteen',
  'fourteen',
  'fifteen',
  'sixteen',
  'seventeen',
  'eighteen',
  'nineteen',
];
const _tens = [
  '',
  '',
  'twenty',
  'thirty',
  'forty',
  'fifty',
  'sixty',
  'seventy',
  'eighty',
  'ninety',
];

String _belowHundred(int n) {
  if (n < 20) return _ones[n];
  final t = _tens[n ~/ 10];
  return n % 10 == 0 ? t : '$t-${_ones[n % 10]}';
}

String _belowThousand(int n) {
  if (n < 100) return _belowHundred(n);
  final head = '${_ones[n ~/ 100]} hundred';
  return n % 100 == 0 ? head : '$head and ${_belowHundred(n % 100)}';
}

/// Cardinal number in words, British style ("one hundred and five").
String cardinal(int n) {
  if (n < 0) return 'minus ${cardinal(-n)}';
  if (n < 1000) return _belowThousand(n);
  final parts = <String>[];
  for (final (size, name) in const [
    (1000000000, 'billion'),
    (1000000, 'million'),
    (1000, 'thousand'),
  ]) {
    if (n >= size) {
      parts.add('${_belowThousand(n ~/ size)} $name');
      n %= size;
    }
  }
  if (n > 0) {
    parts.add(
      n < 100 && parts.isNotEmpty
          ? 'and ${_belowHundred(n)}'
          : _belowThousand(n),
    );
  }
  return parts.join(' ');
}

const _ordinalWords = {
  'one': 'first',
  'two': 'second',
  'three': 'third',
  'five': 'fifth',
  'eight': 'eighth', //
  'nine': 'ninth', 'twelve': 'twelfth',
};

/// Ordinal number in words ("twenty-first").
String ordinal(int n) {
  final words = cardinal(n);
  final cut = words.lastIndexOf(RegExp(r'[ -]'));
  final last = words.substring(cut + 1);
  final ord =
      _ordinalWords[last] ??
      (last.endsWith('y')
          ? '${last.substring(0, last.length - 1)}ieth'
          : '${last}th');
  return words.substring(0, cut + 1) + ord;
}

/// A year read as people say it: 1887 → "eighteen eighty-seven".
String year(int y) {
  if (y >= 1100 && y < 2000) {
    final hi = y ~/ 100;
    final lo = y % 100;
    if (lo == 0) return '${_belowHundred(hi)} hundred';
    return '${_belowHundred(hi)} ${lo < 10 ? 'oh ${_ones[lo]}' : _belowHundred(lo)}';
  }
  return cardinal(y);
}

String _plural(String words) {
  if (words.endsWith('y')) return '${words.substring(0, words.length - 1)}ies';
  if (words.endsWith('x') || words.endsWith('s')) return '${words}es';
  return '${words}s';
}

/// Digits read one by one ("two zero zero").
String _digits(String d) =>
    [for (final c in d.split('')) _ones[int.parse(c)]].join(' ');

/// A run of digits as words: a cardinal up to twelve digits, else digit by
/// digit. Never throws.
String _number(String digits) {
  final n = digits.length <= 12 ? int.tryParse(digits) : null;
  return n == null ? _digits(digits) : cardinal(n);
}

const _titles = {
  'Mr': 'Mister',
  'Dr': 'Doctor',
  'St': 'Saint',
  'Col': 'Colonel',
  'Capt': 'Captain',
  'Rev': 'Reverend', //
  'Mme': 'Madame',
  'Mlle': 'Mademoiselle',
  'Insp': 'Inspector',
  'Sgt': 'Sergeant',
  'Prof': 'Professor',
  'Gen': 'General',
  'Lt': 'Lieutenant',
  'Maj': 'Major',
  'Supt': 'Superintendent',
};

const _ligatures = {
  'ß': 'ss',
  'æ': 'ae',
  'Æ': 'Ae',
  'œ': 'oe',
  'Œ': 'Oe',
  'ø': 'o',
  'Ø': 'O',
  'ł': 'l',
  'đ': 'd',
};

/// Accented letters to plain ones (é → e, ß → ss); other text untouched.
String _foldAccents(String s) {
  final out = StringBuffer();
  for (final r in s.runes) {
    final c = String.fromCharCode(r);
    final lig = _ligatures[c];
    if (lig != null) {
      out.write(lig);
    } else if (r >= 0xC0 && r <= 0x24F) {
      out.write(_latinBase[c] ?? c);
    } else {
      out.write(c);
    }
  }
  return out.toString();
}

// Latin-1 Supplement and Latin Extended-A/B letters → base letter.
final Map<String, String> _latinBase = () {
  const groups = {
    'A': 'ÀÁÂÃÄÅĀĂĄǍ',
    'a': 'àáâãäåāăąǎ',
    'C': 'ÇĆĈĊČ',
    'c': 'çćĉċč',
    'D': 'ĎÐ',
    'd': 'ď', //
    'E': 'ÈÉÊËĒĔĖĘĚ',
    'e': 'èéêëēĕėęě',
    'G': 'ĜĞĠĢ',
    'g': 'ĝğġģ',
    'H': 'ĤĦ',
    'h': 'ĥħ',
    'I': 'ÌÍÎÏĨĪĬĮİǏ',
    'i': 'ìíîïĩīĭįıǐ',
    'J': 'Ĵ',
    'j': 'ĵ',
    'K': 'Ķ',
    'k': 'ķ',
    'L': 'ĹĻĽĿ',
    'l': 'ĺļľŀ',
    'N': 'ÑŃŅŇ',
    'n': 'ñńņň',
    'O': 'ÒÓÔÕÖŌŎŐǑ',
    'o': 'òóôõöōŏőǒ',
    'R': 'ŔŖŘ',
    'r': 'ŕŗř',
    'S': 'ŚŜŞŠ',
    's': 'śŝşš',
    'T': 'ŢŤŦ',
    't': 'ţťŧ',
    'U': 'ÙÚÛÜŨŪŬŮŰŲǓ',
    'u': 'ùúûüũūŭůűųǔ',
    'W': 'Ŵ', 'w': 'ŵ', 'Y': 'ÝŶŸ', 'y': 'ýÿŷ', 'Z': 'ŹŻŽ', 'z': 'źżž',
  };
  return {
    for (final e in groups.entries)
      for (final c in e.value.split('')) c: e.key,
  };
}();

String _time(String hours, String? minutes) {
  final h = _number(hours);
  final min = minutes == null ? null : int.tryParse(minutes);
  if (min == null) return h;
  if (min == 0) return "$h o'clock";
  return '$h ${min < 10 ? 'oh ${_ones[min]}' : _belowHundred(min)}';
}

String normalizeForSpeech(String text) {
  var s = _foldAccents(text)
      .replaceAll(RegExp('[“”„]'), '"')
      .replaceAll(RegExp('[‘’‚]'), "'")
      .replaceAll(RegExp(r'\s*[—–]\s*'), ', ')
      // Hyphens typed as dashes: "--", or a lone "-" with spaces around it.
      .replaceAll(RegExp(r'\s*--+\s*|\s+-\s+'), ', ')
      .replaceAll(RegExp(r'\s*(…|\.\.\.)'), '.');

  // Titles and abbreviations: their full stop must not end the sentence.
  s = s
      // "Mrs" is in the dictionary; only its full stop must go.
      .replaceAllMapped(RegExp(r'\bMrs\.(?=\s)'), (_) => 'Mrs')
      .replaceAllMapped(
        RegExp(
          r'\b(Mr|Dr|Col|Capt|Rev|Mme|Mlle|Insp|Sgt|Prof|Gen|Lt|Maj|Supt)\.?(?=\s+[A-Z])',
        ),
        (m) => _titles[m[1]]!,
      )
      .replaceAllMapped(RegExp(r'\bSt\.?(?=\s+[A-Z])'), (_) => 'Saint')
      .replaceAllMapped(
        RegExp(r'\be\.g\.,?', caseSensitive: false),
        (_) => 'for example',
      )
      .replaceAllMapped(
        RegExp(r'\bi\.e\.,?', caseSensitive: false),
        (_) => 'that is',
      )
      .replaceAllMapped(RegExp(r'\betc\.(?=\s+[a-z])'), (_) => 'et cetera')
      .replaceAllMapped(RegExp(r'\bNo\.\s*(\d)'), (m) => 'number ${m[1]}')
      .replaceAll('%', ' per cent');

  // Money (with pence), before thousands separators and decimals.
  s = s.replaceAllMapped(RegExp(r'£(\d{1,3}(?:,\d{3})+|\d+)(?:\.(\d{2}))?'), (
    m,
  ) {
    final pounds = m[1]!.replaceAll(',', '');
    final pence = m[2] == null ? 0 : int.parse(m[2]!);
    final word = pounds == '1' ? 'pound' : 'pounds';
    return '${_number(pounds)} $word${pence > 0 ? ' ${_belowHundred(pence)}' : ''}';
  });

  // The game's dollars, shown in thousands as "$15k" (or "$15K").
  s = s.replaceAllMapped(
    RegExp(r'\$(\d{1,3}(?:,\d{3})+|\d+)(?:\.(\d+))?([kK]\b)?'),
    (m) {
      final whole = m[1]!.replaceAll(',', '');
      final fraction = m[2];
      String dollars(String words, bool one) =>
          '$words ${one ? 'dollar' : 'dollars'}';
      if (m[3] != null) {
        final n = whole.length <= 9 ? int.parse(whole) : null;
        if (n == null) return '${_digits(whole)} thousand dollars';
        final value =
            n * 1000 +
            (fraction == null
                ? 0
                : (double.parse('0.$fraction') * 1000).round());
        return dollars(cardinal(value), value == 1);
      }
      if (fraction == null) return dollars(_number(whole), whole == '1');
      if (fraction.length != 2) {
        return dollars('${_number(whole)} point ${_digits(fraction)}', false);
      }
      final cents = int.parse(fraction);
      return '${dollars(_number(whole), whole == '1')}${cents > 0 ? ' ${_belowHundred(cents)}' : ''}';
    },
  );
  // A bare amount in thousands: "15k" is "fifteen thousand".
  s = s.replaceAllMapped(RegExp(r'\b(\d+)[kK]\b'), (m) {
    final digits = m[1]!;
    return digits.length <= 9
        ? cardinal(int.parse(digits) * 1000)
        : '${_digits(digits)} thousand';
  });

  // Times, with or without am / pm.
  s = s
      .replaceAllMapped(
        RegExp(
          r'\b(\d{1,2})(?::(\d{2}))?\s*([ap])\.?\s?m\b\.?',
          caseSensitive: false,
        ),
        (m) => '${_time(m[1]!, m[2])} ${m[3]!.toLowerCase()} m',
      )
      .replaceAllMapped(
        RegExp(r'\b(\d{1,2}):(\d{2})\b'),
        (m) => _time(m[1]!, m[2]),
      );

  // Numbers with thousands separators are quantities, never years.
  s = s.replaceAllMapped(
    RegExp(r'\b\d{1,3}(?:,\d{3})+\b'),
    (m) => _number(m[0]!.replaceAll(',', '')),
  );

  // Decimals: "three point five".
  s = s.replaceAllMapped(
    RegExp(r'\b(\d+)\.(\d+)\b'),
    (m) => '${_number(m[1]!)} point ${_digits(m[2]!)}',
  );

  s = s
      .replaceAllMapped(RegExp(r"\b(\d{2,4})'?s\b"), (m) {
        final n = int.parse(m[1]!);
        return _plural(n >= 1100 && n < 2000 ? year(n) : cardinal(n));
      })
      .replaceAllMapped(
        RegExp(r'\b(\d{1,9})(st|nd|rd|th)\b'),
        (m) => ordinal(int.parse(m[1]!)),
      )
      .replaceAllMapped(RegExp(r'\b(\d{4})\b'), (m) {
        final n = int.parse(m[1]!);
        return n >= 1100 && n < 2000 ? year(n) : cardinal(n);
      })
      .replaceAllMapped(RegExp(r'\d+'), (m) => _number(m[0]!));

  return s.replaceAll(RegExp(r'\s+'), ' ').trim();
}
