/// Words a 12+ game never shows or accepts: swearing, slurs, sexual terms.
///
/// Whole-word, case-insensitive, so "assassin" and "Scunthorpe" pass.
abstract final class Blocklist {
  static const List<String> _words = [
    // swearing
    'damn',
    'damned',
    'dammit',
    'goddamn',
    'hell',
    'bloody',
    'bugger',
    'bollocks',
    'crap',
    'shit',
    'shite',
    'shitty',
    'fuck',
    'fucking',
    'fucked',
    'fucker',
    'motherfucker',
    'arse',
    'arsehole',
    'ass',
    'asshole',
    'bastard',
    'bitch',
    'bitches',
    'piss',
    'pissed',
    'cock',
    'dick',
    'dickhead',
    'prick',
    'twat',
    'wanker',
    'tosser',
    'bellend',
    'cunt',
    'slut', 'whore', 'skank', 'douche', 'jackass',
    // sexual
    'sex',
    'sexy',
    'sexual',
    'porn',
    'porno',
    'naked',
    'nude',
    'boobs',
    'tits',
    'penis',
    'vagina',
    'orgasm',
    'horny',
    'erotic',
    'rape',
    'raped',
    'rapist',
    'molest',
    'grope',
    'blowjob',
    'handjob',
    'masturbate',
    'dildo',
    'seduce',
    'seduced', 'bedded',
    // slurs (kept minimal; extend as needed)
    'nigger',
    'nigga',
    'faggot',
    'fag',
    'retard',
    'retarded',
    'spastic',
    'tranny',
    'chink',
    'gook',
    'kike',
    'paki',
    'wetback', 'spic', 'dyke', 'coon', 'gypsy', 'darkie',
    // gore
    'gore',
    'gory',
    'disembowel',
    'dismember',
    'dismembered',
    'decapitate',
    'decapitated',
    'entrails',
  ];

  static final RegExp _pattern = RegExp(
    r'\b(?:' + _words.map(RegExp.escape).join('|') + r')\b',
    caseSensitive: false,
  );

  static bool isClean(String text) => !_pattern.hasMatch(text);

  /// Words a player may say ("this bloody bypass", "the sexual health
  /// clinic", "oilseed rape"): still never shown or said by the game, but
  /// not refused as input.
  static const Set<String> mildWords = {
    // civic meanings: health services, crops, place names, traveller sites
    'sex',
    'sexual',
    'rape',
    'dyke',
    'gypsy',
    'damn',
    'damned',
    'dammit',
    'hell',
    'bloody',
    'bugger',
    'crap',
    'seduce',
    'seduced',
    'bedded',
    'naked', //
    'nude',
    'gore',
    'gory',
    'disembowel',
    'dismember',
    'dismembered',
    'decapitate',
    'decapitated',
    'entrails',
  };

  static final RegExp _hardPattern = RegExp(
    r'\b(?:' +
        _words
            .where((w) => !mildWords.contains(w))
            .map(RegExp.escape)
            .join('|') +
        r')\b',
    caseSensitive: false,
  );

  /// Whether [text] has a word refused even in the player's own words.
  static bool hasHardWord(String text) => _hardPattern.hasMatch(text);

  /// The first blocked word in [text], for validation messages.
  static String? firstHit(String text) => _pattern.firstMatch(text)?.group(0);
}
