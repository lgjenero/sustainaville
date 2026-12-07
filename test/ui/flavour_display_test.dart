import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/dialogue_store.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/ui/career/hub_view.dart';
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

void main() {
  testWidgets('the recap and hub show stored news, else the template', (
    tester,
  ) async {
    final s = _started();
    final event = pack.event(s.currentEventId!);
    final recap = s.copyWith(phase: WeekPhase.recap);
    Widget recapView(DialogueStore d) => _app(
      RecapView(
        state: recap,
        content: pack,
        actions: const [],
        onAction: (_) {},
        dialogue: d,
      ),
    );

    await tester.pumpWidget(recapView(const DialogueStore()));
    expect(find.text(event.text), findsOneWidget);

    const reworded = 'Reworded news.';
    final stored = DialogueStore({newsKey(s.week, event.id): reworded});
    await tester.pumpWidget(recapView(stored));
    expect(find.text(reworded), findsOneWidget);
    expect(find.text(event.text), findsNothing);

    // Another week's line for the same event is not this week's.
    final otherWeek = DialogueStore({newsKey(s.week + 1, event.id): reworded});
    await tester.pumpWidget(recapView(otherWeek));
    expect(find.text(event.text), findsOneWidget);

    // Tier-1 keys keep their M2 form; another tier's same week is not this.
    expect(newsKey(2, 'e'), 'news:w2:e');
    expect(newsKey(2, 'e', tier: 1), 'news:w2:e');
    expect(newsKey(2, 'e', tier: 2), 'news:t2:w2:e');
    final otherTier = DialogueStore({
      newsKey(s.week, event.id, tier: 2): reworded,
    });
    await tester.pumpWidget(recapView(otherTier));
    expect(find.text(event.text), findsOneWidget);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: HubView(
            state: s,
            content: pack,
            actions: const [],
            onAction: (_) {},
            dialogue: stored,
          ),
        ),
      ),
    );
    expect(find.text(reworded), findsOneWidget);
  });

  testWidgets('the meeting header shows the stored bio, else the written one', (
    tester,
  ) async {
    final s0 = _started();
    final meet = legalActions(s0, pack).whereType<Meet>().first;
    final s = reduce(s0, pack, meet);
    final ch = s.characters.firstWhere((x) => x.id == meet.characterId);
    final title = pack.archetype(ch.archetypeId).title;

    Future<void> pump(DialogueStore d) async {
      final store = MemorySaveStore();
      await SaveRepository(store).saveDialogue(d);
      await tester.pumpWidget(
        ProviderScope(
          key: UniqueKey(),
          overrides: [
            contentPackProvider.overrideWith((ref) async => pack),
            saveRepositoryProvider.overrideWith(
              (ref) async => SaveRepository(store),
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
      await tester.pumpAndSettle();
    }

    await pump(const DialogueStore());
    expect(find.text('$title. ${ch.bio}'), findsOneWidget);

    await pump(DialogueStore({bioKey(ch.id): 'Re-voiced bio.'}));
    expect(find.text('$title. Re-voiced bio.'), findsOneWidget);
  });
}
