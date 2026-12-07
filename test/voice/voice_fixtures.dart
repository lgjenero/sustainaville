import 'dart:io';

/// The voice's symbols (first field of each tokens.txt line).
Set<String> loadVoiceSymbols() => {
  for (final line in File('test/voice/fixtures/tokens.txt').readAsLinesSync())
    if (line.isNotEmpty) line.substring(0, line.lastIndexOf(' ')),
};

class ReferenceRow {
  ReferenceRow(this.text, this.sentences);
  final String text;

  /// espeak's sentences, each as a list of single-codepoint tokens.
  final List<List<String>> sentences;
}

List<ReferenceRow> loadReferenceFixture([String name = 'reference.tsv']) => [
  for (final line in File('test/voice/fixtures/$name').readAsLinesSync())
    if (line.contains('\t'))
      ReferenceRow(line.substring(0, line.indexOf('\t')), [
        for (final s in line.substring(line.indexOf('\t') + 1).split('\x1f'))
          if (s.isNotEmpty) [for (final r in s.runes) String.fromCharCode(r)],
      ]),
];
