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
/// of the character's id and name, so a character keeps its voice across
/// sessions and saves while the same slot (`c1`) varies between careers. A
/// character saved before voice tags takes the tag its name has in its
/// archetype's pool, or else picks from every speaker.
CharacterVoice voiceFor(SimCharacter ch, ContentPack c) {
  final pool = switch (ch.voice ?? _tagOfName(ch, c)) {
    'f' => c.voices.f,
    'm' => c.voices.m,
    _ => [...c.voices.f, ...c.voices.m],
  };
  return CharacterVoice(
    speaker: pool[_fnv1a('${ch.id}|${ch.name}') % pool.length],
  );
}

String? _tagOfName(SimCharacter ch, ContentPack c) {
  for (final a in c.archetypes) {
    if (a.id != ch.archetypeId) continue;
    for (final n in a.namePool) {
      if (n.name == ch.name) return n.voice;
    }
  }
  return null;
}

/// 32-bit FNV-1a over UTF-16 code units. Every step stays below 2^53, so
/// it gives the same value on the VM and on the web, on every run (unlike
/// [String.hashCode]).
int _fnv1a(String s) {
  var h = 0x811c9dc5;
  for (final unit in s.codeUnits) {
    final x = (h ^ unit) & 0xffffffff;
    // x * 0x01000193 (the FNV prime, 2^24 + 0x193) mod 2^32, without a
    // 57-bit intermediate.
    h = ((((x & 0xff) << 24) & 0xffffffff) + x * 0x193) & 0xffffffff;
  }
  return h;
}
