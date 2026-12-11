import 'dart:io';
import 'dart:ui' show CheckedState, SemanticsAction, Tristate;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/model/world.dart';
import 'package:sustainaville/sim/rules/actions.dart' show donorCharacter;
import 'package:sustainaville/sim/rules/budget.dart';
import 'package:sustainaville/sim/rules/places.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/ui/career/bill_sheet.dart';
import 'package:sustainaville/ui/career/choice_row.dart';
import 'package:sustainaville/ui/career/draft_sheet.dart';
import 'package:sustainaville/ui/career/ending_view.dart';
import 'package:sustainaville/ui/career/funder_picker.dart';
import 'package:sustainaville/ui/career/greybox.dart';
import 'package:sustainaville/ui/career/hub_view.dart';
import 'package:sustainaville/ui/career/meeting_view.dart';
import 'package:sustainaville/ui/career/recap_view.dart';
import 'package:sustainaville/ui/career/vote_view.dart';

const _raises = {'wealthy': 4, 'fuel': 6, 'fuel_rebate': 4, 'everyone': 6};
const _costs = {
  'bus_lanes': 4,
  'plant_scrubbers': 5,
  'air_monitors': 1,
  'clean_air_zone': -1,
};

/// The shipped content with the numbers these screens show pinned, so that
/// balance can move them.
final ContentPack pack = () {
  final shipped = parseContent({
    for (final f in contentFileNames)
      '$f.json': File('assets/content/$f.json').readAsStringSync(),
  });
  return shipped.copyWith(
    tunables: shipped.tunables.copyWith(potPerWeek: 4, potMax: 12),
    funders: [
      for (final f in shipped.funders) f.copyWith(raises: _raises[f.id]!),
    ],
    clauses: [
      for (final x in shipped.clauses)
        x.copyWith(budgetCost: _costs[x.id] ?? x.budgetCost),
    ],
  );
}();

// Costs 4 and 5.
const _nine = ['bus_lanes', 'plant_scrubbers'];

/// The player's clean air bill on the floor: cost 9, pot 4, and the only
/// dirty donors are Kessler and Fenwick.
CareerState _floor({
  List<String> clauses = _nine,
  String sponsor = 'player',
  int? pot = 4,
  String? funder,
  List<String> riders = const [],
}) {
  final s = generateCareer(content: pack, seed: 1);
  final deals = ['kessler_homes', 'fenwick_aggregates'];
  return s.copyWith(
    phase: WeekPhase.actions,
    week: 2,
    actionsLeft: 3,
    pot: pot,
    characters: [
      for (final ch in s.characters)
        if (ch.role != 'donor')
          ch
        else if (deals.isNotEmpty)
          ch.copyWith(
            donorId: deals.first,
            name: {
              'kessler_homes': 'Kessler',
              'fenwick_aggregates': 'Fenwick',
            }[deals.removeAt(0)]!,
          ),
    ],
    currentBill: Bill(
      id: 'b',
      templateId: 'clean_air_act',
      title: 'Clean air',
      sponsor: sponsor,
      clauseIds: clauses,
      riderClauseIds: riders,
      publicSupport: 50,
      funderId: funder,
    ),
  );
}

const _kessler = 'deal:kessler_homes';

/// [pack] where stories of [severity] in all end a career, at any tier, and a
/// deal's is of severity 2.
ContentPack _disgraceAt(int severity) => pack.copyWith(
  tunables: pack.tunables.copyWith(
    disgraceSeverity: severity,
    disgraceSeverityPerTier: 0,
    dealSeverity: 2,
  ),
);

/// [s]'s bill voted through, or down, by everyone.
CareerState _voted(CareerState s, {bool pass = true, ContentPack? content}) =>
    reduce(
      s.copyWith(
        phase: WeekPhase.vote,
        currentBill: s.currentBill!.copyWith(
          leanShift: {
            for (final ch in s.characters) ch.id: pass ? 1000 : -1000,
          },
        ),
      ),
      content ?? pack,
      PlayerAction.castVote(pass),
    );

Widget _page(Widget body) => MaterialApp(
  home: Greybox(
    child: Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: body,
      ),
    ),
  ),
);

Widget _picker(
  CareerState s, [
  ValueChanged<PlayerAction>? onAction,
  ContentPack? content,
]) => _page(
  FunderPicker(
    state: s,
    content: content ?? pack,
    onAction: onAction ?? (_) {},
  ),
);

Widget _recap(CareerState s, {ContentPack? content}) => _page(
  RecapView(
    state: s,
    content: content ?? pack,
    actions: legalActions(s, pack),
    onAction: (_) {},
  ),
);

Widget _vote(CareerState s) => _page(
  VoteView(
    state: s,
    content: pack,
    actions: legalActions(s, pack),
    onAction: (_) {},
  ),
);

Widget _ending(CareerState s) => _page(EndingView(state: s, content: pack));

Finder _row(String id) => find.byKey(ValueKey('funder-$id'));
Finder _in(String id, String text) =>
    find.descendant(of: _row(id), matching: find.text(text));
Finder _inBit(String id, String text) =>
    find.descendant(of: _row(id), matching: find.textContaining(text));

void _expectChosen(String id) {
  for (final other in ['nobody', 'wealthy', 'fuel', 'everyone', _kessler]) {
    expect(
      find.descendant(
        of: _row(other),
        matching: find.byIcon(Icons.radio_button_checked),
      ),
      other == id ? findsOneWidget : findsNothing,
      reason: other,
    );
  }
}

void _tall(WidgetTester t, [double width = 900]) {
  t.view.physicalSize = Size(width, 4000);
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
}

void _phone(WidgetTester t) {
  t.view.physicalSize = const Size(375, 667);
  t.view.devicePixelRatio = 1;
  t.platformDispatcher.textScaleFactorTestValue = 1.5;
  addTearDown(t.view.reset);
  addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
}

