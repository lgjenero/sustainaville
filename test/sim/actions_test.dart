import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/actions.dart';

import 'fixture.dart';
import 'lean_helpers.dart';

void main() {
  final pack = packWith(loadFixturePack(), tagsA: const {'growth': 1});
  CareerState base({int money = 20}) {
    final s = neutralState(pack);
    return s.copyWith(resources: s.resources.copyWith(money: money));
  }

  String donorChar(CareerState s, String donorId) =>
      s.characters.firstWhere((c) => c.donorId == donorId).id;

  test('fundraising adds money and strings', () {
    final s = base(money: 0);
    final n = fundraise(s, pack, 'developer_strings');
    expect(n.resources.money, 10);
    expect(n.ious.single.creditorId, donorChar(s, 'developer_strings'));
    expect(n.ious.single.debtorId, 'player');
    expect(n.ious.single.demandTag, 'growth');
    expect(n.log.last.kind, LogKind.donorStrings);
    final clean = fundraise(s, pack, 'developer_clean');
    expect(clean.resources.money, 5);
    expect(clean.ious, isEmpty);
    expect(() => fundraise(s, pack, 'nope'), throwsArgumentError);
  });

  test('dirty donation adds heat and evidence', () {
    final n = fundraise(base(), pack, 'developer_dirty');
    expect(n.resources.heat, pack.tunables.dirtyDonationHeat);
    expect(n.evidence.single.severity, pack.tunables.dirtyDonationSeverity);
    expect(n.evidence.single.kind, 'dirtyDonation');
    expect(n.log.map((e) => e.kind), contains(LogKind.dirtyDonation));
  });

  test('go public needs money', () {
    expect(
      () => goPublic(base(money: 1), pack, 'town_hall'),
      throwsArgumentError,
    );
    expect(() => goPublic(base(), pack, 'nope'), throwsArgumentError);
    expect(
      () => goPublic(base().copyWith(currentBill: null), pack, 'town_hall'),
      throwsArgumentError,
    );
  });

  test('go public raises bill support and opinion', () {
    final s = base();
    final n = goPublic(s, pack, 'ad_push');
    expect(n.resources.money, 17);
    expect(n.resources.publicOpinion, s.resources.publicOpinion + 1);
    expect(n.currentBill!.publicSupport, 58);
    expect(n.log.last.kind, LogKind.wentPublic);
  });

  test('reusing a campaign decays its opinion gain', () {
    final t = pack.tunables;
    var s = base(money: 20).copyWith(
      resources: base().resources.copyWith(money: 20, publicOpinion: 40),
    );
    final gains = <int>[];
    for (var i = 0; i < 3; i++) {
      final n = goPublic(s, pack, 'town_hall');
      gains.add(n.resources.publicOpinion - s.resources.publicOpinion);
      s = n;
    }
    expect(s.campaignUses, {'town_hall': 3});
    expect(gains, [
      for (var i = 0; i < 3; i++)
        (3 * math.pow(t.campaignRepeatDecay, i)).round(),
    ]);
    expect(gains.first, greaterThan(gains.last));
    // Another campaign starts fresh.
    final other = goPublic(s, pack, 'ad_push');
    expect(other.resources.publicOpinion, s.resources.publicOpinion + 1);
    expect(other.campaignUses, {'town_hall': 3, 'ad_push': 1});
  });

  test('campaignGain predicts the applied gain on every repeat', () {
    var s = base(money: 20).copyWith(
      resources: base().resources.copyWith(money: 20, publicOpinion: 40),
    );
    final predicted = <int>[];
    for (var i = 0; i < 3; i++) {
      final gain = campaignGain(s, pack, 'town_hall');
      predicted.add(gain);
      final n = goPublic(s, pack, 'town_hall');
      expect(
        n.resources.publicOpinion - s.resources.publicOpinion,
        gain,
        reason: 'use ${i + 1}',
      );
      expect(n.log.last.data['opinionDelta'], gain, reason: 'use ${i + 1}');
      s = n;
    }
    expect(predicted, [3, 2, 1]);
  });

  test('the went-public log records the opinion actually gained', () {
    final s = base().copyWith(
      resources: base().resources.copyWith(publicOpinion: 99),
    );
    final n = goPublic(s, pack, 'town_hall');
    expect(n.resources.publicOpinion, 100);
    expect(n.log.last.data['opinionDelta'], 1);
  });

  test('donor calls in IOU on a matching bill', () {
    final s = fundraise(base(), pack, 'developer_strings');
    expect(demandForBill(s, pack)!.id, 'iou0');
    final tagless = s.copyWith(
      currentBill: s.currentBill!.copyWith(clauseIds: [pack.clauses[1].id]),
    );
    expect(demandForBill(tagless, pack), isNull);
  });

  test('breaking a promise costs trust', () {
    final s = fundraise(base(), pack, 'developer_strings');
    final id = donorChar(s, 'developer_strings');
    final n = resolvePlayerVote(s, pack, false);
    expect(n.characters.firstWhere((c) => c.id == id).trust, -40);
    expect(n.ious.single.calledIn, isTrue);
    expect(n.resources.publicOpinion, s.resources.publicOpinion - 5);
    expect(n.log.last.kind, LogKind.favourBroken);
  });

  test('keeping a promise clears the IOU', () {
    final s = fundraise(base(), pack, 'developer_strings');
    final n = resolvePlayerVote(s, pack, true);
    expect(n.ious.single.calledIn, isTrue);
    expect(n.characters, s.characters);
    expect(n.resources, s.resources);
    expect(demandForBill(n, pack), isNull);
    expect(resolvePlayerVote(n, pack, false), n);
  });
}
