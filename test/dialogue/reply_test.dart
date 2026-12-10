import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/dialogue/reply_facts.dart';
import 'package:sustainaville/dialogue/reply_prompt.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/rules/meeting.dart';
import 'package:sustainaville/sim/rules/places.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';
import 'package:sustainaville/sim/rules/seats.dart';

import '../sim/fixture.dart';

/// Replies with [script] in order; throws once the script runs out.
class _ScriptedLlm implements LlmClient {
  _ScriptedLlm([this.script = const []]);
  final List<String> script;
  final requests = <LlmRequest>[];

  @override
  Future<String> generate(LlmRequest request) async {
    requests.add(request);
    if (requests.length > script.length) {
      throw const LlmException('script exhausted');
    }
    return script[requests.length - 1];
  }
}

ContentPack _shipped() => parseContent({
  for (final f in contentFileNames)
    '$f.json': File('assets/content/$f.json').readAsStringSync(),
});

/// An open meeting with the first voter over the Clean Air bill (bus lanes
/// and scrubbers); the voter's price is [price] and the player is rich.
CareerState _meeting(ContentPack pack, {PriceDef? price}) {
  final base = generateCareer(content: pack, seed: 1);
  final id = base.characters.firstWhere((c) => c.role == 'councillor').id;
  return base.copyWith(
    phase: WeekPhase.meeting,
    resources: base.resources.copyWith(money: 1000),
    characters: [
      for (final c in base.characters)
        c.id == id && price != null ? c.copyWith(price: price) : c,
    ],
    currentBill: const Bill(
      id: 'b',
      templateId: 'clean_air_act',
      title: 'Clean Air for Sustainaville',
      sponsor: 'player',
      clauseIds: ['bus_lanes', 'plant_scrubbers'],
      publicSupport: 50,
    ),
    meeting: MeetingState(characterId: id, patience: 3),
  );
}

/// The facts for making [m] in [s].
({ReplyFacts facts, Exchange exchange}) _facts(
  CareerState s,
  ContentPack pack,
  Move m,
) {
  final r = applyMove(s, pack, m);
  final ex = r.exchanges.first;
  return (facts: buildReplyFacts(s, r.state, pack, ex), exchange: ex);
}

String _reply(String text) => '{"reply": "$text"}';

Future<({String line, List<String> said})> _write(
  LlmClient llm,
  ReplyFacts f,
) async {
  final said = <String>[];
  final line = await writeReply(llm, f, const [], onSentence: said.add);
  return (line: line, said: said);
}

int _tokens(LlmRequest r) =>
    ((r.system.length + r.prompt.length + describeSchema(r.jsonSchema).length) /
            4)
        .ceil();

