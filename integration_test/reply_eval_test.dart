// On-device reply eval: 40 character replies through a move rotation across
// every archetype a career draws, plus forced states for endorsement given,
// a cut and an add that meet the price, and meetings ending on patience.
// Written by the real Gemma 4 E2B through the game's own `writeReply`
// (prompt, stream, output guard, hand-written fallback). Also re-voices ten
// councillors' bios through `revoiceBio` and reports how many stand.
//
//   fvm flutter test integration_test/reply_eval_test.dart -d macos
//
// Results are printed as `EVAL` lines. The guard pass rate is asserted; the
// first-sentence latency is reported only.
// ignore_for_file: avoid_print
import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sustainaville/ai/gemma_llm.dart';
import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/dialogue/flavour.dart';
import 'package:sustainaville/dialogue/reply_facts.dart';
import 'package:sustainaville/dialogue/reply_prompt.dart';
import 'package:sustainaville/game/ai_bootstrap.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/rules/meeting.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

/// Gate (Task 11): replies that pass the output guard, not the hand-written
/// fallback.
const double replyGuardGate = 0.85;

/// Replies through the move rotation; forced-state cases come on top.
const int rotatedReplies = 40;

const _contentFiles = [
  'archetypes',
  'clauses',
  'bills',
  'events',
  'donors',
  'campaigns',
  'codex',
  'lines',
  'tunables',
  'world',
  'voices',
];

Future<ContentPack> _content() async => parseContent({
  for (final f in _contentFiles)
    '$f.json': await rootBundle.loadString('assets/content/$f.json'),
});

/// Bills the meetings rotate through, each with its first three clauses.
const _bills = [
  'clean_air_act',
  'river_recovery',
  'warm_homes',
  'compact_town',
];

/// The case moves, in rotation. A move [s] does not offer (no rider price,
/// say) is null: the case is substituted and counted.
List<Move?> _moves(CareerState s, ContentPack c) {
  final legal = legalMoves(s, c);
  Move? first<T extends Move>() => legal.whereType<T>().firstOrNull;
  return [
    const Move.appeal(),
    const Move.rapport(),
    const Move.probe(),
    first<MoveCutClause>(),
    first<MoveAddClause>(),
    first<MoveOfferRider>(),
    const Move.promiseFavour(),
    first<MoveCallInFavour>(),
    const Move.offerMoney('small'),
    const Move.offerMoney('large'),
    const Move.askSupport(),
    const Move.outOfLine(),
    const Move.leave(),
  ];
}

/// One character of each archetype the careers draw (councillors, the
/// chief of staff, the reporter, the donors), from the first careers.
List<(CareerState, SimCharacter)> _cast(ContentPack c) {
  final seen = <String>{};
  final out = <(CareerState, SimCharacter)>[];
  for (var seed = 1; seed < 60; seed++) {
    final s = generateCareer(content: c, seed: seed);
    for (final ch in s.characters) {
      if (ch.id == s.playerId || !seen.add(ch.archetypeId)) continue;
      out.add((s, ch));
    }
  }
  return out;
}

/// One reply to write: the state before the move, the move, and the outcome
/// a forced case must produce.
typedef _Case = ({
  String label,
  CareerState before,
  Move move,
  String? wantOutcome,
});

SimCharacter _speaker(CareerState s) =>
    s.characters.firstWhere((x) => x.id == s.meeting!.characterId);

CareerState _edit(CareerState s, SimCharacter Function(SimCharacter) f) =>
    s.copyWith(
      characters: [
        for (final x in s.characters) x.id == s.meeting!.characterId ? f(x) : x,
      ],
    );

/// [open] after one round of small talk, the history every case shows.
CareerState _afterSmallTalk(CareerState open, ContentPack c) {
  final s = applyMove(open, c, const Move.rapport()).state;
  if (s.meeting == null) fail('meeting ended after small talk');
  return s;
}

