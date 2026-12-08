import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/dialogue/reply_facts.dart';
import 'package:sustainaville/sim/rules/money.dart';
import 'package:sustainaville/sim/rules/seats.dart';
import 'package:sustainaville/voice/normalizer.dart';
import 'package:sustainaville/voice/phonemizer.dart';
import 'package:sustainaville/voice/pronunciation_dictionary.dart';

Object? _json(String name) =>
    jsonDecode(File('assets/content/$name.json').readAsStringSync());

Iterable<String> _strings(Object? v) sync* {
  if (v is String) {
    yield v;
  } else if (v is Map) {
    for (final x in v.values) {
      yield* _strings(x);
    }
  } else if (v is List) {
    for (final x in v) {
      yield* _strings(x);
    }
  }
}

/// Every string in the game content (as tool/voice/build_dictionary.py
/// reads it, ids and keys aside, slots filled the way the game fills them),
/// plus the fixed outcome sentences in lib/dialogue.
List<String> _spokenContent() {
  final archetypes = (_json('archetypes') as List).cast<Map<String, dynamic>>();
  final clauses = (_json('clauses') as List).cast<Map<String, dynamic>>();
  final name =
      ((archetypes.first['namePool'] as List).first as Map)['name'] as String;
  final files = Directory('assets/content')
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('.json'));
  return [
    for (final f in files)
      for (final s in _strings(jsonDecode(f.readAsStringSync())))
        // Ids and keys (snake_case, camelCase without spaces) are not said.
        if (s.contains(' ') ||
            !(s.contains('_') || RegExp('[a-z][A-Z]').hasMatch(s)))
          s
              .replaceAll('{name}', name)
              .replaceAll('{clause}', clauses.first['title'] as String)
              .replaceAll('{amount}', formatMoney(15))
              .replaceAll('{title}', seatTitle(2)),
    // The help notice is shown, never spoken (and holds a web address).
    ...outcomeSentences.values,
    // How characters address the player at each tier.
    for (var tier = 1; tier <= 3; tier++) seatTitle(tier),
  ];
}

void main() {
  test('content words are all pronounceable', () {
    final phonemizer = Phonemizer(
      PronunciationDictionary.fromGzip(
        File('assets/voice/en_gb_rp.dict.gz').readAsBytesSync(),
      ),
    );
    final texts = _spokenContent();
    expect(texts.length, greaterThan(500));
    final missing = <String>{};
    for (final text in texts) {
      // Slots left unfilled are not words.
      final spoken = normalizeForSpeech(
        text.replaceAll(RegExp(r'\{[^}]*\}'), ' '),
      );
      for (final m in RegExp(r"[A-Za-z]+(?:'[A-Za-z]+)*").allMatches(spoken)) {
        if (!phonemizer.knows(m[0]!)) missing.add(m[0]!);
      }
    }
    expect(
      missing,
      isEmpty,
      reason:
          'only guessed by letter-to-sound: ${missing.toList()..sort()}; '
          'rerun tool/voice/build_dictionary.py',
    );
  });
}
