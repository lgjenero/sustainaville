import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/ui/settings/licenses.dart';

void main() {
  test('the licence registry names every bundled model and engine', () async {
    registerGameLicenses();
    registerGameLicenses(); // once only, however often it is called

    final entries = await LicenseRegistry.licenses.toList();
    String textOf(String package) => [
      for (final e in entries)
        if (e.packages.contains(package))
          e.paragraphs.map((p) => p.text).join('\n'),
    ].join('\n');
    int count(String package) =>
        entries.where((e) => e.packages.contains(package)).length;

    expect(textOf('Gemma'), contains('Gemma Terms of Use'));
    expect(textOf('Gemma'), contains('ai.google.dev/gemma/terms'));
    expect(textOf('Streaming Zipformer'), contains('Apache License 2.0'));
    expect(textOf('Streaming Zipformer'), contains('LibriSpeech'));
    expect(textOf('LiteRT-LM'), contains('Apache License 2.0'));
    expect(textOf('CMUdict'), contains('BSD'));
    expect(textOf('Piper VCTK voice'), contains('CC BY 4.0'));
    expect(textOf('Piper VCTK voice'), contains('Hi-Fi TTS'));
    expect(textOf('sherpa-onnx'), contains('Apache License 2.0'));
    expect(count('Gemma'), 1);
  });
}
