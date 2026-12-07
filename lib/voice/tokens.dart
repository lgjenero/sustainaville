/// The symbols the Piper `en_GB-vctk-medium` voice is fed.
///
/// The voice merges five diphthongs into single ids; sherpa-onnx's symbol
/// table needs one codepoint per symbol, so each merged vowel is written as a
/// private-use character that the converted `tokens.txt` maps to its id.
abstract final class VoiceTokens {
  static const Map<String, String> mergedVowels = {
    'aɪ': '\ue000',
    'aʊ': '\ue001',
    'ɔɪ': '\ue002',
    'eɪ': '\ue003',
    'oʊ': '\ue004',
  };

  /// Word separator token.
  static const String space = ' ';

  /// Punctuation the voice keeps as tokens.
  static const Set<String> punctuation = {
    '.',
    ',',
    ';',
    ':',
    '!',
    '?',
    "'",
    '(',
    ')',
    '-',
    ' ',
  };
}
