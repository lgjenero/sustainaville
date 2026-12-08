import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/rules/journalist.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/ui/career/ending_view.dart';
import 'package:sustainaville/ui/career/go_public_sheet.dart';
import 'package:sustainaville/ui/career/greybox.dart';
import 'package:sustainaville/ui/career/meeting_view.dart';
import 'package:sustainaville/ui/career/recap_view.dart';

import '../sim/fixture.dart';

final ContentPack pack = loadFixturePack();

Widget _app(Widget child) => MaterialApp(
  home: Scaffold(body: SingleChildScrollView(child: child)),
);

CareerState _started() => reduce(
  generateCareer(content: pack, seed: 3),
  pack,
  const PlayerAction.startWeek(),
);

/// A disgraced career: the player paid a councillor 15k, the journalist
/// published it, and the scandals reached the disgrace threshold.
(CareerState, SimCharacter) _disgraced() {
  final sure = pack.copyWith(
    tunables: pack.tunables.copyWith(
      journalistBase: 1,
      journalistMax: 1,
      journalistHeatFloor: 0,
      disgraceSeverity: 3,
    ),
  );
  final s0 = _started();
  final ch = s0.characters.firstWhere((x) => x.role == 'councillor');
  final s = s0.copyWith(
    resources: s0.resources.copyWith(heat: 50),
    log: [
      ...s0.log,
      LogEntry(
        kind: LogKind.moneyOffered,
        week: s0.week,
        characterId: ch.id,
        data: const {'amount': 15},
      ),
    ],
    evidence: [
      Evidence(
        id: 'ev0',
        kind: LogKind.moneyOffered.name,
        characterId: ch.id,
        severity: 3,
        week: s0.week,
      ),
    ],
  );
  final n = journalistRoll(s, sure);
  expect(n.ending, Ending.disgraced);
  return (n, ch);
}

void main() {
  group('go public sheet', () {
    Future<void> pumpSheet(WidgetTester tester, CareerState s) async {
      await tester.pumpWidget(
        _app(
          GoPublicSheet(
            state: s,
            content: pack,
            actions: const [GoPublic('town_hall')],
          ),
        ),
      );
    }

    testWidgets('shows the full gain on first use', (tester) async {
      await pumpSheet(tester, _started());
      expect(find.textContaining('public opinion +3'), findsOneWidget);
      expect(find.textContaining('heard it before'), findsNothing);
    });

    testWidgets('shows the decayed gain on a second use', (tester) async {
      final s = _started().copyWith(campaignUses: const {'town_hall': 1});
      await pumpSheet(tester, s);
      expect(
        find.textContaining("public opinion +2 (they've heard it before)"),
        findsOneWidget,
      );
      expect(find.textContaining('public opinion +3'), findsNothing);
    });
  });

  group('log text', () {
    test('going public says what opinion it bought', () {
      final s0 = _started();
      final s = reduce(s0, pack, const PlayerAction.goPublic('town_hall'));
      final e = s.log.lastWhere((x) => x.kind == LogKind.wentPublic);
      expect(logText(e, s, pack), contains('public opinion +3'));
    });

    test('a leak that breaks a bury says so', () {
      final s = _started();
      final ch = s.characters.firstWhere((x) => x.role == 'councillor');
      LogEntry leak(Map<String, Object?> data) => LogEntry(
        kind: LogKind.secretLeaked,
        week: 1,
        characterId: ch.id,
        data: data,
      );
      expect(
        logText(leak(const {'secretId': 'x'}), s, pack),
        "You leaked ${ch.name}'s secret to the press.",
      );
      expect(
        logText(leak(const {'secretId': 'x', 'betrayed': true}), s, pack),
        "You leaked ${ch.name}'s secret to the press, though you had "
        'promised to bury it.',
      );
    });

    test('a published scandal names the character and the deal', () {
      final (s, ch) = _disgraced();
      final e = s.log.lastWhere((x) => x.kind == LogKind.scandalPublished);
      expect(
        logText(e, s, pack),
        'The Courier ran a story on the \$15k you gave ${ch.name}.',
      );
    });
  });

  testWidgets('recap shows the record-term opinion change', (tester) async {
    final s0 = _started();
    final atVote = s0.copyWith(
      phase: WeekPhase.vote,
      currentBill: s0.currentBill!.copyWith(
        sponsor: 'player',
        leanShift: {
          for (final c in s0.characters)
            if (c.role == 'councillor') c.id: 100,
        },
      ),
    );
    final s = reduce(atVote, pack, const PlayerAction.castVote(true));
    expect(s.phase, WeekPhase.recap);
    await tester.pumpWidget(
      _app(
        RecapView(
          state: s,
          content: pack,
          actions: legalActions(s, pack),
          onAction: (_) {},
        ),
      ),
    );
    expect(
      find.textContaining('public opinion +${pack.tunables.billPassedOpinion}'),
      findsWidgets,
    );
  });

  testWidgets('disgrace ending lists the stories that added up', (
    tester,
  ) async {
    final (s, ch) = _disgraced();
    final e = s.log.lastWhere((x) => x.kind == LogKind.scandalPublished);
    await tester.pumpWidget(_app(EndingView(state: s, content: pack)));
    expect(find.text('The stories that added up'), findsOneWidget);
    expect(find.text(scandalHeadline(s, pack, e)), findsOneWidget);
    expect(find.textContaining('the \$15k you gave ${ch.name}'), findsWidgets);
  });

  group('heat is shown as direction and band, never a number', () {
    test('deltaText', () {
      expect(deltaText(const {'heat': 10}), 'Heat ↑');
      expect(deltaText(const {'heat': -5}), 'Heat ↓');
      expect(deltaText(const {'heat': 20}, heatAfter: 60), 'Heat ↑ — now hot');
      expect(
        deltaText(const {'trust': 5, 'heat': 10}, heatAfter: 10),
        'Trust +5 · Heat ↑ — now cool',
      );
      expect(
        deltaText(const {'trust': 10, 'betrayed': 1}),
        'Trust +10 · You broke your word to bury it',
      );
    });

    testWidgets('meeting change row after a bribe', (tester) async {
      final s0 = _started();
      final meet = legalActions(s0, pack).whereType<Meet>().firstWhere(
        (m) => !s0.characters
            .firstWhere((x) => x.id == m.characterId)
            .incorruptible,
      );
      var s = reduce(s0, pack, meet);
      s = s.copyWith(resources: s.resources.copyWith(money: 50, heat: 20));
      s = reduce(s, pack, const PlayerAction.move(Move.offerMoney('small')));
      expect(s.meeting!.transcript.last.deltas['heat'], greaterThan(0));
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            contentPackProvider.overrideWith((ref) async => pack),
            saveRepositoryProvider.overrideWith(
              (ref) async => SaveRepository(MemorySaveStore()),
            ),
          ],
          child: MaterialApp(
            home: Scaffold(
              body: MeetingView(
                state: s,
                content: pack,
                meeting: s.meeting!,
                actions: legalActions(s, pack),
                onAction: (_) {},
              ),
            ),
          ),
        ),
      );
      expect(
        find.textContaining('Heat ↑ — now ${heatBand(s.resources.heat)}'),
        findsOneWidget,
      );
      expect(find.textContaining('Heat +'), findsNothing);
    });
  });
}
