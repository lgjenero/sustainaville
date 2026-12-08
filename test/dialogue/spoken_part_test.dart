import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/dialogue/spoken_part.dart';
import 'package:sustainaville/sim/content/content.dart';

void main() {
  const name = 'Dennis Pyle';

  test('narration then a quote gives the quoted words', () {
    expect(
      spokenPart("Dennis Pyle nods slowly. 'Fine, that's an argument.'", name),
      "Fine, that's an argument.",
    );
    expect(
      spokenPart(
        "Dennis Pyle's eyes narrow. 'Not a chance, Councillor.'",
        name,
      ),
      'Not a chance, Councillor.',
    );
    expect(
      spokenPart("Dennis Pyle sits up. 'The river clause, in writing?'", name),
      'The river clause, in writing?',
    );
  });

  test('narration with no quote is not spoken', () {
    expect(
      spokenPart('Dennis Pyle stands up. The meeting is over.', name),
      isNull,
    );
    expect(
      spokenPart("Dennis Pyle doesn't look at you. They don't need to.", name),
      isNull,
    );
  });

  test('plain speech passes through unchanged', () {
    const line = "Everyone has a number. Mine might surprise you, Councillor.";
    expect(spokenPart(line, name), line);
    expect(spokenPart("I'd rather not say.", name), "I'd rather not say.");
  });

  test('every shipped line is plain speech, narration then a quote, or '
      'narration only', () {
    final bank =
        jsonDecode(File('assets/content/lines.json').readAsStringSync()) as Map;
    final lines = <String>[
      for (final l in (bank['lines'] as Map).values) ...(l as List).cast(),
      for (final o in (bank['archetypeOverrides'] as Map? ?? {}).values)
        for (final l in (o as Map).values) ...(l as List).cast(),
    ];
    expect(lines.length, greaterThan(50));
    // A quotation mark opening a word: speech that is neither the whole line
    // nor a final quote after the narration would be read out with it.
    final opensQuote = RegExp(r"(^|\s)'");
    for (final raw in lines) {
      final line = raw.replaceAll('{name}', name);
      final spoken = spokenPart(line, name);
      if (line.startsWith(name)) {
        expect(
          spoken == null ? !opensQuote.hasMatch(line) : spoken != line,
          isTrue,
          reason: 'narrated line with a quote spokenPart cannot find: $raw',
        );
      } else {
        expect(spoken, isNotNull, reason: raw);
      }
    }
  });

  test('every debate line says something aloud', () {
    final bank =
        jsonDecode(File('assets/content/lines.json').readAsStringSync()) as Map;
    final lines = bank['lines'] as Map;
    for (final k in debateKeys) {
      for (final raw in (lines[k] as List).cast<String>()) {
        final line = raw
            .replaceAll('{name}', name)
            .replaceAll('{question}', 'What about the river?');
        final spoken = spokenPart(line, name);
        expect(spoken, isNotNull, reason: '$k: $raw');
        expect(spoken, isNot(startsWith(name)), reason: '$k: $raw');
      }
    }
  });
}
