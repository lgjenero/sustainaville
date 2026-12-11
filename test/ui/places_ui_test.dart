import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/content/tunables.dart';
import 'package:sustainaville/sim/engine.dart';
import "package:sustainaville/game/save_repository.dart";
import "package:sustainaville/sim/model/action.dart";
import "package:sustainaville/sim/model/world.dart";
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/places.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/ui/career/bill_sheet.dart';
import 'package:sustainaville/ui/career/draft_sheet.dart';
import 'package:sustainaville/ui/career/election_view.dart';
import 'package:sustainaville/ui/career/ending_view.dart';
import 'package:sustainaville/ui/career/greybox.dart';
import 'package:sustainaville/ui/career/hub_view.dart';
import 'package:sustainaville/ui/career/meeting_view.dart';
import 'package:sustainaville/ui/career/promotion_view.dart';
import 'package:sustainaville/ui/career/recap_view.dart';
import 'package:sustainaville/ui/career/site_picker.dart';
import 'package:sustainaville/ui/career/vote_view.dart';

import "../helpers/career_helpers.dart" show harness;

final ContentPack shipped = parseContent({
  for (final f in contentFileNames)
    '$f.json': File('assets/content/$f.json').readAsStringSync(),
});

const _minus = '−';

CareerState _career() => generateCareer(content: shipped, seed: 1);

CareerState _billOf(
  List<String> clauses, {
  String sponsor = 'player',
  String? site,
  String template = 'energy_from_waste',
  CareerState? from,
}) => (from ?? _career()).copyWith(
  phase: WeekPhase.actions,
  week: 2,
  actionsLeft: 3,
  currentBill: Bill(
    id: 'b',
    templateId: template,
    title: 'The bill',
    sponsor: sponsor,
    clauseIds: clauses,
    publicSupport: 50,
    sitePlaceId: site,
  ),
);

CareerState _incinerator({String? site = 'riverside'}) =>
    _billOf(['incinerator', 'bin_contract_extension'], site: site);

String _councillorAt(CareerState s, String placeId) =>
    s.characters.firstWhere((c) => c.placeId == placeId).name;

Widget _app(Widget body, {double scale = 1}) => MaterialApp(
  builder: (context, child) => MediaQuery(
    data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
    child: child!,
  ),
  home: Greybox(
    child: Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: body,
      ),
    ),
  ),
);

Finder _in(String placeId, Finder f) =>
    find.descendant(of: find.byKey(ValueKey('site-$placeId')), matching: f);

/// Plays [s]'s bill to its recap with every voter for it.
CareerState _passed(CareerState s) {
  final pushed = s.copyWith(
    phase: WeekPhase.vote,
    currentBill: s.currentBill!.copyWith(
      leanShift: {
        for (final ch in s.characters)
          if (ch.role == 'councillor') ch.id: 100,
      },
    ),
  );
  return reduce(pushed, shipped, const PlayerAction.castVote(true));
}

