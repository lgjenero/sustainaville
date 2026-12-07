import '../content/content.dart';
import '../model/career.dart';
import 'lean.dart';

/// Council = the player plus the councillors and the rival. The player's
/// vote comes from [playerYes]; the others vote yes iff their lean > 0.
({Map<String, bool> votes, bool passed}) tallyVote(
  CareerState s,
  ContentPack c, {
  required bool playerYes,
}) {
  final votes = <String, bool>{s.playerId: playerYes};
  for (final ch in s.characters) {
    if (ch.role == 'councillor' || ch.id == s.rivalId) {
      votes[ch.id] = computeLean(s, c, ch.id) > 0;
    }
  }
  final yes = votes.values.where((v) => v).length;
  return (votes: votes, passed: yes >= 3);
}