void main() {
  final pack = _shipped();
  final s = _meeting(pack);
  final ch = s.characters.firstWhere((c) => c.id == s.meeting!.characterId);
  final cut = _facts(s, pack, const Move.cutClause('bus_lanes'));

  group('writeReply', () {
    test(
      'unconstrained prose instead of JSON falls back to the gist',
      () async {
        for (final raw in [
          '```\nFine, Councillor. I will back it.\n```',
          'Reply: Fine, Councillor. I will back it.',
          'reply: "Fine," she says, \'and that is that.\'',
          'He said "no {reply} " and left. Then: "reply": "x"',
        ]) {
          final r = await _write(_ScriptedLlm([raw]), cut.facts);
          expect(r.line, cut.exchange.line, reason: raw);
          expect(r.said, [cut.exchange.line], reason: raw);
        }
      },
    );

    test(
      'reply naming an uncleared person falls back to the hand-written line',
      () async {
        for (final bad in [
          'Talk to Mayor Smith about it, Councillor.',
          'I will ask Jenkins first, Councillor.',
          "That's what Gerald Thorncroft would want.",
        ]) {
          final r = await _write(_ScriptedLlm([_reply(bad)]), cut.facts);
          expect(r.line, cut.exchange.line, reason: bad);
          expect(r.said, [cut.exchange.line], reason: bad);
        }
      },
    );

    test('reply with an invented number falls back', () async {
      for (final bad in [
        "I'd want 50 thousand for that.",
        'Give me 3 weeks, Councillor.',
      ]) {
        final r = await _write(_ScriptedLlm([_reply(bad)]), cut.facts);
        expect(r.line, cut.exchange.line, reason: bad);
        expect(r.said, [cut.exchange.line], reason: bad);
      }
    });

    test('reply with an allowed clause title passes', () async {
      final text =
          'Good riddance to the Bus Lanes on Mill Road, Councillor. '
          'Now we can talk about Clean Air for Sustainaville.';
      final r = await _write(_ScriptedLlm([_reply(text)]), cut.facts);
      expect(r.line, text);
      expect(r.said, [
        'Good riddance to the Bus Lanes on Mill Road, Councillor.',
        'Now we can talk about Clean Air for Sustainaville.',
      ]);
    });

    test('guard trip after first sentence keeps the first sentence', () async {
      final llm = _ScriptedLlm([
        _reply('Well, Councillor, that helps. Ask Mayor Smith for the rest.'),
      ]);
      final r = await _write(llm, cut.facts);
      expect(r.line, 'Well, Councillor, that helps.');
      expect(r.said, ['Well, Councillor, that helps.']);
    });

    test('a third sentence is never said', () async {
      final r = await _write(
        _ScriptedLlm([_reply('Right. That helps. I will think on it.')]),
        cut.facts,
      );
      expect(r.said, ['Right.', 'That helps.']);
      expect(r.line, 'Right. That helps.');
    });

    test('model exception yields gist', () async {
      final r = await _write(_ScriptedLlm(), cut.facts);
      expect(r.line, cut.facts.gist);
      expect(r.line, cut.exchange.line);
      expect(r.said, [cut.exchange.line]);
    });

    test('an empty or unparseable reply yields gist', () async {
      for (final raw in ['not json at all', _reply(''), '{}']) {
        final r = await _write(_ScriptedLlm([raw]), cut.facts);
        expect(r.line, cut.exchange.line, reason: raw);
        expect(r.said, [cut.exchange.line], reason: raw);
      }
    });
  });

  group('buildReplyFacts', () {
    test('cleared facts hold the bill and the clause touched', () {
      final f = cut.facts;
      expect(f.persona.name, ch.name);
      expect(f.persona.title, pack.archetype(ch.archetypeId).title);
      expect(f.persona.bio, ch.bio);
      expect(
        f.persona.style,
        pack.archetype(ch.archetypeId).voiceStyle ??
            pack.archetype(ch.archetypeId).title,
      );
      expect(f.gist, cut.exchange.line);
      expect(f.cleared.join(' '), contains('Bus lanes on Mill Road'));
      expect(f.cleared.join(' '), contains('Clean Air for Sustainaville'));
      for (final w in [
        ...ch.name.split(' '),
        'mill',
        'road',
        'sustainaville',
        'councillor',
      ]) {
        expect(f.allowedNames, contains(w.toLowerCase()), reason: w);
      }
    });

    test('the player is called by the seat title of their tier', () {
      for (final (tier, title) in [
        (1, 'Councillor'),
        (2, 'Assembly Member'),
        (3, 'Committee Member'),
      ]) {
        expect(seatTitle(tier), title);
        final s = _meeting(pack).copyWith(tier: tier);
        final f = _facts(s, pack, const Move.rapport()).facts;
        expect(f.playerTitle, title);
        expect(f.outcome, startsWith('The $title made friendly small talk'));
        expect(f.outcome, contains('You warm to the $title a little.'));
        for (final w in title.toLowerCase().split(' ')) {
          expect(f.allowedNames, contains(w), reason: '$tier $w');
        }
        final r = buildReplyRequest(f, [
          Exchange(
            move: const Move.appeal(),
            outcomeKey: 'appeal_good',
            line: 'Fair point.',
          ),
        ]);
        expect(r.system, contains('Address the player only as "$title"'));
        expect(r.prompt, contains('- The $title made the case for the bill.'));
        expect(
          r.prompt,
          endsWith(
            'Say your reply to the $title, in your own '
            'words.',
          ),
        );
        expect(r.system.contains('small English town'), tier == 1);
        if (tier > 1) {
          expect(f.outcome, isNot(contains('Councillor')));
          expect(f.allowedNames, isNot(contains('councillor')));
          expect(r.system, isNot(contains('Councillor')));
          expect(r.system, isNot(contains('town councillor')));
          expect(r.system, contains(seatName(tier)));
        }
      }
      // An outcome with no sentence falls back, in the seat title too.
      final s = _meeting(pack).copyWith(tier: 3);
      final r = applyMove(s, pack, const Move.rapport());
      final odd = r.exchanges.first.copyWith(outcomeKey: 'no_such_key');
      expect(
        buildReplyFacts(s, r.state, pack, odd).outcome,
        startsWith('The Committee Member made a move, and you respond.'),
      );
    });

    test('probe clears the price in plain words with its number', () {
      final money = _meeting(
        pack,
        price: const PriceDef(kind: 'money', amount: 15),
      );
      final f = _facts(money, pack, const Move.probe()).facts;
      expect(f.cleared.join(' '), contains('15'));
      expect(f.allowedNumbers, {'15'});

      final cutTag = _meeting(
        pack,
        price: const PriceDef(kind: 'cutClauseTag', tag: 'transit'),
      );
      final g = _facts(cutTag, pack, const Move.probe()).facts;
      final cleared = g.cleared.join(' ');
      expect(cleared, contains('Bus lanes on Mill Road'));
      expect(cleared, isNot(contains('transit')));

      final rider = _meeting(
        pack,
        price: const PriceDef(kind: 'rider', riderClauseId: 'rider_depot_jobs'),
      );
      final h = _facts(rider, pack, const Move.probe()).facts;
      expect(h.cleared.join(' '), contains('Keep the bus depot open'));
      expect(h.cleared.join(' '), isNot(contains('Rider:')));
    });

    test('a vague price names its cause in plain words, no tag ids', () {
      final vague = _meeting(
        pack,
        price: const PriceDef(kind: 'cutClauseTag', tag: 'housing'),
      );
      final f = _facts(vague, pack, const Move.probe()).facts;
      final price = f.cleared.firstWhere((x) => x.startsWith('What you want'));
      expect(price, contains('housing'));
      expect(price, isNot(contains('vague')));

      final add = _meeting(
        pack,
        price: const PriceDef(kind: 'addClauseTag', tag: 'farming'),
      );
      final g = _facts(add, pack, const Move.probe()).facts;
      final want = g.cleared.firstWhere((x) => x.startsWith('What you want'));
      expect(want, contains('added to this bill that does more for farming'));
    });

    test('the reply prompt forbids demands the facts do not give', () {
      final r = buildReplyRequest(cut.facts, const []);
      expect(
        r.system,
        contains(
          'Ask only for what the facts say you want. If no fact says what '
          'you want, do not name or hint at any demand.',
        ),
      );
    });

    test('the price and fear stay hidden until the player knows them', () {
      final money = _meeting(
        pack,
        price: const PriceDef(kind: 'money', amount: 15),
      );
      final f = _facts(money, pack, const Move.appeal()).facts;
      expect(f.cleared.join(' '), isNot(contains('15')));
      expect(f.cleared.join(' '), isNot(contains('worries')));
      expect(f.allowedNumbers, isEmpty);

      final known = money.copyWith(
        knowledge: {ch.id: const Knowledge(priceKnown: true, fearKnown: true)},
      );
      final g = _facts(known, pack, const Move.appeal()).facts;
      expect(g.cleared.join(' '), contains('What you want'));
      expect(g.cleared.join(' '), contains('What worries you'));
      expect(g.allowedNumbers, {'15'});
    });

    test('the gist\'s own words may be capitalised in the reply', () {
      final f = _facts(s, pack, const Move.rapport()).facts;
      final named = nameWords(f.gist).toSet();
      expect(named, isNotEmpty);
      expect(f.allowedNames, containsAll(named));
    });

    group('a sited clause', () {
      /// [s] over a bill of [clauses] with the incinerator and the digester
      /// in its pool, anything sited going to [site].
      CareerState waste(
        List<String> clauses,
        String? site, {
        PriceDef price = const PriceDef(kind: 'money', amount: 15),
      }) => _meeting(pack, price: price).copyWith(
        currentBill: Bill(
          id: 'b',
          templateId: 'zero_waste',
          title: 'Zero Waste',
          sponsor: 'player',
          clauseIds: clauses,
          publicSupport: 50,
          sitePlaceId: site,
        ),
      );
      final home = ch.placeId!;
      final away = s.places.keys.firstWhere((id) => id != home);
      final ward = pack.place(home).name;
      const add = Move.addClause('incinerator');
      const cut = Move.cutClause('incinerator');

      test('is not asked for when the bill already has one', () {
        const price = PriceDef(kind: 'addClauseTag', tag: 'jobs');
        String want(CareerState s, Move m) => _facts(
          s,
          pack,
          m,
        ).facts.cleared.firstWhere((x) => x.startsWith('What you want'));
        final none = waste(['repair_cafe'], away, price: price);
        expect(want(none, const Move.probe()), contains('Food-waste digester'));
        expect(
          want(none, const Move.probe()),
          contains('A rubbish incinerator'),
        );
        final has = waste(['repair_cafe', 'incinerator'], away, price: price);
        expect(
          want(has, const Move.probe()),
          isNot(contains('Food-waste digester')),
        );
        // The bill as the move left it: adding one closes the other, and
        // cutting it opens both again.
        CareerState known(CareerState s) =>
            s.copyWith(knowledge: {ch.id: const Knowledge(priceKnown: true)});
        expect(want(known(none), add), isNot(contains('Food-waste digester')));
        expect(want(known(has), cut), contains('Food-waste digester'));
        // A career with no places has no such rule.
        expect(
          want(has.copyWith(places: {}), const Move.probe()),
          contains('Food-waste digester'),
        );
      });

      test('added at their own place is said, and is no small thing', () {
        final f = _facts(waste(['repair_cafe'], home), pack, add).facts;
        expect(
          f.cleared,
          contains('The incinerator would go to $ward, which you speak for.'),
        );
        expect(f.outcome, isNot(contains('little difference')));
        expect(f.outcome, startsWith('The Councillor added a clause'));
        expect(f.outcome, contains('against the bill'));
        // The guard lets the place be named; no number gets in.
        expect(f.allowedNames, containsAll(nameWords(ward)));
        expect(f.allowedNumbers, isEmpty);
        // The chief's default counts as much as a place picked.
        final s = waste(['repair_cafe'], null);
        final after = applyMove(s, pack, add).state;
        final at = siteOf(after, pack, after.currentBill!);
        expect(
          _facts(s, pack, add).facts.cleared.join().contains('speak for'),
          at == home,
        );
      });

      test('cut from their own place is said too', () {
        final f = _facts(
          waste(['repair_cafe', 'incinerator'], home),
          pack,
          cut,
        ).facts;
        expect(
          f.cleared,
          contains(
            'The incinerator would have gone to $ward, which you speak for.',
          ),
        );
        expect(f.outcome, isNot(contains('little difference')));
      });

      test('elsewhere says nothing about them or anyone\'s vote', () {
        final f = _facts(waste(['repair_cafe'], away), pack, add).facts;
        expect(f.cleared.join(' '), isNot(contains('speak for')));
        final holder = s.characters.firstWhere((x) => x.placeId == away);
        expect(
          [f.outcome, ...f.cleared].join(' '),
          isNot(contains(holder.name)),
        );
        // Other moves, and clauses with no site, say nothing either.
        final t = waste(['repair_cafe', 'incinerator'], home);
        for (final m in const [
          Move.rapport(),
          Move.addClause('bottle_deposit'),
        ]) {
          expect(
            _facts(t, pack, m).facts.cleared.join(' '),
            isNot(contains('speak for')),
          );
        }
        // Nor do careers with no places.
        expect(
          _facts(
            waste(['repair_cafe'], home).copyWith(places: {}),
            pack,
            add,
          ).facts.cleared.join(' '),
          isNot(contains('speak for')),
        );
      });
    });

    test('nobody mentions a deal', () {
      const donor = 'kessler_homes';
      final id = s.characters.firstWhere((x) => x.role == 'donor').id;
      CareerState funded(String? funder) => s.copyWith(
        pot: 4,
        characters: [
          for (final x in s.characters)
            x.id == id
                ? x.copyWith(donorId: donor, name: 'Quillon Zephyrine')
                : x,
        ],
        currentBill: s.currentBill!.copyWith(funderId: funder),
        knowledge: {
          ch.id: const Knowledge(priceKnown: true, fearKnown: true),
        },
      );
      final kessler = pack.donor(donor);
      final company = pack.archetype(kessler.archetypeId).title;
      for (final m in const [
        Move.rapport(),
        Move.probe(),
        Move.cutClause('bus_lanes'),
        Move.addClause('air_monitors'),
        Move.offerMoney('small'),
      ]) {
        final quiet = _facts(funded(null), pack, m).facts;
        final f = _facts(funded('deal:$donor'), pack, m).facts;
        // Word for word what they would be with nobody paying.
        expect(f.outcome, quiet.outcome);
        expect(f.gist, quiet.gist);
        expect(f.cleared, quiet.cleared);
        expect(f.allowedNames, quiet.allowedNames);
        expect(f.allowedNumbers, quiet.allowedNumbers);
        final said = [f.outcome, ...f.cleared].join(' ').toLowerCase();
        expect(
          said,
          isNot(matches(RegExp(r'\b(deal|donor|donation|pays? for)\b'))),
        );
        for (final n in ['quillon', 'zephyrine', ...nameWords(company)]) {
          expect(said, isNot(contains(n)));
        }
        expect(f.allowedNames, isNot(contains('zephyrine')));
        // A taxed bill may name the tax, never by its id.
        expect(
          _facts(funded('fuel_rebate'), pack, m).facts.cleared.join(),
          isNot(contains('fuel_rebate')),
        );
      }
    });

    test('a big swing is never called a little difference', () {
      final r = applyMove(s, pack, const Move.cutClause('bus_lanes'));
      for (final key in ['add_neutral', 'cut_neutral']) {
        for (final (lean, small) in [
          (0, true),
          (pack.tunables.leanStep - 1, true),
          (-pack.tunables.leanStep, false),
          (pack.tunables.leanStep, false),
        ]) {
          final f = buildReplyFacts(
            s,
            r.state,
            pack,
            r.exchanges.first.copyWith(outcomeKey: key, deltas: {'lean': lean}),
          );
          expect(
            f.outcome.contains('little difference'),
            small,
            reason: '$key $lean',
          );
        }
      }
    });

    test('offered money clears its amount', () {
      final f = _facts(s, pack, const Move.offerMoney('small')).facts;
      expect(f.allowedNumbers, {'${pack.tunables.moneySmall}'});
    });

    test('deltas become words, never numbers', () {
      final f = _facts(s, pack, const Move.offerMoney('large')).facts;
      expect(f.outcome, contains('noticed'));
      expect(f.outcome, isNot(matches(RegExp(r'\d'))));
      final rapport = _facts(s, pack, const Move.rapport()).facts;
      expect(rapport.outcome, contains('warm to the Councillor'));
    });

    test('allies taking note is worded without numbers', () {
      final r = applyMove(s, pack, const Move.rapport());
      final ex = r.exchanges.first.copyWith(
        deltas: const {'allies': 7, 'lean': 3},
      );
      final f = buildReplyFacts(s, r.state, pack, ex);
      expect(f.outcome, contains('Their allies take note.'));
      expect(f.outcome, isNot(matches(RegExp(r'\d'))));
    });

    test('a buried secret puts them in the player\'s debt, in words', () {
      final t2 = s.copyWith(
        tier: 2,
        characters: [
          for (final c in s.characters)
            c.id == ch.id ? c.copyWith(secretId: pack.secrets.first.id) : c,
        ],
        knowledge: {ch.id: const Knowledge(secretKnown: true)},
      );
      final f = _facts(t2, pack, const Move.offerToBury()).facts;
      // At tier 2 the player is an Assembly Member.
      expect(
        f.outcome,
        contains(
          outcomeSentences['bury_accepted']!.replaceAll(
            'Councillor',
            'Assembly Member',
          ),
        ),
      );
      expect(f.outcome, contains('You now owe the Assembly Member a favour.'));
      expect(f.outcome, isNot(matches(RegExp(r'\d'))));
      expect(f.outcome, isNot(contains(pack.secrets.first.text)));
    });

    test('fed dirt clears the target\'s name, never the secret', () {
      final secret = pack.secrets.first;
      final j = s.copyWith(
        tier: 2,
        meeting: MeetingState(characterId: s.journalistId, patience: 3),
        characters: [
          for (final c in s.characters)
            c.id == ch.id ? c.copyWith(secretId: secret.id) : c,
        ],
        knowledge: {ch.id: const Knowledge(secretKnown: true)},
      );
      final f = _facts(j, pack, Move.feedDirt(ch.id)).facts;
      final cleared = f.cleared.join(' ');
      expect(cleared, contains(ch.name));
      expect(cleared, contains('something they would rather keep quiet'));
      expect(f.allowedNames, containsAll(nameWords(ch.name)));
      for (final text in [f.outcome, cleared, f.gist]) {
        expect(text, isNot(contains(secret.text)));
      }
      expect(f.allowedNumbers, isEmpty);
    });

    test('paying the journalist clears the amount paid', () {
      final j = s.copyWith(
        tier: 2,
        meeting: MeetingState(characterId: s.journalistId, patience: 3),
        evidence: const [
          Evidence(id: 'ev0', kind: 'moneyOffered', severity: 2, week: 1),
        ],
      );
      final f = _facts(j, pack, const Move.payJournalist()).facts;
      expect(f.allowedNumbers, {'${pack.tunables.payJournalistCost}'});
    });
  });

  group('buildReplyRequest', () {
    test(
      'reply prompt includes outcome and gist and stays under 1500 tokens',
      () {
        final recent = [
          for (var i = 0; i < 6; i++)
            Exchange(
              move: const Move.rapport(),
              outcomeKey: 'rapport_good',
              line: 'Earlier line $i.',
            ),
        ];
        final r = buildReplyRequest(cut.facts, recent);
        expect(r.temperature, 0.8);
        expect(r.maxOutputTokens, 120);
        expect(r.prompt, contains(cut.facts.outcome));
        expect(
          r.prompt,
          contains('The gist of what you say: ${cut.facts.gist}'),
        );
        expect(r.prompt, contains(cut.facts.persona.style));
        expect(r.prompt, contains(ch.name));
        expect(r.prompt, isNot(contains('Earlier line 1.')));
        for (var i = 2; i < 6; i++) {
          expect(r.prompt, contains('Earlier line $i.'));
        }
        expect(r.system, contains('Councillor'));
        expect(r.system, contains('British English'));
        final all = '${r.system}\n${r.prompt}';
        for (final leak in [
          'cut_pleased',
          'cut_neutral',
          'bus_lanes',
          'clean_air_act',
          ch.id,
          ch.archetypeId,
        ]) {
          expect(all, isNot(contains(leak)), reason: leak);
        }
        expect(all, isNot(matches(RegExp(r'\btags?\b'))));
        final props = r.jsonSchema['properties']! as Map<String, Object?>;
        expect(props.keys, ['reply']);
        expect((props['reply']! as Map)['maxLength'], 240);
        expect(_tokens(r), lessThan(1500));
      },
    );

    test('a narrated gist reaches the prompt as its spoken words', () {
      final f = ReplyFacts(
        persona: cut.facts.persona,
        outcome: cut.facts.outcome,
        gist: "${ch.name} lowers their voice. 'Here's what I need.'",
        cleared: cut.facts.cleared,
        allowedNames: cut.facts.allowedNames,
        allowedNumbers: cut.facts.allowedNumbers,
      );
      final r = buildReplyRequest(f, [
        Exchange(
          move: const Move.rapport(),
          outcomeKey: 'rapport_good',
          line: "${ch.name} actually laughs. 'Don't tell anyone.'",
        ),
      ]);
      expect(
        r.prompt,
        contains("The gist of what you say: Here's what I need."),
      );
      expect(r.prompt, contains('You said: "Don\'t tell anyone."'));
      expect(r.prompt, isNot(contains('lowers their voice')));

      final apostrophe = buildReplyRequest(
        ReplyFacts(
          persona: f.persona,
          outcome: f.outcome,
          gist: "${ch.name}'s eyes narrow. 'Not a chance, Councillor.'",
          cleared: f.cleared,
          allowedNames: f.allowedNames,
          allowedNumbers: f.allowedNumbers,
        ),
        const [],
      );
      expect(
        apostrophe.prompt,
        contains('The gist of what you say: Not a chance, Councillor.'),
      );
    });

    test('every outcome key has lines and a reply sentence', () {
      final tags = {
        for (final c in [...pack.clauses, ...loadFixturePack().clauses])
          ...c.tags.keys,
      };
      for (final k in outcomeKeys) {
        expect(pack.lines.lines[k], isNotEmpty, reason: k);
        final sentence = outcomeSentences[k];
        expect(sentence, isNotNull, reason: k);
        expect(sentence, isNotEmpty, reason: k);
        expect(sentence, isNot(matches(RegExp(r'\d'))), reason: k);
        for (final t in tags) {
          expect(
            sentence!.toLowerCase(),
            isNot(matches(RegExp('\\b$t\\b'))),
            reason: '$k mentions $t',
          );
        }
      }
    });
  });
}
