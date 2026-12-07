import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/rules/money.dart';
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

/// Everything a character may say aloud: every line template (with its
/// slots filled the way the game fills them), every name and bio, and every
/// clause title (the {clause} slot).
List<String> _spokenContent() {
  final archetypes = (_json('archetypes') as List).cast<Map<String, dynamic>>();
  final clauses = (_json('clauses') as List).cast<Map<String, dynamic>>();
  final names = [
    for (final a in archetypes)
      for (final n in a['namePool'] as List) (n as Map)['name'] as String,
  ];
  return [
    for (final line in _strings(_json('lines')))
      line
          .replaceAll('{name}', names.first)
          .replaceAll('{clause}', clauses.first['title'] as String)
          .replaceAll('{amount}', formatMoney(15)),
    ...names,
    for (final a in archetypes) ..._strings(a['bioPool']),
    for (final c in clauses) c['title'] as String,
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
    expect(texts.length, greaterThan(200));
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