/// The hub over [start], playing what is tapped. Returns the live state.
Future<CareerState Function()> _hub(WidgetTester t, CareerState start) async {
  var state = start;
  await t.pumpWidget(
    MaterialApp(
      key: UniqueKey(),
      home: StatefulBuilder(
        builder: (context, set) => Greybox(
          child: Scaffold(
            body: HubView(
              state: state,
              content: pack,
              actions: legalActions(state, pack),
              onAction: (a) => set(() => state = reduce(state, pack, a)),
            ),
          ),
        ),
      ),
    ),
  );
  return () => state;
}

Future<void> _tap(WidgetTester t, Finder f) async {
  await t.ensureVisible(f);
  await t.pumpAndSettle();
  await t.tap(f);
  await t.pumpAndSettle();
}

final _vote1 = find.widgetWithText(FilledButton, 'Go to the vote');
final _change = find.widgetWithText(TextButton, 'Change');
final _whoPays = find.widgetWithText(TextButton, 'Who pays?');

/// The open sheet a meeting's "Add a clause" chip shows, over [start].
Future<CareerState> _addSheet(WidgetTester t, CareerState start) async {
  final meet = legalActions(start, pack).whereType<Meet>().first;
  final s = reduce(start, pack, meet);
  await t.pumpWidget(
    ProviderScope(
      key: UniqueKey(),
      overrides: [
        contentPackProvider.overrideWith((ref) async => pack),
        saveRepositoryProvider.overrideWith(
          (ref) async => SaveRepository(MemorySaveStore()),
        ),
      ],
      child: MaterialApp(
        home: Greybox(
          child: Scaffold(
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
    ),
  );
  await t.pumpAndSettle();
  await _tap(t, find.text('Add a clause…'));
  return s;
}

/// The tile in that sheet that adds [id].
Finder _add(String id) =>
    find.widgetWithText(ListTile, 'Add: ${pack.clause(id).title}');

/// Anything the budget could put on a screen.
void _expectNoBudget() {
  for (final p in [
    RegExp(r'\bpot\b', caseSensitive: false),
    RegExp(r'who pays', caseSensitive: false),
    RegExp(r'who paid', caseSensitive: false),
    RegExp(r'^Costs [^\d]*\d+$'),
    RegExp(r'Costs \$'),
    RegExp(r'Brings in'),
    RegExp(r'Short by'),
    RegExp(r'Drop a clause'),
  ]) {
    expect(find.textContaining(p), findsNothing, reason: '$p');
  }
}

void main() {
  testWidgets('the picker says who pays and what it costs', (t) async {
    final s = _floor();
    await t.pumpWidget(_picker(s));
    expect(find.text('Who pays?'), findsOneWidget);
    expect(find.text('Costs 9'), findsOneWidget);
    expect(find.text('Pot 4'), findsOneWidget);
    // In the header and on Nobody's row.
    expect(find.text('Short by 5'), findsNWidgets(2));
    expect(find.textContaining('Nobody needs to pay'), findsNothing);
    for (final id in [
      'nobody',
      'wealthy',
      'fuel',
      'everyone',
      _kessler,
      'deal:fenwick_aggregates',
    ]) {
      expect(_row(id), findsOneWidget, reason: id);
    }
    // The rebate is a toggle in the fuel row, not a row of its own.
    expect(_row('fuel_rebate'), findsNothing);
    expect(
      find.descendant(
        of: _row('fuel'),
        matching: find.byKey(const ValueKey('rebate-fuel_rebate')),
      ),
      findsOneWidget,
    );
    _expectChosen('nobody');

    expect(_in('wealthy', 'Raises 4'), findsOneWidget);
    expect(_in('wealthy', 'Short by 1'), findsOneWidget);
    expect(_in('wealthy', 'Furious: Sutton and the Upper Wend'), findsOne);
    expect(_inBit('wealthy', 'Donors give less'), findsOneWidget);
    expect(_in('wealthy', 'Jobs −1'), findsOneWidget);

    expect(_in('fuel', 'Raises 6'), findsOneWidget);
    expect(_in('fuel', 'Leaves 1'), findsOneWidget);
    expect(
      _in('fuel', effectsText(pack.funder('fuel').effects)),
      findsOneWidget,
    );
    expect(
      _in('fuel', 'Angry: Riverside flats, Hillcrest estate'),
      findsOneWidget,
    );
    expect(_in('fuel', 'A little angry: Market Row'), findsOneWidget);
    expect(_inBit('fuel', 'Donors'), findsNothing);
    expect(_in('fuel', 'Pay a rebate'), findsOneWidget);
    expect(_in('fuel', 'Raises 4 instead of 6'), findsOneWidget);
    expect(
      _in('fuel', 'Calmer: Riverside flats, Hillcrest estate'),
      findsOneWidget,
    );

    expect(_in('everyone', 'Every place a little angry'), findsOneWidget);
    expect(_in('everyone', 'Public opinion −2'), findsOneWidget);

    for (final id in ['wealthy', 'fuel', 'everyone']) {
      expect(
        _in(id, 'Votes ${votesText(funderVotes(s, pack, id))}'),
        findsOneWidget,
        reason: id,
      );
    }
    expect(funderVotes(s, pack, 'fuel'), lessThan(0));

    expect(_in(_kessler, 'Kessler'), findsOneWidget);
    // Who that is: the player may not have met them.
    final donor = donorCharacter(s, 'kessler_homes');
    expect(
      _in(_kessler, pack.archetype(donor.archetypeId).title),
      findsOneWidget,
    );
    expect(_in(_kessler, 'Pays it all'), findsOneWidget);
    expect(_in(_kessler, 'Votes 0.0'), findsOneWidget);
    expect(_inBit(_kessler, "You'll owe them"), findsOneWidget);
    expect(_in(_kessler, 'The Courier may look into it'), findsOneWidget);
    // Only a deal interests the Courier.
    expect(_inBit('fuel', 'Courier'), findsNothing);
  });

  testWidgets('a deal says what else the Courier would find', (t) async {
    _phone(t);
    final handle = t.ensureSemantics();
    Evidence deal(String id) => Evidence(
      id: id,
      kind: LogKind.corporateDeal.name,
      severity: 2,
      week: 1,
    );
    // One out already and one paid to stay quiet don't count; nor does a
    // bribe.
    final others = [
      deal('out').copyWith(published: true),
      deal('quiet').copyWith(buried: true),
      const Evidence(id: 'x', kind: 'dirtyDonation', severity: 2, week: 1),
    ];
    for (final (hidden, line) in [
      (0, 'The Courier may look into it'),
      (
        1,
        'The Courier may look into it. If it finds one of your 2 hidden '
            'deals, it finds both',
      ),
      (
        2,
        'The Courier may look into it. If it finds one of your 3 hidden '
            'deals, it finds them all',
      ),
    ]) {
      await t.pumpWidget(
        _picker(
          _floor().copyWith(
            evidence: [...others, for (var i = 0; i < hidden; i++) deal('d$i')],
          ),
          null,
          _disgraceAt(99),
        ),
      );
      expect(t.takeException(), isNull);
      expect(_in(_kessler, line), findsOneWidget, reason: '$hidden');
      expect(_inBit('fuel', 'Courier'), findsNothing);
      expect(
        t.getSemantics(find.bySemanticsLabel(RegExp('^Kessler'))).label,
        contains(line),
      );
    }
    handle.dispose();
  });

  testWidgets('a deal says when being found out ends it', (t) async {
    _phone(t);
    final handle = t.ensureSemantics();
    Evidence deal(int i, int severity) => Evidence(
      id: 'd$i',
      kind: LogKind.corporateDeal.name,
      severity: severity,
      week: 1,
    );
    const alone = 'The Courier may look into it';
    const both =
        '$alone. If it finds one of your 2 hidden deals, it finds both';
    const all =
        '$alone. If it finds one of your 3 hidden deals, it finds them all';
    const over = ', and your career is over';
    // This one is of severity 2; those from old saves are of 1.
    for (final (limit, out, hidden, line) in [
      (3, 0, <int>[], alone),
      (2, 0, <int>[], '$alone. If it finds out, your career is over'),
      (3, 1, <int>[], '$alone. If it finds out, your career is over'),
      (4, 0, [1], both),
      (3, 0, [1], '$both$over'),
      (5, 0, [2], both),
      (5, 1, [2], '$both$over'),
      (5, 0, [1, 1], all),
      (5, 0, [1, 2], '$all$over'),
    ]) {
      final why = '$limit, $out out, $hidden hidden';
      await t.pumpWidget(
        _picker(
          _floor().copyWith(
            evidence: [for (final (i, x) in hidden.indexed) deal(i, x)],
            scandals: [
              if (out > 0) Scandal(evidenceId: 'x', severity: out, week: 1),
            ],
          ),
          null,
          _disgraceAt(limit),
        ),
      );
      expect(t.takeException(), isNull, reason: why);
      expect(_in(_kessler, line), findsOneWidget, reason: why);
      final box = t.getRect(_in(_kessler, line));
      expect(box.left, greaterThanOrEqualTo(0), reason: why);
      expect(box.right, lessThanOrEqualTo(375), reason: why);
      expect(
        t.getSemantics(find.bySemanticsLabel(RegExp('^Kessler'))).label,
        contains(line),
      );
      expect(
        find.textContaining('career is over'),
        line.contains('over')
            // Fenwick's row says the same.
            ? findsNWidgets(2)
            : findsNothing,
      );
    }
    handle.dispose();
  });

  testWidgets('moods are words, and places are this term\'s', (t) async {
    final s = _floor().copyWith(tier: 2, places: startPlaces(pack, 2));
    await t.pumpWidget(_picker(s));
    expect(_in('fuel', 'Angry: Hollow Moor and Ashby Bridge'), findsOneWidget);
    expect(_in('wealthy', 'Furious: The moor villages'), findsOneWidget);
    expect(find.textContaining('Riverside'), findsNothing);
    expect(
      find.textContaining(RegExp('mood', caseSensitive: false)),
      findsNothing,
    );
  });

  testWidgets('a bill the pot covers needs nobody, and may still choose', (
    t,
  ) async {
    final got = <PlayerAction>[];
    await t.pumpWidget(_picker(_floor(pot: 9), got.add));
    expect(
      find.text('The pot covers it. Nobody needs to pay.'),
      findsOneWidget,
    );
    expect(find.text('Short by 5'), findsNothing);
    expect(_in(_kessler, 'Pays it all'), findsNothing);
    expect(_in(_kessler, 'Nothing to pay'), findsOneWidget);
    await _tap(t, _row('wealthy'));
    expect(got, [const PlayerAction.chooseFunder('wealthy')]);
  });

  testWidgets('a bill that raises money brings it in', (t) async {
    await t.pumpWidget(_picker(_floor(clauses: ['clean_air_zone'])));
    expect(find.text('Brings in 1'), findsOneWidget);
    expect(find.textContaining('Costs'), findsNothing);
    expect(find.text('Nobody needs to pay.'), findsOneWidget);
    expect(_in('nobody', 'Leaves 5'), findsOneWidget);
  });

  testWidgets('a funder row dispatches, and Nobody takes it back', (t) async {
    final got = <PlayerAction>[];
    await t.pumpWidget(_picker(_floor(funder: 'everyone'), got.add));
    _expectChosen('everyone');
    expect(find.text('Tax everyone: raises 6'), findsOneWidget);
    await _tap(t, _row('everyone'));
    expect(got, isEmpty, reason: 'already chosen');
    await _tap(t, _row(_kessler));
    await _tap(t, _row('nobody'));
    expect(got, const [
      PlayerAction.chooseFunder(_kessler),
      PlayerAction.chooseFunder(null),
    ]);
  });

  testWidgets('the rebate toggle chooses and unchooses the variant', (t) async {
    const toggle = ValueKey('rebate-fuel_rebate');
    final got = <PlayerAction>[];
    for (final from in [null, 'wealthy', 'fuel']) {
      got.clear();
      await t.pumpWidget(_picker(_floor(funder: from), got.add));
      await _tap(t, find.byKey(toggle));
      expect(got, [
        const PlayerAction.chooseFunder('fuel_rebate'),
      ], reason: '$from');
    }
    got.clear();
    await t.pumpWidget(_picker(_floor(funder: 'fuel_rebate'), got.add));
    // The row shows what the rebate leaves.
    _expectChosen('fuel');
    expect(_in('fuel', 'Tax fuel, with a rebate'), findsOneWidget);
    expect(_in('fuel', 'Raises 4'), findsOneWidget);
    expect(_in('fuel', 'Short by 1'), findsOneWidget);
    expect(_in('fuel', 'Raises 6'), findsNothing);
    expect(
      find.descendant(
        of: find.byKey(toggle),
        matching: find.byIcon(Icons.check_box),
      ),
      findsOneWidget,
    );
    await _tap(t, find.byKey(toggle));
    expect(got, [const PlayerAction.chooseFunder('fuel')]);
  });

  testWidgets('a deal no longer on offer shows as Nobody', (t) async {
    final s = _floor(funder: 'deal:rivermill_chemicals');
    await t.pumpWidget(_picker(s));
    _expectChosen('nobody');
    expect(_row('deal:rivermill_chemicals'), findsNothing);
    expect(find.text('Short by 5'), findsNWidgets(2));
  });

  testWidgets('choosing updates in place', (t) async {
    _tall(t);
    final live = await _hub(t, _floor());
    await _tap(t, _whoPays);
    expect(find.text('Tax everyone: raises 6'), findsNothing);
    await _tap(t, _row('everyone'));
    expect(live().currentBill!.funderId, 'everyone');
    _expectChosen('everyone');
    final sheet = find.byType(BillSheet);
    expect(
      find.descendant(of: sheet, matching: find.text('Tax everyone: raises 6')),
      findsOneWidget,
    );
    // Only Nobody's row is short by that now.
    expect(
      find.descendant(of: sheet, matching: find.text('Short by 5')),
      findsOneWidget,
    );
  });

  testWidgets('dropping a clause', (t) async {
    _tall(t);
    final live = await _hub(t, _floor());
    await _tap(t, _whoPays);
    // Opening the list is a step of its own: a drop cannot be taken back.
    expect(find.byKey(const ValueKey('drop-bus_lanes')), findsNothing);
    await _tap(t, find.text('Drop a clause'));
    for (final (id, cost) in [('bus_lanes', 4), ('plant_scrubbers', 5)]) {
      final row = find.byKey(ValueKey('drop-$id'));
      expect(
        find.descendant(of: row, matching: find.text(pack.clause(id).title)),
        findsOneWidget,
      );
      expect(
        find.descendant(of: row, matching: find.text('Costs $cost')),
        findsOneWidget,
      );
    }
    await _tap(t, find.byKey(const ValueKey('drop-plant_scrubbers')));
    expect(live().currentBill!.clauseIds, ['bus_lanes']);
    // The last one stays: nothing is offered.
    expect(find.byKey(const ValueKey('drop-bus_lanes')), findsNothing);
    expect(find.text('Drop a clause'), findsNothing);
    expect(
      find.text('The pot covers it. Nobody needs to pay.'),
      findsOneWidget,
    );
  });

  testWidgets('the drop list folds after each drop', (t) async {
    _tall(t);
    final live = await _hub(t, _floor(clauses: [..._nine, 'air_monitors']));
    await _tap(t, _whoPays);
    await _tap(t, find.text('Drop a clause'));
    final row = find.byKey(const ValueKey('drop-bus_lanes'));
    final at = t.getCenter(row);
    await t.tapAt(at);
    // A second tap before the list has gone does nothing either.
    await t.tapAt(at);
    await t.pumpAndSettle();
    expect(live().currentBill!.clauseIds, ['plant_scrubbers', 'air_monitors']);
    expect(find.byKey(const ValueKey('drop-plant_scrubbers')), findsNothing);
    await t.tapAt(at);
    await t.pumpAndSettle();
    expect(live().currentBill!.clauseIds, ['plant_scrubbers', 'air_monitors']);
    await _tap(t, find.text('Drop a clause'));
    await _tap(t, find.byKey(const ValueKey('drop-air_monitors')));
    expect(live().currentBill!.clauseIds, ['plant_scrubbers']);
  });

  group('a clause a councillor wants dropped', () {
    // The first [n] councillors want a transit clause gone: the bus lanes.
    CareerState asked({
      int n = 1,
      bool known = true,
      bool met = false,
      int? pot = 4,
    }) {
      final s = _floor(pot: pot);
      expect(pack.clause('bus_lanes').tags['transit'], greaterThan(0));
      expect(pack.clause('plant_scrubbers').tags['transit'] ?? 0, 0);
      final ids = [
        for (final ch in s.characters)
          if (ch.role == 'councillor') ch.id,
      ].take(n).toList();
      return s.copyWith(
        characters: [
          for (final ch in s.characters)
            if (ids.contains(ch.id))
              ch.copyWith(
                name: ['Ana Reyes', 'Bo Lind'][ids.indexOf(ch.id)],
                price: const PriceDef(kind: 'cutClauseTag', tag: 'transit'),
              )
            else
              ch.copyWith(price: const PriceDef(kind: 'money', amount: 5)),
        ],
        knowledge: {for (final id in ids) id: Knowledge(priceKnown: known)},
        currentBill: s.currentBill!.copyWith(
          priceMetFor: met ? ids.toSet() : const {},
        ),
      );
    }

    const one =
        'Ana Reyes wants this dropped. It only counts if you drop it in a '
        'meeting with them.';
    Finder drop(String id) => find.byKey(ValueKey('drop-$id'));

    testWidgets('says dropping it here gives no credit', (t) async {
      _phone(t);
      final handle = t.ensureSemantics();
      await t.pumpWidget(_picker(asked()));
      await _tap(t, find.text('Drop a clause'));
      expect(t.takeException(), isNull);
      expect(
        find.descendant(of: drop('bus_lanes'), matching: find.text(one)),
        findsOneWidget,
      );
      expect(find.text(one), findsOneWidget);
      expect(t.getSemantics(drop('bus_lanes')).label, contains(one));
      handle.dispose();

      await t.pumpWidget(_picker(asked(n: 2)));
      expect(
        find.text(
          'Ana Reyes and Bo Lind want this dropped. It only counts if you '
          'drop it in a meeting with them.',
        ),
        findsOneWidget,
      );
      expect(t.takeException(), isNull);
    });

    testWidgets('is not given away, nor said once met', (t) async {
      for (final s in [asked(known: false), asked(met: true), _floor()]) {
        await t.pumpWidget(_picker(s));
        await t.pumpAndSettle();
        if (drop('bus_lanes').evaluate().isEmpty) {
          await _tap(t, find.text('Drop a clause'));
        }
        expect(drop('bus_lanes'), findsOneWidget);
        expect(find.textContaining('only counts'), findsNothing);
      }
    });
  });

  group('a payer that brings the populist penalty', () {
    const costly = 'Voters punish a cost of living above 60';
    const jobless = 'Voters punish jobs below 50';
    CareerState world({
      double jobs = 80,
      double cost = 40,
      int? pot = 4,
      String? funder,
    }) {
      final s = _floor(clauses: ['air_monitors'], pot: pot, funder: funder);
      final e = pack.clause('air_monitors').effects;
      // As the bill alone leaves them.
      return s.copyWith(
        world: s.world.copyWith(
          jobs: jobs - (e[Stat.jobs] ?? 0),
          costOfLiving: cost - (e[Stat.costOfLiving] ?? 0),
        ),
      );
    }

    testWidgets('says so on its row', (t) async {
      _phone(t);
      final handle = t.ensureSemantics();
      await t.pumpWidget(_picker(world(cost: 59.5)));
      expect(t.takeException(), isNull);
      expect(_in('fuel', costly), findsOneWidget);
      expect(_in('everyone', costly), findsOneWidget);
      expect(find.text(costly), findsNWidgets(2));
      expect(
        t.getSemantics(find.bySemanticsLabel(RegExp('^Tax fuel'))).label,
        contains(costly),
      );
      // The rebate takes it away.
      await t.pumpWidget(_picker(world(cost: 59.5, funder: 'fuel_rebate')));
      expect(_in('fuel', costly), findsNothing);

      await t.pumpWidget(_picker(world(jobs: 50)));
      expect(_in('wealthy', jobless), findsOneWidget);
      expect(find.text(jobless), findsOneWidget);
      handle.dispose();
    });

    testWidgets('and not otherwise', (t) async {
      for (final s in [
        world(),
        world(cost: 70),
        world(jobs: 40),
        world(cost: 60, pot: null),
      ]) {
        await t.pumpWidget(_picker(s));
        expect(find.textContaining('Voters punish'), findsNothing);
      }
    });
  });

  group('the hub says why you cannot vote', () {
    testWidgets('a short bill', (t) async {
      _phone(t);
      final handle = t.ensureSemantics();
      final live = await _hub(t, _floor());
      expect(find.text('Short by 5'), findsOneWidget);
      expect(t.takeException(), isNull);
      await t.ensureVisible(_vote1);
      await t.pumpAndSettle();
      expect(t.widget<FilledButton>(_vote1).onPressed, isNull);
      const why = "You can't vote yet: the bill is short by 5.";
      expect(find.text(why), findsOneWidget);
      final node = t.getSemantics(find.byKey(const ValueKey('vote-off')));
      expect(node.label, contains('Go to the vote'));
      expect(node.label, contains(why));
      expect(node.flagsCollection.isButton, isTrue);
      expect(node.flagsCollection.isEnabled, Tristate.isFalse);

      final size = t.getSize(_whoPays);
      expect(size.height, greaterThanOrEqualTo(44));
      await _tap(t, _whoPays);
      expect(t.takeException(), isNull);
      // The picker is on screen, not below the fold.
      expect(
        t
            .getTopLeft(
              find.descendant(
                of: find.byType(FunderPicker),
                matching: find.text('Who pays?'),
              ),
            )
            .dy,
        inInclusiveRange(0, 560),
      );
      await _tap(t, _row('everyone'));
      expect(shortBy(live(), pack, live().currentBill!), 0);
      await t.tapAt(const Offset(10, 10));
      await t.pumpAndSettle();
      expect(find.textContaining('Short by'), findsNothing);
      expect(_whoPays, findsNothing);
      await t.ensureVisible(_vote1);
      expect(t.widget<FilledButton>(_vote1).onPressed, isNotNull);
      handle.dispose();
    });

    testWidgets('not short, or not the player\'s bill', (t) async {
      _tall(t);
      for (final s in [
        _floor(pot: 9),
        _floor(funder: _kessler),
        _floor(sponsor: 'rival'),
        _floor(sponsor: 'crisis'),
        _floor(pot: null),
      ]) {
        await _hub(t, s);
        expect(find.textContaining('Short by'), findsNothing);
        expect(find.textContaining("can't vote yet"), findsNothing);
        expect(_whoPays, findsNothing);
        expect(t.widget<FilledButton>(_vote1).onPressed, isNotNull);
      }
    });
  });

  testWidgets('the pot is on the week screen', (t) async {
    _tall(t);
    await _hub(t, _floor());
    expect(find.text('Public pot: 4 of 12'), findsOneWidget);
    expect(find.text('Costs 9 · Pot 4'), findsOneWidget);
    await _hub(t, _floor(funder: _kessler));
    expect(
      find.text('Costs 9 · Pot 4 · Kessler: pays 5 · Leaves 0'),
      findsOneWidget,
    );
    // Not the player's bill: it does not draw on the pot.
    await _hub(t, _floor(sponsor: 'rival'));
    expect(find.text('Public pot: 4 of 12'), findsOneWidget);
    expect(find.textContaining('Costs 9'), findsNothing);
  });

  testWidgets('the draft sheet shows the running cost', (t) async {
    _tall(t);
    final s = _floor(funder: 'wealthy').copyWith(tier: 2);
    await t.pumpWidget(_page(DraftSheet(state: s, content: pack)));
    Finder tile(String id, String text) => find.descendant(
      of: find.byKey(ValueKey('draft-$id')),
      matching: find.textContaining(text),
    );
    expect(tile('bus_lanes', 'Costs 4'), findsOneWidget);
    expect(tile('clean_air_zone', 'Brings in 1'), findsOneWidget);
    expect(find.text('Costs 9'), findsOneWidget);
    expect(find.text('Short by 1'), findsOneWidget);
    await _tap(t, find.byKey(const ValueKey('draft-clean_air_zone')));
    expect(find.text('Costs 8'), findsOneWidget);
    expect(find.text('Leaves 0'), findsOneWidget);
  });

  group('clause cards', () {
    testWidgets('say what a clause costs in public money', (t) async {
      _tall(t);
      final rider = pack.clauses.firstWhere(
        (x) => x.isRider && x.budgetCost == 2,
      );
      final s = _floor(
        clauses: ['bus_lanes', 'clean_air_zone'],
        riders: [rider.id],
      );
      for (final page in [
        _page(BillSheet(state: s, content: pack)),
        _vote(s.copyWith(phase: WeekPhase.vote)),
      ]) {
        await t.pumpWidget(page);
        Finder card(Finder f) =>
            find.descendant(of: find.byType(ClauseCard), matching: f);
        expect(card(find.text('Costs 4')), findsOneWidget);
        expect(card(find.text('Brings in 1')), findsOneWidget);
        // A rider is still campaign money.
        expect(card(find.text(r'Costs $2k')), findsOneWidget);
      }
    });

    testWidgets('say nothing for a bill the pot does not pay for', (t) async {
      _tall(t);
      for (final s in [_floor(pot: null), _floor(sponsor: 'rival')]) {
        await t.pumpWidget(_page(BillSheet(state: s, content: pack)));
        expect(find.textContaining('Costs'), findsNothing);
      }
    });
  });

  group('the vote and recap', () {
    testWidgets('the vote shows the choice, read-only', (t) async {
      _tall(t);
      await t.pumpWidget(
        _vote(
          _floor(funder: 'fuel_rebate', pot: 6).copyWith(phase: WeekPhase.vote),
        ),
      );
      expect(find.text('Who pays'), findsOneWidget);
      expect(_in('fuel', 'Tax fuel, with a rebate'), findsOneWidget);
      expect(_in('fuel', 'Leaves 1'), findsOneWidget);
      expect(_row('nobody'), findsNothing);
      expect(find.text('Pay a rebate'), findsNothing);
      expect(
        find.descendant(
          of: find.byType(FunderPicker),
          matching: find.byType(InkWell),
        ),
        findsNothing,
      );
      expect(find.text('Drop a clause'), findsNothing);

      await t.pumpWidget(_vote(_floor(pot: 9).copyWith(phase: WeekPhase.vote)));
      expect(_row('nobody'), findsOneWidget);
    });

    testWidgets('the recap says a tax paid, and what it did', (t) async {
      _tall(t);
      final s = _voted(_floor(funder: 'fuel'));
      await t.pumpWidget(_recap(s));
      expect(find.text('Who paid'), findsOneWidget);
      // Said once: not again under "This week".
      expect(
        find.textContaining('To pay for Clean air, you chose to tax fuel'),
        findsOneWidget,
      );
      expect(find.text('Cost 9 · Raised 6 · Pot now 1'), findsOneWidget);
      // The total counts the tax, as the hub's did; its part is marked so.
      expect(
        find.text(
          'Applied to the town: '
          '${effectsText(billImpact(s, pack, s.currentBill!))}',
        ),
        findsOneWidget,
      );
      expect(
        effectsText(billImpact(s, pack, s.currentBill!)),
        isNot(effectsText(sumEffects(pack, _nine))),
      );
      expect(
        find.text(
          'Included above: ${effectsText(pack.funder('fuel').effects)}',
        ),
        findsOneWidget,
      );
      expect(
        find.text('Angry: Riverside flats, Hillcrest estate'),
        findsOneWidget,
      );

      final all = _voted(_floor(funder: 'everyone'));
      await t.pumpWidget(_recap(all));
      expect(find.textContaining('public opinion −2'), findsOneWidget);
      expect(find.textContaining('Public opinion −2'), findsNothing);
    });

    testWidgets('the recap says a company paid', (t) async {
      _tall(t);
      final s = _voted(_floor(funder: _kessler));
      await t.pumpWidget(_recap(s));
      expect(find.text('You let Kessler pay for Clean air.'), findsOneWidget);
      expect(find.text('You owe them a favour.'), findsOneWidget);
      expect(find.text('Cost 9 · Raised 5 · Pot now 0'), findsOneWidget);
    });

    testWidgets('the recap says what else the Courier would find', (t) async {
      _tall(t);
      // Nothing may run the very week it is made.
      for (final (hidden, limit) in [(0, 99), (1, 99), (1, 4), (0, 2)]) {
        final at = _disgraceAt(limit);
        final quiet = at.copyWith(
          tunables: at.tunables.copyWith(
            journalistMax: 0,
            dealPublishChance: 0,
          ),
        );
        final s = _voted(
          _floor(funder: _kessler).copyWith(
            backgroundId: 'activist',
            evidence: [
              for (var i = 0; i < hidden; i++)
                Evidence(
                  id: 'd$i',
                  kind: LogKind.corporateDeal.name,
                  severity: 2,
                  week: 1,
                ),
            ],
          ),
          content: quiet,
        );
        expect(s.scandals, isEmpty);
        await t.pumpWidget(_recap(s, content: quiet));
        final over = limit < 99;
        expect(
          find.text(
            hidden == 0
                ? 'The Courier may look into it.'
                      '${over ? ' If it finds out, your career is over.' : ''}'
                : 'The Courier may look into it. If it finds one of your 2 '
                      'hidden deals, it finds both'
                      '${over ? ', and your career is over' : ''}.',
          ),
          findsOneWidget,
        );
      }
    });

    testWidgets('the recap says the pot paid', (t) async {
      _tall(t);
      await t.pumpWidget(_recap(_voted(_floor(pot: 11))));
      expect(find.text('The pot paid for it.'), findsOneWidget);
      expect(find.text('Cost 9 · Pot now 2'), findsOneWidget);
      await t.pumpWidget(_recap(_voted(_floor(clauses: ['clean_air_zone']))));
      expect(find.text('The pot paid for it.'), findsNothing);
      expect(find.text('Brought in 1 · Pot now 5'), findsOneWidget);
    });

    testWidgets('nothing after a failed bill, or another\'s', (t) async {
      _tall(t);
      for (final s in [
        _voted(_floor(funder: 'fuel'), pass: false),
        _voted(_floor(funder: _kessler), pass: false),
        _voted(_floor(sponsor: 'rival')),
      ]) {
        await t.pumpWidget(_recap(s));
        expect(find.textContaining(RegExp('paid|pay for|Pot')), findsNothing);
      }
    });
  });

  group('who paid for it', () {
    CareerState ended(CareerState s) =>
        s.copyWith(phase: WeekPhase.ended, ending: Ending.votedOut);

    testWidgets('is on the ending', (t) async {
      _tall(t);
      await t.pumpWidget(
        _ending(ended(_voted(_floor(funder: 'wealthy', pot: 5)))),
      );
      expect(find.text('Who paid for it'), findsOneWidget);
      expect(
        find.text('To pay for Clean air, you chose to tax the wealthy.'),
        findsOneWidget,
      );
      // A tax is no secret deal.
      expect(find.text('You played it straight.'), findsOneWidget);
      // Nobody was made to pay.
      await t.pumpWidget(_ending(ended(_voted(_floor(pot: 9)))));
      expect(find.text('Who paid for it'), findsNothing);
    });

    testWidgets('a deal is not playing it straight', (t) async {
      _tall(t);
      await t.pumpWidget(_ending(ended(_voted(_floor(funder: _kessler)))));
      expect(find.text('You played it straight.'), findsNothing);
      expect(find.text('You let Kessler pay for Clean air.'), findsOneWidget);
      expect(
        find.text('${weekLabel(1, 2)}: You let Kessler pay for Clean air.'),
        findsOneWidget,
      );
    });
  });

  group('impact if passed counts the tax', () {
    final clauses = sumEffects(pack, _nine);
    Map<Stat, double> with_(String? id) => {
      for (final x in Stat.values)
        x:
            (clauses[x] ?? 0) +
            (id == null ? 0 : pack.funder(id).effects[x] ?? 0),
    };

    testWidgets('on the hub, the bill sheet and the draft sheet', (t) async {
      _tall(t);
      expect(effectsText(with_('fuel')), isNot(effectsText(with_(null))));
      for (final MapEntry(key: funder, value: tax) in {
        null: null,
        'fuel': 'fuel',
        'fuel_rebate': 'fuel_rebate',
        'wealthy': 'wealthy',
        // A company's money changes nothing in the world.
        _kessler: null,
      }.entries) {
        final s = _floor(funder: funder);
        final text = effectsText(with_(tax));
        await _hub(t, s);
        expect(find.text('Impact if passed: $text'), findsOneWidget);
        for (final page in [
          BillSheet(state: s, content: pack),
          DraftSheet(state: s.copyWith(tier: 2), content: pack),
        ]) {
          await t.pumpWidget(_page(page));
          expect(
            find.descendant(
              of: find.widgetWithText(Section, 'Projected impact if passed'),
              matching: find.text(text),
            ),
            findsOneWidget,
            reason: '$funder ${page.runtimeType}',
          );
        }
      }
    });

    testWidgets('and what the bill then does is what it said', (t) async {
      final s = _floor(funder: 'fuel');
      final after = _voted(s).world;
      for (final x in Stat.values) {
        expect(after[x], closeTo(s.world[x] + with_('fuel')[x]!, 0.001));
      }
    });

    testWidgets('but not without a pot', (t) async {
      _tall(t);
      for (final s in [
        _floor(pot: null, funder: 'fuel'),
        _floor(sponsor: 'rival', funder: 'fuel'),
      ]) {
        await _hub(t, s);
        expect(
          find.text('Impact if passed: ${effectsText(clauses)}'),
          findsOneWidget,
        );
      }
    });
  });

  group('adding a clause in a meeting', () {
    const one = ['air_monitors'];

    testWidgets('shows what it costs and whether the bill still fits', (
      t,
    ) async {
      _phone(t);
      final handle = t.ensureSemantics();
      final start = _floor(clauses: one);
      final s = reduce(
        start,
        pack,
        legalActions(start, pack).whereType<Meet>().first,
      );
      await t.pumpWidget(
        _page(
          ClauseMoveSheet(
            title: 'Add which clause?',
            options: [
              for (final a in legalActions(s, pack).whereType<MakeMove>())
                if (a.move is MoveAddClause) a,
            ],
            state: s,
            content: pack,
          ),
        ),
      );
      expect(t.takeException(), isNull);
      expect(find.text('Costs 1'), findsOneWidget);
      expect(find.text('Pot 4'), findsOneWidget);
      for (final (id, bits) in [
        ('plant_scrubbers', ['Costs 5', 'Short by 2']),
        ('clean_air_zone', ['Brings in 1', 'Leaves 4']),
      ]) {
        await t.ensureVisible(_add(id));
        expect(t.getSize(_add(id)).height, greaterThanOrEqualTo(44));
        final label = t.getSemantics(_add(id)).label;
        for (final bit in [effectsText(pack.clause(id).effects), ...bits]) {
          expect(label, contains(bit));
        }
      }
      handle.dispose();
    });

    testWidgets('counts a payer', (t) async {
      _tall(t);
      await _addSheet(t, _floor(clauses: one, funder: 'fuel'));
      expect(
        find.descendant(
          of: _add('plant_scrubbers'),
          matching: find.textContaining('Costs 5 · Leaves 4'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('says nothing for a bill the pot does not pay for', (t) async {
      _tall(t);
      for (final s in [
        _floor(clauses: one, pot: null),
        _floor(clauses: one, sponsor: 'rival'),
      ]) {
        await _addSheet(t, s);
        expect(
          find.descendant(
            of: _add('plant_scrubbers'),
            matching: find.text(
              effectsText(pack.clause('plant_scrubbers').effects),
            ),
          ),
          findsOneWidget,
        );
        _expectNoBudget();
      }
    });
  });

  group('a payer on the hub', () {
    testWidgets('can be changed, and the hub says when it is not needed', (
      t,
    ) async {
      _phone(t);
      final handle = t.ensureSemantics();
      final live = await _hub(t, _floor(pot: 9, funder: _kessler));
      expect(
        find.text(
          "The bill doesn't need Kessler. If it passes, the deal still counts: "
          "you'll owe them a favour.",
        ),
        findsOneWidget,
      );
      expect(t.getSize(_change).height, greaterThanOrEqualTo(44));
      expect(t.getSemantics(_change).label, 'Change who pays');
      expect(t.takeException(), isNull);
      await _tap(t, _change);
      expect(t.takeException(), isNull);
      expect(
        t
            .getTopLeft(
              find.descendant(
                of: find.byType(FunderPicker),
                matching: find.text('Who pays?'),
              ),
            )
            .dy,
        inInclusiveRange(0, 560),
      );
      await _tap(t, _row('nobody'));
      expect(live().currentBill!.funderId, isNull);
      await t.tapAt(const Offset(10, 10));
      await t.pumpAndSettle();
      expect(_change, findsNothing);
      expect(find.textContaining("doesn't need"), findsNothing);
      handle.dispose();
    });

    testWidgets('a tax that is not needed', (t) async {
      _tall(t);
      await _hub(t, _floor(pot: 9, funder: 'fuel'));
      expect(find.text("The bill doesn't need this tax."), findsOneWidget);
      expect(_change, findsOneWidget);
    });

    testWidgets('a payer that is needed can still be changed', (t) async {
      _tall(t);
      // It covers the bill, then it does not.
      for (final funder in [_kessler, 'fuel', 'wealthy']) {
        await _hub(t, _floor(funder: funder));
        expect(_change, findsOneWidget, reason: funder);
        expect(find.textContaining("doesn't need"), findsNothing);
      }
    });

    testWidgets('nothing without a payer, or without a pot', (t) async {
      _tall(t);
      for (final s in [
        _floor(),
        _floor(pot: 9),
        _floor(pot: null, funder: 'fuel'),
        _floor(sponsor: 'rival', funder: 'fuel'),
        // A deal no longer on offer pays for nothing.
        _floor(pot: 9, funder: 'deal:nobody'),
      ]) {
        await _hub(t, s);
        expect(_change, findsNothing);
        expect(find.textContaining("doesn't need"), findsNothing);
      }
    });
  });

  testWidgets('nothing without a pot', (t) async {
    _tall(t);
    final s = _floor(pot: null, funder: 'fuel');
    final passed = _voted(s);
    final pages = {
      'picker': _picker(s),
      'sheet': _page(BillSheet(state: s, content: pack, onAction: (_) {})),
      'vote': _vote(s.copyWith(phase: WeekPhase.vote)),
      'recap': _recap(passed),
      'ending': _ending(
        passed.copyWith(phase: WeekPhase.ended, ending: Ending.votedOut),
      ),
      'draft': _page(DraftSheet(state: s.copyWith(tier: 2), content: pack)),
    };
    for (final MapEntry(:key, :value) in pages.entries) {
      await t.pumpWidget(value);
      _expectNoBudget();
      expect(t.takeException(), isNull, reason: key);
    }
    await _hub(t, s);
    _expectNoBudget();
    expect(t.widget<FilledButton>(_vote1).onPressed, isNotNull);
  });

  testWidgets('fits a small phone', (t) async {
    _phone(t);
    final handle = t.ensureSemantics();
    for (final funder in [null, 'fuel', 'fuel_rebate', _kessler]) {
      await t.pumpWidget(
        _page(
          BillSheet(
            state: _floor(funder: funder),
            content: pack,
            onAction: (_) {},
          ),
        ),
      );
      expect(t.takeException(), isNull, reason: '$funder');
    }
    await t.pumpWidget(_picker(_floor(funder: 'fuel_rebate')));
    await _tap(t, find.text('Drop a clause'));
    expect(t.takeException(), isNull);
    final rows = {
      'funder-nobody': ['Nobody', 'Short by 5'],
      'funder-wealthy': ['Tax the wealthy', 'Raises 4', 'Votes', 'Furious'],
      'funder-everyone': ['Tax everyone', 'Leaves 1', 'Every place'],
      'funder-$_kessler': ['Kessler', 'owe them', 'Courier'],
      'rebate-fuel_rebate': ['Pay a rebate', 'Raises 4 instead of 6'],
      'drop-bus_lanes': ['Drop', pack.clause('bus_lanes').title, 'Costs 4'],
    };
    for (final MapEntry(:key, :value) in rows.entries) {
      final f = find.byKey(ValueKey(key));
      expect(t.getSize(f).height, greaterThanOrEqualTo(44), reason: key);
      final node = t.getSemantics(f);
      for (final bit in value) {
        expect(node.label, contains(bit), reason: key);
      }
      expect(node.flagsCollection.isButton, isTrue, reason: key);
      expect(
        node.getSemanticsData().hasAction(SemanticsAction.tap),
        isTrue,
        reason: key,
      );
    }
    // The chosen row: the label says so, and the icon differs.
    final chosen = t.getSemantics(
      find.bySemanticsLabel(RegExp('^Tax fuel, with a rebate')),
    );
    expect(chosen.label, contains('chosen'));
    expect(chosen.flagsCollection.isSelected, Tristate.isTrue);
    expect(
      t
          .getSemantics(find.byKey(const ValueKey('rebate-fuel_rebate')))
          .flagsCollection
          .isChecked,
      CheckedState.isTrue,
    );
    _expectChosen('fuel');

    // The other screens that show it.
    for (final page in [
      _vote(_floor(funder: 'fuel').copyWith(phase: WeekPhase.vote)),
      _recap(_voted(_floor(funder: 'fuel_rebate', pot: 5))),
      _recap(_voted(_floor(funder: _kessler))),
      _ending(
        _voted(_floor(funder: _kessler))
            .copyWith(phase: WeekPhase.ended, ending: Ending.votedOut),
      ),
      _page(DraftSheet(state: _floor().copyWith(tier: 2), content: pack)),
    ]) {
      await t.pumpWidget(page);
      expect(t.takeException(), isNull);
    }
    handle.dispose();
  });
}
