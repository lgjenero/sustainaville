import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/rules/actions.dart';
import 'package:sustainaville/sim/rules/meeting.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import 'fixture.dart';
import 'lean_helpers.dart';

void main() {
  final pack = packWith(loadFixturePack(), tagsA: const {'growth': 1});
  final t = pack.tunables;

  /// A neutral career in a meeting with the first voter, who agrees with the
  /// top agenda tag so an appeal lands.
  CareerState setup(List<String?> factions) {
    var s = neutralState(pack);
    final ids = voterIds(s);
    for (final (i, f) in factions.indexed) {
      s = editChar(s, ids[i], (x) => x.copyWith(factionId: f));
    }
    s = editChar(s, ids[0], (x) => x.copyWith(agenda: const {'growth': 2}));
    return s.copyWith(
      phase: WeekPhase.meeting,
      currentBill: s.currentBill!.copyWith(
        clauseIds: [pack.clauses[0].id, pack.clauses[1].id],
        templateId: 'clean_energy',
      ),
      meeting: MeetingState(characterId: ids[0], patience: 5),
    );
  }

  int shiftOf(CareerState s, String id) => s.currentBill!.leanShift[id] ?? 0;

  test('a shift ripples to faction allies', () {
    final s = setup(['builders', 'builders', 'greens', null]);
    final ids = voterIds(s);
    final r = applyMove(s, pack, const Move.appeal());
    final by = shiftOf(r.state, ids[0]);
    final share = (by * t.allyShare).round();
    expect(by, isNot(0));
    expect(share, isNot(0));
    expect(shiftOf(r.state, ids[1]), share);
    expect(shiftOf(r.state, ids[2]), 0);
    expect(shiftOf(r.state, ids[3]), 0);
    expect(r.exchanges.first.deltas['allies'], share);
  });

  test('a shift ripples to every ally once, and does not recurse', () {
    final s = setup(['builders', 'builders', 'builders', 'greens']);
    final ids = voterIds(s);
    final r = applyMove(s, pack, const Move.appeal());
    final by = t.appealGood;
    final share = (by * t.allyShare).round();
    expect(share, isNot(0));
    // The one met moves by the appeal alone: no echo back from the allies.
    expect(shiftOf(r.state, ids[0]), by);
    // Each ally moves by one share: no ripple from ally to ally.
    expect(shiftOf(r.state, ids[1]), share);
    expect(shiftOf(r.state, ids[2]), share);
    expect(shiftOf(r.state, ids[3]), 0);
    expect(r.exchanges.first.deltas['allies'], 2 * share);
  });

  test('a retired ally is not moved', () {
    var s = setup(['builders', 'builders']);
    final ids = voterIds(s);
    s = editChar(s, ids[1], (x) => x.copyWith(role: 'retired'));
    final r = applyMove(s, pack, const Move.appeal());
    expect(shiftOf(r.state, ids[1]), 0);
    expect(r.exchanges.first.deltas.containsKey('allies'), isFalse);
  });

  test('no ripple at tier 1 (no factions drawn)', () {
    for (var seed = 1; seed <= 20; seed++) {
      final s = generateCareer(content: pack, seed: seed);
      expect(s.tier, 1);
      expect(s.characters.where((c) => c.factionId != null), isEmpty);
    }
    final s = setup([null, null, null, null]);
    final r = applyMove(s, pack, const Move.appeal());
    final ids = voterIds(s);
    for (final id in ids.skip(1)) {
      expect(shiftOf(r.state, id), 0);
    }
    expect(r.exchanges.first.deltas.containsKey('allies'), isFalse);
  });

  CareerState withFactionDonor() {
    var s = neutralState(pack);
    final ids = voterIds(s);
    s = editChar(s, ids[0], (x) => x.copyWith(factionId: 'builders'));
    s = editChar(s, ids[1], (x) => x.copyWith(factionId: 'builders'));
    s = editChar(s, ids[2], (x) => x.copyWith(factionId: 'greens'));
    s = s.copyWith(
      characters: [
        for (final x in s.characters)
          x.donorId == 'developer_strings'
              ? x.copyWith(factionId: 'builders')
              : x,
      ],
    );
    return s;
  }

  test('faction money warms its councillors', () {
    final s = withFactionDonor();
    final ids = voterIds(s);
    final n = fundraise(s, pack, 'developer_strings');
    int trust(String id) => n.characters.firstWhere((c) => c.id == id).trust;
    expect(trust(ids[0]), t.factionFundTrust);
    expect(trust(ids[1]), t.factionFundTrust);
    expect(trust(ids[2]), 0);
  });

  test('faction trust skips retired members and retired donors', () {
    var s = withFactionDonor();
    final ids = voterIds(s);
    s = editChar(s, ids[1], (x) => x.copyWith(role: 'retired'));
    // A retired donor of the same faction, and an old serving of the same
    // donor def: neither is warmed, and only the serving donor is paid.
    final donor = s.characters.firstWhere(
      (x) => x.donorId == 'developer_strings',
    );
    final old = donor.copyWith(id: 'c_old', role: 'retired');
    s = s.copyWith(characters: [...s.characters, old]);
    final n = fundraise(s, pack, 'developer_strings');
    int trust(CareerState x, String id) =>
        x.characters.firstWhere((c) => c.id == id).trust;
    expect(trust(n, ids[0]), t.factionFundTrust);
    expect(trust(n, ids[1]), 0);
    expect(trust(n, 'c_old'), 0);
    expect(trust(n, donor.id), 0);
    expect(n.ious.single.creditorId, donor.id);
    // Breaking the demand cools the serving members only.
    final broken = resolvePlayerVote(n, pack, false);
    expect(trust(broken, ids[0]), t.factionFundTrust + t.factionBrokenTrust);
    expect(trust(broken, ids[1]), 0);
    expect(trust(broken, 'c_old'), 0);
  });

  test('breaking a faction donor\'s demand cools them', () {
    final s = fundraise(withFactionDonor(), pack, 'developer_strings');
    final ids = voterIds(s);
    final n = resolvePlayerVote(s, pack, false);
    int trust(String id) => n.characters.firstWhere((c) => c.id == id).trust;
    expect(trust(ids[0]), t.factionFundTrust + t.factionBrokenTrust);
    expect(trust(ids[2]), 0);
    expect(n.log.last.kind, LogKind.favourBroken);
  });
}