/// [rotated] cases through the move rotation, then forced states for
/// outcomes the rotation rarely reaches: endorsement given, a cut and an
/// add that meet the price, and meetings that end on patience. [substituted]
/// collects rotation moves the meeting did not offer (made "make the case").
List<_Case> _cases(
  ContentPack c,
  List<(CareerState, SimCharacter)> cast,
  List<String> substituted, {
  int rotated = rotatedReplies,
}) {
  final cases = <_Case>[];
  for (var i = 0; i < rotated; i++) {
    final (base, ch) = cast[i % cast.length];
    final open = _meeting(base, ch, c, _bills[i % _bills.length]);
    final caseMove = _moves(open, c)[i % 13];
    final before = caseMove is MoveRapport ? open : _afterSmallTalk(open, c);
    var move = caseMove;
    if (move == null || !legalMoves(before, c).contains(move)) {
      substituted.add('#$i ${ch.archetypeId} rotation slot ${i % 13}');
      move = const Move.appeal();
    }
    cases.add((
      label: 'rotation',
      before: before,
      move: move,
      wantOutcome: null,
    ));
  }

  (CareerState, SimCharacter) pick(int k) => cast[k % cast.length];
  for (var k = 0; k < 2; k++) {
    final (base, ch) = pick(k * 7);
    final open = _meeting(base, ch, c, _bills[k]);
    final before = _edit(
      _afterSmallTalk(open, c),
      (x) => x.copyWith(trust: c.tunables.endorsementTrust),
    );
    cases.add((
      label: 'forced support',
      before: before,
      move: const Move.askSupport(),
      wantOutcome: 'support_given',
    ));
  }
  {
    final (base, ch) = pick(3);
    final open = _meeting(base, ch, c, _bills[0]);
    final id = open.currentBill!.clauseIds.first;
    final tag = c.clause(id).tags.entries.firstWhere((e) => e.value > 0).key;
    final before = _edit(
      _afterSmallTalk(open, c),
      (x) => x.copyWith(
        price: PriceDef(kind: 'cutClauseTag', tag: tag),
      ),
    );
    cases.add((
      label: 'forced cut',
      before: before,
      move: Move.cutClause(id),
      wantOutcome: 'cut_pleased',
    ));
  }
  {
    final (base, ch) = pick(5);
    final open = _meeting(base, ch, c, _bills[1]);
    final add = legalMoves(open, c).whereType<MoveAddClause>().first;
    final tag = c
        .clause(add.clauseId)
        .tags
        .entries
        .firstWhere((e) => e.value > 0)
        .key;
    final before = _edit(
      _afterSmallTalk(open, c),
      (x) => x.copyWith(
        price: PriceDef(kind: 'addClauseTag', tag: tag),
      ),
    );
    cases.add((
      label: 'forced add',
      before: before,
      move: add,
      wantOutcome: 'add_pleased',
    ));
  }
  for (var k = 0; k < 2; k++) {
    final (base, ch) = pick(k * 5 + 2);
    final talked = _afterSmallTalk(_meeting(base, ch, c, _bills[k + 2]), c);
    final before = talked.copyWith(
      meeting: talked.meeting!.copyWith(patience: 1),
    );
    cases.add((
      label: 'forced patience end',
      before: before,
      move: k == 0 ? const Move.outOfLine() : const Move.rapport(),
      wantOutcome: null,
    ));
  }
  return cases;
}

/// An open meeting with [ch] on [billId]; they owe the player a favour, the
/// player can afford everything, and [ch] knows nothing yet.
CareerState _meeting(
  CareerState base,
  SimCharacter ch,
  ContentPack c,
  String billId,
) {
  final template = c.bill(billId);
  final clauses = [
    for (final id in template.clausePool)
      if (!c.clause(id).isRider) id,
  ].take(3).toList();
  return base.copyWith(
    phase: WeekPhase.meeting,
    resources: base.resources.copyWith(money: 50),
    ious: [Iou(id: 'iou0', creditorId: 'player', debtorId: ch.id)],
    endorsements: const {},
    currentBill: Bill(
      id: 'eval',
      templateId: billId,
      title: template.title,
      sponsor: 'player',
      clauseIds: clauses,
      publicSupport: template.publicSupport,
    ),
    meeting: MeetingState(characterId: ch.id, patience: ch.patienceMax),
  );
}

/// [inner], keeping each streamed answer's raw text.
class _Recording implements StreamingLlmClient {
  _Recording(this.inner);
  final GemmaLlm inner;
  final raw = StringBuffer();

  @override
  Future<String> generate(LlmRequest request) async {
    final text = await inner.generate(request);
    raw.write(text);
    return text;
  }

  @override
  Stream<String> generateStream(LlmRequest request) =>
      inner.generateStream(request).map((chunk) {
        raw.write(chunk);
        return chunk;
      });
}

int _percentile(List<int> sorted, double p) =>
    sorted[((sorted.length - 1) * p).round()];

String _pct(int n, int of) => '$n/$of (${(100 * n / of).toStringAsFixed(1)}%)';

