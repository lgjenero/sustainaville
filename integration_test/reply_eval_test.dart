// On-device reply eval: 40 character replies across councillor archetypes
// and move outcomes, written by the real Gemma 4 E2B through the game's own
// `writeReply` (prompt, stream, output guard, hand-written fallback). Also
// re-voices ten bios through `revoiceBio` and reports how many stand.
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
const int replyCount = 40;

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

/// The case moves, in rotation; a move the meeting does not allow becomes
/// "make the case".
List<Move> _moves(CareerState s, ContentPack c) {
  final legal = legalMoves(s, c);
  Move first<T extends Move>() =>
      legal.whereType<T>().firstOrNull ?? const Move.appeal();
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

/// Ten councillors of different archetypes from the first careers.
List<(CareerState, SimCharacter)> _cast(ContentPack c) {
  final seen = <String>{};
  final out = <(CareerState, SimCharacter)>[];
  for (var seed = 1; out.length < 10 && seed < 50; seed++) {
    final s = generateCareer(content: c, seed: seed);
    for (final ch in s.characters) {
      if (ch.role != 'councillor' || !seen.add(ch.archetypeId)) continue;
      out.add((s, ch));
      if (out.length == 10) break;
    }
  }
  return out;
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
      expect(cast, hasLength(10));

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
      for (var i = 0; i < replyCount; i++) {
        final (base, ch) = cast[i ~/ 4];
        final open = _meeting(base, ch, c, _bills[i % _bills.length]);
        final caseMove = _moves(open, c)[i % 13];
        // One earlier exchange for the history, unless the case is it.
        final before = caseMove is MoveRapport
            ? open
            : applyMove(open, c, const Move.rapport()).state;
        if (before.meeting == null) fail('meeting ended after small talk');
        final move = legalMoves(before, c).contains(caseMove)
            ? caseMove
            : const Move.appeal();
        final after = applyMove(before, c, move).state;
        final earlier = before.meeting!.transcript;
        final ex =
            (after.meeting ?? after.lastMeeting)!.transcript[earlier.length];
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
          'EVAL reply ${usedModel ? 'AI  ' : 'FALL'} #$i ${ch.name} '
          '(${ch.archetypeId}) move=${move.toJson().values.join(':')} '
          'outcome=${ex.outcomeKey} first ${first}ms total ${total}ms\n'
          '  said: $line\n'
          '  hand-written: ${facts.gist}\n'
          '  raw: $raw\n'
          '  cleared: ${facts.cleared.join(' ')}',
        );
      }
      final rss1 = ProcessInfo.currentRss;

      final rate = modelLines / replyCount;
      firstMs.sort();
      print(
        'EVAL reply guard pass: ${_pct(modelLines, replyCount)}; '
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
        'EVAL rss over $replyCount replies: ${rss0 ~/ (1024 * 1024)} -> '
        '${rss1 ~/ (1024 * 1024)} MB',
      );

      // Run-start flavour: the same ten characters' bios.
      var biosStood = 0;
      var newWordShare = 0.0;
      for (final (_, ch) in cast) {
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
        'EVAL bios standing: ${_pct(biosStood, cast.length)}; mean new-word '
        'share of those ${biosStood == 0 ? 'n/a' : '${(100 * newWordShare / biosStood).toStringAsFixed(0)}%'}',
      );

      await gemma.close();
      expect(rate, greaterThanOrEqualTo(replyGuardGate));
    });
  }, timeout: const Timeout(Duration(minutes: 45)));
}
