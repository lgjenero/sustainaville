import '../content/content.dart';
import '../model/career.dart';
import '../rng.dart';
import 'background.dart';

SimCharacter _character(CareerState s, String id) =>
    s.characters.firstWhere((x) => x.id == id);

/// The player's chance of finding dirt on [characterId] when spending
/// [spend], the background's `digChance` included, capped at
/// `digMaxChance`. A character with no secret always fails, whatever this
/// says.
double digChance(CareerState s, ContentPack c, String characterId, int spend) {
  final t = c.tunables;
  final target = _character(s, characterId);
  final tied = s.characters.any(
    (x) =>
        x.id != target.id &&
        x.id != s.playerId &&
        x.role != 'retired' &&
        x.trust >= c.tunables.digTieTrust &&
        ((target.factionId != null && x.factionId == target.factionId) ||
            (target.partyId != null && x.partyId == target.partyId)),
  );
  return (t.digBaseChance +
          spend * t.digPerMoney -
          (s.tier - 2) * t.digTierPenalty +
          (tied ? t.digTieBonus : 0) +
          effectsOf(s, c).digChance)
      .clamp(0.0, t.digMaxChance);
}

/// Rolls a dig on [characterId]; pays [spend]. The caller pays the action.
CareerState dig(CareerState s, ContentPack c, String characterId, int spend) {
  final target = _character(s, characterId);
  final chance = digChance(s, c, characterId, spend);
  final rng = SimRng(s.rngState);
  // Always roll, so a secretless target looks like any other miss.
  final roll = rng.chance(chance);
  final found = roll && target.secretId != null;
  final know = s.knowledge[characterId] ?? const Knowledge();
  return s.copyWith(
    rngState: rng.state,
    resources: s.resources.copyWith(money: s.resources.money - spend),
    knowledge: found
        ? {...s.knowledge, characterId: know.copyWith(secretKnown: true)}
        : s.knowledge,
    log: [
      ...s.log,
      LogEntry(
        kind: found ? LogKind.dug : LogKind.digFailed,
        week: s.week,
        tier: s.tier,
        characterId: characterId,
        data: {'spend': spend},
      ),
    ],
  );
}

/// Whether [ch]'s secret is known to the player and not yet published.
bool canLeak(CareerState s, SimCharacter ch) =>
    s.tier >= 2 &&
    ch.role != 'retired' &&
    ch.id != s.playerId &&
    ch.secretId != null &&
    (s.knowledge[ch.id]?.secretKnown ?? false) &&
    !s.leakedCharacterIds.contains(ch.id);

/// Whether publishing [characterId]'s secret now breaks the player's
/// promise to bury it.
bool betraysBury(CareerState s, String characterId) =>
    s.knowledge[characterId]?.secretBuried ?? false;

/// Publishes [characterId]'s secret as a scandal on them (not the
/// player's): marks it leaked, costs their trust (`leakTrust`), and
/// finishes the rival if it is bad enough. The caller pays any action.
///
/// A secret the player promised to bury may still be published (hardball),
/// but it is a betrayal: it costs `betrayalTrust` more, cancels the IOU
/// they owe for the bury if it is still outstanding, and the log entry
/// says `betrayed` (with the cancelled `iouId`).
CareerState publishSecret(CareerState s, ContentPack c, String characterId) {
  if (s.leakedCharacterIds.contains(characterId)) return s;
  final t = c.tunables;
  final ch = _character(s, characterId);
  final secret = c.secrets.firstWhere((x) => x.id == ch.secretId);
  final destroy =
      characterId == s.rivalId &&
      !s.rivalDestroyed &&
      secret.severity >= t.rivalDestroySeverity;
  final betrayed = betraysBury(s, characterId);
  // The bury is the only way a character comes to owe the player.
  final owed = betrayed
      ? s.ious
            .where(
              (i) =>
                  !i.calledIn &&
                  i.creditorId == 'player' &&
                  i.debtorId == characterId,
            )
            .firstOrNull
      : null;
  final trustCost = t.leakTrust + (betrayed ? t.betrayalTrust : 0);
  return s.copyWith(
    ious: [
      for (final i in s.ious) i.id == owed?.id ? i.copyWith(calledIn: true) : i,
    ],
    scandals: [
      ...s.scandals,
      Scandal(
        evidenceId: secret.id,
        severity: secret.severity,
        week: s.week,
        tier: s.tier,
        subjectId: characterId,
      ),
    ],
    leakedCharacterIds: {...s.leakedCharacterIds, characterId},
    characters: [
      for (final x in s.characters)
        x.id == characterId
            ? x.copyWith(trust: (x.trust + trustCost).clamp(-100, 100))
            : x,
    ],
    rivalDestroyed: s.rivalDestroyed || destroy,
    log: [
      ...s.log,
      LogEntry(
        kind: LogKind.secretLeaked,
        week: s.week,
        tier: s.tier,
        characterId: characterId,
        data: {
          'secretId': secret.id,
          'severity': secret.severity,
          if (betrayed) 'betrayed': true,
          'iouId': ?owed?.id,
        },
      ),
      if (destroy)
        LogEntry(
          kind: LogKind.rivalDestroyed,
          week: s.week,
          tier: s.tier,
          characterId: characterId,
        ),
    ],
  );
}

/// The player's leak: [publishSecret] plus the public's `leakOpinion`.
CareerState leak(CareerState s, ContentPack c, String characterId) {
  final out = publishSecret(s, c, characterId);
  return out.copyWith(
    resources: out.resources.copyWith(
      publicOpinion: (out.resources.publicOpinion + c.tunables.leakOpinion)
          .clamp(0, 100),
    ),
  );
}
