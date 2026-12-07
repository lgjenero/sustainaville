/// Which of the voice model's speakers a character speaks with.
library;

import '../sim/content/content.dart';
import '../sim/model/career.dart';

/// A speaker of the Piper VCTK voice and how fast it talks.
class CharacterVoice {
  const CharacterVoice({required this.speaker, this.speed = 1.0});

  /// Voice model speaker id (VCTK, e.g. "p226").
  final String speaker;

  /// Speaking speed; > 1 is faster.
  final double speed;

  @override
  bool operator ==(Object other) =>
      other is CharacterVoice &&
      other.speaker == speaker &&
      other.speed == speed;

  @override
  int get hashCode => Object.hash(speaker, speed);

  @override
  String toString() => 'CharacterVoice($speaker, $speed)';
}

/// [ch]'s voice: a speaker of the name's voice tag, picked by a stable hash
/// of the character's id, so a character keeps its voice across sessions
/// and saves. A character saved before voice tags picks from every speaker.
CharacterVoice voiceFor(SimCharacter ch, ContentPack c) {
  final pool = switch (ch.voice) {
    'f' => c.voices.f,
    'm' => c.voices.m,
    _ => [...c.voices.f, ...c.voices.m],
  };
  return CharacterVoice(speaker: pool[_fnv1a(ch.id) % pool.length]);
}

/// 32-bit FNV-1a: unlike [String.hashCode], the same on every run and
/// platform.
int _fnv1a(String s) {
  var h = 0x811c9dc5;
  for (final unit in s.codeUnits) {
    h = ((h ^ unit) * 0x01000193) & 0xffffffff;
  }
  return h;
}
