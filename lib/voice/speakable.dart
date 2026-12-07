/// The part of a sentence that should be read aloud: stage directions such
/// as "(She sighs.)" or "*shrugs*" are shown in the chat but not spoken.
/// Null when nothing speakable is left.
String? speakable(String sentence) {
  final text = sentence
      .replaceAll(RegExp(r'\([^)]*\)'), ' ')
      .replaceAll(RegExp(r'\*[^*]*\*'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
  return RegExp('[A-Za-z0-9]').hasMatch(text) ? text : null;
}