void main() {
  group('the picker', () {
    testWidgets('a player bill asks where, and shows each place', (t) async {
      final s = _incinerator();
      await t.pumpWidget(
        _app(SitePicker(state: s, content: shipped, onAction: (_) {})),
      );
      expect(find.text('Where does the incinerator go?'), findsOneWidget);
      expect(find.byType(InkWell), findsNWidgets(4));
      Finder row(String id, String text) => _in(id, find.text(text));

      expect(row('riverside', 'Riverside flats'), findsOneWidget);
      expect(row('riverside', '20% of voters'), findsOneWidget);
      expect(row('riverside', 'Few will fight it'), findsOneWidget);
      expect(row('riverside', 'Votes ${_minus}1.1'), findsOneWidget);
      expect(row('riverside', 'Extra air ${_minus}4.5'), findsOneWidget);
      expect(
        row('riverside', 'A lot already'),
        findsOneWidget,
        reason: 'burden 3',
      );
      expect(row('riverside', _councillorAt(s, 'riverside')), findsOneWidget);
      expect(
        _in('riverside', find.textContaining('Rented flats')),
        findsOneWidget,
      );

      expect(row('hillcrest', 'Votes ${_minus}2.2'), findsOneWidget);
      expect(row('hillcrest', 'Extra air ${_minus}1.5'), findsOneWidget);
      expect(row('hillcrest', 'Some already'), findsOneWidget);
      expect(row('market_row', 'Will fight hard'), findsOneWidget);
      expect(row('market_row', 'Votes ${_minus}5.2'), findsOneWidget);
      expect(row('sutton', 'Votes ${_minus}3.8'), findsOneWidget);
      expect(row('sutton', 'Extra air 0'), findsOneWidget);
      expect(row('sutton', 'Nothing dumped here'), findsOneWidget);
    });

    testWidgets('clout words follow the clout, and organising raises it', (
      t,
    ) async {
      final s = _incinerator();
      final organised = s.copyWith(
        places: {
          ...s.places,
          'hillcrest': s.places['hillcrest']!.copyWith(organised: true),
        },
      );
      await t.pumpWidget(
        _app(SitePicker(state: organised, content: shipped, onAction: (_) {})),
      );
      expect(_in('hillcrest', find.text('Will fight hard')), findsOneWidget);
      expect(_in('hillcrest', find.text('Few will fight it')), findsNothing);
    });

    testWidgets('eyesores and benefits show no Air; benefits say thank', (
      t,
    ) async {
      for (final (clause, word) in [
        ('moor_wind_farm', 'Few will fight it'),
        ('urban_parks', 'Few will thank you'),
      ]) {
        final s = _billOf([clause, 'bin_contract_extension']);
        await t.pumpWidget(
          _app(SitePicker(state: s, content: shipped, onAction: (_) {})),
        );
        expect(
          find.textContaining(RegExp('air', caseSensitive: false)),
          findsNothing,
          reason: clause,
        );
        expect(find.text(word), findsWidgets, reason: clause);
      }
      final s = _billOf(['urban_parks', 'bin_contract_extension']);
      await t.pumpWidget(
        _app(SitePicker(state: s, content: shipped, onAction: (_) {})),
      );
      expect(
        _in('market_row', find.text('Many will thank you')),
        findsOneWidget,
      );
      expect(find.textContaining('fight'), findsNothing);
      // A benefit gains votes: a plus sign.
      expect(_in('sutton', find.textContaining('Votes +')), findsOneWidget);
    });

    testWidgets('the councillor shows ? until their lean is learned', (
      t,
    ) async {
      var s = _incinerator();
      await t.pumpWidget(
        _app(SitePicker(state: s, content: shipped, onAction: (_) {})),
      );
      expect(find.byKey(const ValueKey('site-lean-riverside')), findsOneWidget);
      Text lean() =>
          t.widget<Text>(find.byKey(const ValueKey('site-lean-riverside')));
      expect(lean().data, '?');

      final ch = s.characters.firstWhere((c) => c.placeId == 'riverside');
      s = s.copyWith(
        knowledge: {
          ...s.knowledge,
          ch.id: Knowledge(leanKnownWeek: s.week),
        },
      );
      await t.pumpWidget(
        _app(SitePicker(state: s, content: shipped, onAction: (_) {})),
      );
      expect(lean().data, isNot('?'));
    });

    testWidgets('tapping another row dispatches ChooseSite', (t) async {
      final actions = <PlayerAction>[];
      final s = _incinerator();
      await t.pumpWidget(
        _app(SitePicker(state: s, content: shipped, onAction: actions.add)),
      );
      await t.ensureVisible(find.byKey(const ValueKey('site-sutton')));
      await t.tap(find.byKey(const ValueKey('site-sutton')));
      expect(actions, [const PlayerAction.chooseSite('sutton')]);
      // The chosen row is marked by an icon, not colour alone.
      expect(
        _in('riverside', find.byIcon(Icons.radio_button_checked)),
        findsOneWidget,
      );
      expect(
        _in('sutton', find.byIcon(Icons.radio_button_unchecked)),
        findsOneWidget,
      );
    });

    testWidgets('the default is marked as the chief\'s, whatever is picked', (
      t,
    ) async {
      const burden = 'Your chief of staff suggests here: fewest votes lost';
      for (final site in [null, 'riverside', 'sutton']) {
        final s = _incinerator(site: site);
        await t.pumpWidget(
          _app(SitePicker(state: s, content: shipped, onAction: (_) {})),
        );
        expect(find.text(burden), findsOneWidget, reason: '$site');
        expect(_in('riverside', find.text(burden)), findsOneWidget);
        expect(
          _in(site ?? 'riverside', find.byIcon(Icons.radio_button_checked)),
          findsOneWidget,
        );
      }
      final handle = t.ensureSemantics();
      await t.pumpAndSettle();
      expect(
        t.getSemantics(find.byKey(const ValueKey('site-riverside'))).label,
        contains(burden),
      );
      handle.dispose();

      final benefit = _billOf(['urban_parks', 'bin_contract_extension']);
      await t.pumpWidget(
        _app(SitePicker(state: benefit, content: shipped, onAction: (_) {})),
      );
      expect(
        _in(
          siteOf(benefit, shipped, benefit.currentBill!)!,
          find.text('Your chief of staff suggests here: most votes won'),
        ),
        findsOneWidget,
      );
      // Nobody suggests anything where there is nothing to choose.
      final rival = _billOf(['incinerator'], sponsor: 'rival');
      await t.pumpWidget(
        _app(SitePicker(state: rival, content: shipped, onAction: (_) {})),
      );
      expect(find.textContaining('chief of staff'), findsNothing);
    });

    testWidgets('rows are labelled for screen readers', (t) async {
      final handle = t.ensureSemantics();
      final s = _incinerator();
      await t.pumpWidget(
        _app(SitePicker(state: s, content: shipped, onAction: (_) {})),
      );
      final node = t.getSemantics(find.byKey(const ValueKey('site-riverside')));
      expect(node.label, contains('Riverside flats'));
      expect(node.label, contains('Votes'));
      expect(node.flagsCollection.isSelected, isNotNull);
      handle.dispose();
    });

    testWidgets('a rival bill shows where it goes and cannot be tapped', (
      t,
    ) async {
      final s = _billOf([
        'incinerator',
        'bin_contract_extension',
      ], sponsor: 'rival');
      final at = siteOf(s, shipped, s.currentBill!)!;
      await t.pumpWidget(
        _app(SitePicker(state: s, content: shipped, onAction: (_) {})),
      );
      expect(find.text('Where does the incinerator go?'), findsNothing);
      expect(find.text('Where the incinerator goes'), findsOneWidget);
      expect(find.byKey(ValueKey('site-$at')), findsOneWidget);
      expect(find.byType(InkWell), findsNothing);
      expect(find.byType(Radio), findsNothing);
      final rows = find.byWidgetPredicate(
        (w) =>
            w.key.toString().startsWith("[<'site-") &&
            !w.key.toString().contains('lean'),
      );
      expect(rows, findsOneWidget);
    });

    testWidgets('evidence and organising risks are spelt out', (t) async {
      final s = _incinerator();
      await t.pumpWidget(
        _app(SitePicker(state: s, content: shipped, onAction: (_) {})),
      );
      const look = 'The Courier may look into it';
      const organise = 'People there may organise';
      // Clout 1 with burden 3: evidence. Mood -45: organise.
      expect(_in('riverside', find.text(look)), findsOneWidget);
      expect(_in('riverside', find.text(organise)), findsOneWidget);
      // Burden 1 is under the evidence line, but mood -45 can organise.
      expect(_in('hillcrest', find.text(look)), findsNothing);
      expect(_in('hillcrest', find.text(organise)), findsOneWidget);
      // Clout 3: no evidence.
      expect(_in('market_row', find.text(look)), findsNothing);
    });

    testWidgets('eyesores and benefits show the risks that fit them', (
      t,
    ) async {
      final eyesore = _billOf(['moor_wind_farm', 'bin_contract_extension']);
      await t.pumpWidget(
        _app(SitePicker(state: eyesore, content: shipped, onAction: (_) {})),
      );
      expect(find.text('The Courier may look into it'), findsNothing);
      // Anger is enough, whatever was there before: Sutton had nothing.
      expect(
        _in('sutton', find.text('People there may organise')),
        findsOneWidget,
      );
      expect(
        _in('riverside', find.text('People there may organise')),
        findsOneWidget,
      );
      final benefit = _billOf(['urban_parks', 'bin_contract_extension']);
      await t.pumpWidget(
        _app(SitePicker(state: benefit, content: shipped, onAction: (_) {})),
      );
      expect(find.textContaining('Courier'), findsNothing);
      expect(find.textContaining('organise'), findsNothing);
    });

    testWidgets('an organised place shows no organising risk', (t) async {
      final s = _incinerator();
      final organised = s.copyWith(
        places: {
          ...s.places,
          'riverside': s.places['riverside']!.copyWith(organised: true),
        },
      );
      await t.pumpWidget(
        _app(SitePicker(state: organised, content: shipped, onAction: (_) {})),
      );
      expect(
        _in('riverside', find.text('People there may organise')),
        findsNothing,
      );
    });

    testWidgets('a rival bill ties its costs to a yes vote', (t) async {
      final s = _billOf([
        'incinerator',
        'bin_contract_extension',
      ], sponsor: 'rival');
      final at = siteOf(s, shipped, s.currentBill!)!;
      await t.pumpWidget(
        _app(SitePicker(state: s, content: shipped, onAction: (_) {})),
      );
      expect(_in(at, find.textContaining(' if you vote yes')), findsWidgets);
      final votes = _in(at, find.textContaining('Votes '));
      expect(t.widget<Text>(votes).data, endsWith(' if you vote yes'));
      // The player's own bill carries no such words.
      final own = _incinerator();
      await t.pumpWidget(
        _app(SitePicker(state: own, content: shipped, onAction: (_) {})),
      );
      expect(find.textContaining('if you vote yes'), findsNothing);
    });

    testWidgets('null onAction is read-only', (t) async {
      await t.pumpWidget(
        _app(SitePicker(state: _incinerator(), content: shipped)),
      );
      expect(find.byType(InkWell), findsNothing);
      expect(find.byKey(const ValueKey('site-riverside')), findsOneWidget);
    });

    testWidgets('no sited clause, or no places, shows nothing', (t) async {
      final plain = _billOf(['bin_contract_extension']);
      await t.pumpWidget(
        _app(SitePicker(state: plain, content: shipped, onAction: (_) {})),
      );
      expect(find.byType(Section), findsNothing);

      final bare = _incinerator().copyWith(places: {});
      await t.pumpWidget(
        _app(SitePicker(state: bare, content: shipped, onAction: (_) {})),
      );
      expect(find.byType(Section), findsNothing);
    });

    testWidgets('no overflow at 375x667 and text scale 1.5; rows >= 44', (
      t,
    ) async {
      t.view.physicalSize = const Size(375, 667);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(
        _app(
          SitePicker(state: _incinerator(), content: shipped, onAction: (_) {}),
          scale: 1.5,
        ),
      );
      expect(t.takeException(), isNull);
      for (final id in ['riverside', 'hillcrest', 'market_row', 'sutton']) {
        expect(
          t.getSize(find.byKey(ValueKey('site-$id'))).height,
          greaterThanOrEqualTo(44),
          reason: id,
        );
      }
    });
  });

  group('the bill sheet', () {
    testWidgets('puts the picker under the clause cards', (t) async {
      final s = _incinerator();
      await t.pumpWidget(
        _app(BillSheet(state: s, content: shipped, onAction: (_) {})),
      );
      expect(find.text('Where does the incinerator go?'), findsOneWidget);
      expect(
        t.getTopLeft(find.text('A rubbish incinerator')).dy,
        lessThan(t.getTopLeft(find.text('Where does the incinerator go?')).dy),
      );
    });

    testWidgets('a bill with no sited clause has no picker', (t) async {
      await t.pumpWidget(
        _app(
          BillSheet(
            state: _billOf(['bin_contract_extension']),
            content: shipped,
          ),
        ),
      );
      expect(find.textContaining('Where does'), findsNothing);
    });

    testWidgets('the modal sheet updates in place when a row is chosen', (
      t,
    ) async {
      t.view.physicalSize = const Size(900, 1800);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      var state = _incinerator();
      late StateSetter set;
      await t.pumpWidget(
        harness(
          MemorySaveStore(),
          StatefulBuilder(
            builder: (context, setState) {
              set = setState;
              return Greybox(
                child: Scaffold(
                  body: HubView(
                    state: state,
                    content: shipped,
                    actions: legalActions(state, shipped),
                    onAction: (a) =>
                        set(() => state = reduce(state, shipped, a)),
                  ),
                ),
              );
            },
          ),
        ),
      );
      await t.tap(find.text('Read the bill'));
      await t.pumpAndSettle();
      expect(
        _in('riverside', find.byIcon(Icons.radio_button_checked)),
        findsOneWidget,
      );
      await t.ensureVisible(find.byKey(const ValueKey('site-sutton')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const ValueKey('site-sutton')));
      await t.pumpAndSettle();
      expect(state.currentBill!.sitePlaceId, 'sutton');
      expect(
        _in('sutton', find.byIcon(Icons.radio_button_checked)),
        findsOneWidget,
      );
      expect(
        _in('riverside', find.byIcon(Icons.radio_button_checked)),
        findsNothing,
      );
    });
  });

  group('the bill card on the hub', () {
    const line = ValueKey('bill-site');
    final change = find.widgetWithText(TextButton, 'Change');

    /// The hub over [start], playing what is tapped. Returns the live state.
    Future<CareerState Function()> hub(
      WidgetTester t,
      CareerState start,
    ) async {
      var state = start;
      await t.pumpWidget(
        MaterialApp(
          home: StatefulBuilder(
            builder: (context, set) => Greybox(
              child: Scaffold(
                body: HubView(
                  state: state,
                  content: shipped,
                  actions: legalActions(state, shipped),
                  onAction: (a) => set(() => state = reduce(state, shipped, a)),
                ),
              ),
            ),
          ),
        ),
      );
      return () => state;
    }

    void phone(WidgetTester t) {
      t.view.physicalSize = const Size(375, 667);
      t.view.devicePixelRatio = 1;
      t.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(t.view.reset);
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    }

    testWidgets(
      'says where it goes, and Change opens the picker, at 375x667 '
      'and text scale 1.5',
      (t) async {
        phone(t);
        final live = await hub(t, _incinerator());
        expect(
          t.widget<Text>(find.byKey(line)).data,
          'The incinerator goes to Riverside flats',
        );
        await t.ensureVisible(change);
        await t.pumpAndSettle();
        expect(t.takeException(), isNull);
        final size = t.getSize(change);
        expect(size.height, greaterThanOrEqualTo(44));
        expect(size.width, greaterThanOrEqualTo(44));
        final handle = t.ensureSemantics();
        await t.pump();
        expect(
          find.bySemanticsLabel('Change where the incinerator goes'),
          findsOneWidget,
        );
        handle.dispose();

        await t.tap(change);
        await t.pumpAndSettle();
        expect(t.takeException(), isNull);
        // The picker is on screen, not below the fold.
        expect(
          t.getTopLeft(find.text('Where does the incinerator go?')).dy,
          inInclusiveRange(0, 560),
        );
        await t.ensureVisible(find.byKey(const ValueKey('site-sutton')));
        await t.pumpAndSettle();
        await t.tap(find.byKey(const ValueKey('site-sutton')));
        await t.pumpAndSettle();
        expect(live().currentBill!.sitePlaceId, 'sutton');
        expect(
          t.widget<Text>(find.byKey(line)).data,
          'The incinerator goes to Sutton and the Upper Wend',
        );
      },
      variant: const TargetPlatformVariant({
        TargetPlatform.android,
        TargetPlatform.iOS,
        TargetPlatform.macOS,
      }),
    );

    testWidgets('Change is 44 px on every platform at text scale 1', (t) async {
      await hub(t, _incinerator());
      await t.ensureVisible(change);
      await t.pumpAndSettle();
      final size = t.getSize(change);
      expect(size.height, greaterThanOrEqualTo(44));
      expect(size.width, greaterThanOrEqualTo(44));
    }, variant: TargetPlatformVariant.all());

    testWidgets('a rival bill shows the place only', (t) async {
      phone(t);
      final s = _billOf(['incinerator'], sponsor: 'rival');
      await hub(t, s);
      final at = siteOf(s, shipped, s.currentBill!)!;
      expect(
        t.widget<Text>(find.byKey(line)).data,
        'The incinerator goes to ${shipped.place(at).name}',
      );
      expect(change, findsNothing);
      expect(t.takeException(), isNull);
    });

    testWidgets('a place named with The reads as a sentence', (t) async {
      final s = _billOf(['incinerator']);
      await hub(
        t,
        s.copyWith(
          tier: 3,
          places: startPlaces(shipped, 3),
          currentBill: s.currentBill!.copyWith(sitePlaceId: 'uplands'),
        ),
      );
      expect(
        t.widget<Text>(find.byKey(line)).data,
        'The incinerator goes to the uplands',
      );
    });

    testWidgets('no places, or nothing sited, shows nothing', (t) async {
      for (final s in [
        _incinerator().copyWith(places: {}),
        _billOf(['bin_contract_extension']),
      ]) {
        await hub(t, s);
        expect(find.byKey(line), findsNothing);
        expect(change, findsNothing);
      }
    });

    testWidgets('Read the bill still opens at the top', (t) async {
      phone(t);
      await hub(t, _incinerator());
      await t.ensureVisible(find.text('Read the bill'));
      await t.tap(find.text('Read the bill'));
      await t.pumpAndSettle();
      expect(find.text('The bill').hitTestable(), findsOneWidget);
    });
  });

  group('councillors and their places', () {
    testWidgets('the hub vote board names each councillor\'s place', (t) async {
      t.view.physicalSize = const Size(900, 3000);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      final s = _incinerator();
      await t.pumpWidget(
        _app(
          HubView(
            state: s,
            content: shipped,
            actions: legalActions(s, shipped),
            onAction: (_) {},
          ),
        ),
      );
      for (final ch in s.characters.where((c) => c.placeId != null)) {
        final w = t.widget<Text>(find.byKey(ValueKey('place-${ch.id}')));
        expect(w.data, shipped.place(ch.placeId!).name);
      }
    });

    testWidgets('the meeting header names the place', (t) async {
      final s0 = _incinerator();
      final meet = legalActions(s0, shipped).whereType<Meet>().firstWhere(
        (m) => s0.characters.any(
          (c) => c.id == m.characterId && c.placeId != null,
        ),
      );
      final s = reduce(s0, shipped, meet);
      final ch = s.characters.firstWhere((c) => c.id == meet.characterId);
      await t.pumpWidget(
        harness(
          MemorySaveStore(),
          Scaffold(
            body: MeetingView(
              state: s,
              content: shipped,
              meeting: s.meeting!,
              actions: legalActions(s, shipped),
              onAction: (_) {},
            ),
          ),
        ),
      );
      await t.pumpAndSettle();
      expect(
        t.widget<Text>(find.byKey(const ValueKey('meeting-place'))).data,
        'Speaks for ${shipped.place(ch.placeId!).name}',
      );
    });

    testWidgets('nothing appears when the career has no places', (t) async {
      final s = _incinerator().copyWith(
        places: {},
        characters: [
          for (final c in _incinerator().characters) c.copyWith(placeId: null),
        ],
      );
      t.view.physicalSize = const Size(900, 3000);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(
        _app(
          HubView(
            state: s,
            content: shipped,
            actions: legalActions(s, shipped),
            onAction: (_) {},
          ),
        ),
      );
      expect(
        find.byWidgetPredicate(
          (w) =>
              w.key is ValueKey &&
              '${(w.key! as ValueKey).value}'.startsWith('place-'),
        ),
        findsNothing,
      );
    });
  });

  group('the draft sheet', () {
    testWidgets('disables a second sited clause', (t) async {
      final s = _incinerator();
      await t.pumpWidget(_app(DraftSheet(state: s, content: shipped)));
      CheckboxListTile tile(String id) =>
          t.widget<CheckboxListTile>(find.byKey(ValueKey('draft-$id')));
      expect(tile('landfill_extension').onChanged, isNull);
      // The one already chosen can still be cut, and unsited ones added.
      expect(tile('incinerator').onChanged, isNotNull);
      expect(tile('bin_contract_extension').onChanged, isNotNull);
    });
  });

  group('the vote, recap, election, promotion and ending', () {
    testWidgets('the vote screen shows where the bill goes, read-only', (
      t,
    ) async {
      final s = _incinerator().copyWith(phase: WeekPhase.vote);
      await t.pumpWidget(
        _app(
          VoteView(
            state: s,
            content: shipped,
            actions: legalActions(s, shipped),
            onAction: (_) {},
          ),
        ),
      );
      expect(find.byKey(const ValueKey('site-riverside')), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('site-riverside')),
          matching: find.byType(InkWell),
        ),
        findsNothing,
      );
    });

    testWidgets('the recap says where it went, the mood and the air cost', (
      t,
    ) async {
      final s = _passed(_incinerator());
      expect(s.phase, WeekPhase.recap);
      t.view.physicalSize = const Size(900, 3000);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(
        _app(
          RecapView(
            state: s,
            content: shipped,
            actions: legalActions(s, shipped),
            onAction: (_) {},
          ),
        ),
      );
      expect(find.text('Where it went'), findsOneWidget);
      expect(
        find.text('Incinerator: built at Riverside flats.'),
        findsOneWidget,
      );
      expect(find.text('Mood at Riverside flats: ${_minus}45'), findsOneWidget);
      // Burden 3 before it, size 3: 3 x 3 x 0.5.
      expect(find.text('Air ${_minus}4.5'), findsOneWidget);
      // Said once: the log line under "This week" is not repeated.
      expect(find.textContaining('built at Riverside flats'), findsOneWidget);
    });

    testWidgets('a place organising is told once: in the next recap, or before '
        'the election', (t) async {
      t.view.physicalSize = const Size(900, 4000);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      final sure = shipped.copyWith(
        tunables: shipped.tunables.copyWith(organiseChance: 1),
      );
      final told = find.textContaining(
        'Riverside flats has organised against you.',
      );
      Widget recap(CareerState s) => _app(
        RecapView(
          state: s,
          content: sure,
          actions: legalActions(s, sure),
          onAction: (_) {},
        ),
      );
      Widget election(CareerState s) => _app(
        ElectionView(
          state: s,
          content: sure,
          actions: legalActions(s, sure),
          onHold: (_) {},
        ),
      );
      // From one recap, on to the next one or the election.
      CareerState on(CareerState s) {
        s = reduce(s, sure, const PlayerAction.nextWeek());
        while (s.phase != WeekPhase.recap && s.phase != WeekPhase.election) {
          s = reduce(
            s,
            sure,
            s.phase == WeekPhase.actions
                ? const PlayerAction.toVote()
                : legalActions(s, sure).first,
          );
        }
        return s;
      }

      final weeks = termWeeks(_incinerator());
      for (final week in [2, weeks - 1, weeks]) {
        // Passed in [week]; the engine logs the organising as it closes.
        // No public pot: later bills go to the vote unpaid for.
        var s = _passed(_incinerator().copyWith(week: week, pot: null));
        await t.pumpWidget(recap(s));
        expect(told, findsNothing, reason: 'week $week, before');
        s = on(s);
        expect(s.places['riverside']!.organised, isTrue);
        final last = week == weeks;
        expect(s.phase, last ? WeekPhase.election : WeekPhase.recap);
        await t.pumpWidget(last ? election(s) : recap(s));
        expect(told, findsOneWidget, reason: 'week $week, after');
        if (last) continue;
        s = on(s);
        await t.pumpWidget(
          s.phase == WeekPhase.election ? election(s) : recap(s),
        );
        expect(told, findsNothing, reason: 'week $week, once only');
      }
    });

    testWidgets('the election result has a Places line', (t) async {
      final s = _incinerator();
      final before = s.copyWith(
        phase: WeekPhase.election,
        places: {
          ...s.places,
          'riverside': s.places['riverside']!.copyWith(mood: -45),
        },
      );
      await t.pumpWidget(
        _app(
          ElectionResultView(
            before: before,
            ended: before.copyWith(phase: WeekPhase.promotion),
            content: shipped,
            onContinue: () {},
          ),
        ),
      );
      expect(find.textContaining('Places: '), findsOneWidget);
      await t.pumpAndSettle();
    });

    testWidgets('no Places line without places', (t) async {
      final before = _incinerator().copyWith(
        phase: WeekPhase.election,
        places: {},
      );
      await t.pumpWidget(
        _app(
          ElectionResultView(
            before: before,
            ended: before.copyWith(phase: WeekPhase.promotion),
            content: shipped,
            onContinue: () {},
          ),
        ),
      );
      expect(find.textContaining('Places'), findsNothing);
      await t.pumpAndSettle();
    });

    testWidgets('promotion lists what follows you', (t) async {
      var s = _passed(_incinerator());
      s = s.copyWith(
        phase: WeekPhase.election,
        week: shipped.tunables.weeksFor(s.tier),
        resources: s.resources.copyWith(publicOpinion: 100),
      );
      s = reduce(s, shipped, const PlayerAction.holdElection());
      expect(s.phase, WeekPhase.promotion);
      t.view.physicalSize = const Size(900, 3000);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(
        _app(PromotionView(state: s, content: shipped, onPromote: () {})),
      );
      expect(find.text('What follows you'), findsOneWidget);
      expect(find.text('Riverside flats: the incinerator'), findsOneWidget);
    });

    testWidgets('promotion counts what could still come out', (t) async {
      final s = _incinerator().copyWith(
        phase: WeekPhase.promotion,
        tierScores: [10.0],
      );
      // Bribes and sites count too, not only deals.
      Evidence of(LogKind kind) =>
          Evidence(id: kind.name, kind: kind.name, severity: 1, week: 1);
      final out = of(LogKind.moneyOffered).copyWith(published: true);
      for (final (open, line) in [
        (<Evidence>[], 'Nothing on the record that could still come out.'),
        (
          [of(LogKind.sited)],
          '1 thing on the record that could still come out.',
        ),
        (
          [of(LogKind.sited), of(LogKind.dirtyDonation)],
          '2 things on the record that could still come out.',
        ),
      ]) {
        await t.pumpWidget(
          _app(
            PromotionView(
              state: s.copyWith(evidence: [out, ...open]),
              content: shipped,
              onPromote: () {},
            ),
          ),
        );
        expect(find.text(line), findsOneWidget);
      }
    });

    testWidgets('promotion lists only what the player answers for', (t) async {
      LogEntry sited(int week, String place, int size, bool blamed) => LogEntry(
        kind: LogKind.sited,
        week: week,
        tier: 1,
        data: {
          'clauseId': 'incinerator',
          'placeId': place,
          'kind': 'pollution',
          'size': size,
          'blamed': blamed,
        },
      );
      // Three bigger rival dumps voted against, and one of the player's own:
      // the three must not crowd it out.
      var s = _career();
      s = s.copyWith(
        phase: WeekPhase.election,
        week: shipped.tunables.weeksFor(1),
        resources: s.resources.copyWith(publicOpinion: 100),
        log: [
          sited(1, 'hillcrest', 3, false),
          sited(2, 'market_row', 3, false),
          sited(3, 'sutton', 3, false),
          sited(4, 'riverside', 1, true),
        ],
      );
      s = reduce(s, shipped, const PlayerAction.holdElection());
      expect(s.phase, WeekPhase.promotion);
      t.view.physicalSize = const Size(900, 3000);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(
        _app(PromotionView(state: s, content: shipped, onPromote: () {})),
      );
      expect(find.text('What follows you'), findsOneWidget);
      expect(find.textContaining(': the incinerator'), findsOneWidget);
      expect(find.text('Riverside flats: the incinerator'), findsOneWidget);
      // The ending still says who lives with it, whoever sent it there.
      expect(whoLivesWithIt(s), hasLength(3));
      expect(
        whoLivesWithIt(s).map((e) => e.data['blamed']),
        everyElement(false),
      );
    });

    testWidgets('promotion shows nothing without burdens', (t) async {
      var s = _career().copyWith(
        phase: WeekPhase.election,
        week: shipped.tunables.weeksFor(1),
        resources: _career().resources.copyWith(publicOpinion: 100),
      );
      s = reduce(s, shipped, const PlayerAction.holdElection());
      await t.pumpWidget(
        _app(PromotionView(state: s, content: shipped, onPromote: () {})),
      );
      expect(find.text('What follows you'), findsNothing);
    });

    testWidgets('the ending says who lives with it, three lines at most', (
      t,
    ) async {
      var s = _passed(_incinerator());
      LogEntry sited(String clause, String place, int size, String kind) =>
          LogEntry(
            kind: LogKind.sited,
            week: 2,
            tier: 1,
            data: {
              'clauseId': clause,
              'placeId': place,
              'kind': kind,
              'size': size,
              'blamed': true,
            },
          );
      s = s.copyWith(
        phase: WeekPhase.ended,
        ending: Ending.completed,
        log: [
          ...s.log,
          sited('landfill_extension', 'hillcrest', 3, 'pollution'),
          sited('gas_peaker_plant', 'market_row', 2, 'pollution'),
          sited('moor_wind_farm', 'sutton', 3, 'eyesore'),
        ],
      );
      expect(whoLivesWithIt(s), hasLength(3));
      t.view.physicalSize = const Size(900, 3000);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(_app(EndingView(state: s, content: shipped)));
      expect(find.text('Who lives with it'), findsOneWidget);
      expect(find.text('Riverside flats: the incinerator'), findsOneWidget);
      expect(find.text('Hillcrest estate: the landfill'), findsOneWidget);
      expect(find.textContaining(': the '), findsNWidgets(3));
    });

    testWidgets('the ending shows nothing when there are none', (t) async {
      final s = _career().copyWith(
        phase: WeekPhase.ended,
        ending: Ending.completed,
      );
      await t.pumpWidget(_app(EndingView(state: s, content: shipped)));
      expect(find.text('Who lives with it'), findsNothing);
    });
  });

  test('siteHarm is size x burden x the tunable, and applySite uses it', () {
    final t = shipped.tunables;
    expect(siteHarm(t, 3, 3), 4.5);
    expect(siteHarm(t, 2, 0), 0);
    final s = _incinerator();
    final out = applySite(s, shipped, s.currentBill!, playerYes: true);
    expect(
      s.world[Stat.airWater] - out.world[Stat.airWater],
      closeTo(siteHarm(t, 3, s.places['riverside']!.burden), 1e-9),
    );
  });
}