/// Share of [rewrite]'s words not in [original]: 0 is verbatim.
double _newWords(String original, String rewrite) {
  final had = nameWords(original).toSet();
  final words = nameWords(rewrite).toList();
  if (words.isEmpty) return 0;
  return words.where((w) => !had.contains(w)).length / words.length;
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('reply eval on the on-device model', (tester) async {
    await tester.runAsync(() async {
      final c = await _content();
      final cast = _cast(c);
      final archetypes = {for (final (_, ch) in cast) ch.archetypeId};
      print(
        'EVAL reply cast: ${archetypes.length} archetypes: ${archetypes.join(', ')}',
      );
      expect(archetypes.length, greaterThanOrEqualTo(15));
      final substituted = <String>[];
      final cases = _cases(c, cast, substituted);
      print(
        'EVAL reply cases: ${cases.length}; rotation moves the meeting did '
        'not offer, made "make the case": ${substituted.length}'
        '${substituted.isEmpty ? '' : ' (${substituted.join('; ')})'}',
      );

      await GemmaLlm.initializeEngine();
      final gemma = GemmaLlm();
      await gemma.install();
      await gemma.load();
      await gemma.generate(warmUpRequest);
      final llm = _Recording(gemma);
      final rss0 = ProcessInfo.currentRss;

      var modelLines = 0;
      var cutShort = 0;
      var echoes = 0;
      final fallbacks = <String>[];
      final firstMs = <int>[];
      final outcomes = <String, int>{};
      for (final (i, k) in cases.indexed) {
        final before = k.before;
        final move = k.move;
        final ch = _speaker(before);
        final after = applyMove(before, c, move).state;
        final earlier = before.meeting!.transcript;
        final ended = after.meeting ?? after.lastMeeting!;
        final ex = ended.transcript[earlier.length];
        if (k.wantOutcome != null) {
          expect(ex.outcomeKey, k.wantOutcome, reason: k.label);
        }
        if (k.label == 'forced patience end') {
          expect(after.meeting, isNull, reason: 'the meeting ends');
          expect(ended.transcript.last.outcomeKey, 'patience_out');
        }
        outcomes.update(ex.outcomeKey, (n) => n + 1, ifAbsent: () => 1);
        final facts = buildReplyFacts(before, after, c, ex);

        llm.raw.clear();
        final sentences = <String>[];
        final watch = Stopwatch()..start();
        int? first;
        final line = await writeReply(
          llm,
          facts,
          earlier,
          onSentence: (s) {
            first ??= watch.elapsedMilliseconds;
            sentences.add(s);
          },
        );
        final total = watch.elapsedMilliseconds;
        final raw = llm.raw.toString().replaceAll('\n', ' ');
        final whole = extractJsonObject(raw)?['reply'];
        final wrote = whole is String ? oneLine(whole) : null;
        // The model's line was said, unless the hand-written one was said
        // and the model had written something else.
        final usedModel = line != facts.gist || wrote == line;
        if (usedModel) {
          modelLines++;
          firstMs.add(first ?? total);
          if (wrote != null && wrote != line) cutShort++;
          if (line == facts.gist) echoes++;
        } else {
          fallbacks.add('${ch.archetypeId}/${ex.outcomeKey}');
        }
        print(
          'EVAL reply ${usedModel ? 'AI  ' : 'FALL'} #$i [${k.label}] ${ch.name} '
          '(${ch.archetypeId}) move=${move.toJson().values.join(':')} '
          'outcome=${ex.outcomeKey} first ${first}ms total ${total}ms\n'
          '  said: $line\n'
          '  hand-written: ${facts.gist}\n'
          '  raw: $raw\n'
          '  cleared: ${facts.cleared.join(' ')}',
        );
      }
      final rss1 = ProcessInfo.currentRss;

      final rate = modelLines / cases.length;
      firstMs.sort();
      print(
        'EVAL reply outcomes: $outcomes\n'
        'EVAL reply guard pass: ${_pct(modelLines, cases.length)}; '
        'fallbacks ${fallbacks.length}: ${fallbacks.join(', ')}; '
        'AI lines cut short (a later sentence dropped): $cutShort; AI lines '
        'that repeat the hand-written line word for word: $echoes',
      );
      if (firstMs.isNotEmpty) {
        print(
          'EVAL reply first sentence (AI lines): p50 '
          '${_percentile(firstMs, 0.5)} ms, p90 ${_percentile(firstMs, 0.9)} '
          'ms, max ${firstMs.last} ms',
        );
      }
      print(
        'EVAL gate reply guard pass >= ${replyGuardGate * 100}%: '
        '${(rate * 100).toStringAsFixed(1)}% '
        '${rate >= replyGuardGate ? 'PASS' : 'FAIL'}',
      );
      print(
        'EVAL rss over ${cases.length} replies: ${rss0 ~/ (1024 * 1024)} -> '
        '${rss1 ~/ (1024 * 1024)} MB',
      );

      // Run-start flavour: the same ten characters' bios.
      var biosStood = 0;
      var newWordShare = 0.0;
      final bioCast = [
        for (final (_, ch) in cast)
          if (ch.role == 'councillor') ch,
      ].take(10).toList();
      for (final ch in bioCast) {
        final a = c.archetypes.firstWhere((x) => x.id == ch.archetypeId);
        llm.raw.clear();
        final bio = await revoiceBio(
          llm,
          ch,
          a,
          budget: const Duration(seconds: 30),
        );
        final stood = bio != ch.bio;
        if (stood) {
          biosStood++;
          newWordShare += _newWords(ch.bio, bio);
        }
        print(
          'EVAL bio ${stood ? 'AI  ' : 'FALL'} ${ch.name} (${ch.archetypeId}) '
          'new words ${(100 * _newWords(ch.bio, bio)).toStringAsFixed(0)}%\n'
          '  original: ${ch.bio}\n'
          '  raw: ${llm.raw.toString().replaceAll('\n', ' ')}',
        );
      }
      print(
        'EVAL bios standing: ${_pct(biosStood, bioCast.length)}; mean new-word '
        'share of those ${biosStood == 0 ? 'n/a' : '${(100 * newWordShare / biosStood).toStringAsFixed(0)}%'}',
      );

      await gemma.close();
      expect(rate, greaterThanOrEqualTo(replyGuardGate));
    });
  }, timeout: const Timeout(Duration(minutes: 45)));
}
