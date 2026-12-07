// Reads lines on stdin, prints each normalised for speech (for the build
// tool's model-style fixture). Pure Dart: `fvm dart run tool/voice/normalize.dart`.
import 'dart:convert';
import 'dart:io';

import 'package:sustainaville/voice/normalizer.dart';

Future<void> main() async {
  await for (final line
      in stdin.transform(utf8.decoder).transform(const LineSplitter())) {
    stdout.writeln(normalizeForSpeech(line));
  }
}
