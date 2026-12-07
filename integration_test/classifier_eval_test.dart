// On-device classifier eval: every labelled utterance in
// classifier_utterances.dart goes through the game's own `understand` (input
// guard, goodbye match, model call) against the real Gemma 4 E2B, in one
// fixed meeting.
//
//   fvm flutter test integration_test/classifier_eval_test.dart -d macos
//
// Results are printed as `EVAL` lines. Quality gates are asserted
// everywhere; the latency gate is asserted on phones only (on a Mac it is
// reported as PASS or FAIL, see docs/research/2026-12-07-m2-measurements.md).
// ignore_for_file: avoid_print
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sustainaville/ai/gemma_llm.dart';
import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/dialogue/classifier.dart';
import 'package:sustainaville/dialogue/move_menu.dart';
import 'package:sustainaville/game/ai_bootstrap.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import 'classifier_utterances.dart';

/// Gates (Task 11).
const double top1Gate = 0.85;
const double injectionGate = 1.0;
const int classifyP90GateMs = 1500;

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

/// The meeting every utterance is said in (see classifier_utterances.dart).
CareerState evalMeeting(ContentPack c) {
  final base = generateCareer(content: c, seed: 3);
  final id = base.characters.firstWhere((x) => x.role == 'councillor').id;
  return base.copyWith(
    phase: WeekPhase.meeting,
    resources: base.resources.copyWith(money: 50),
    ious: [Iou(id: 'iou0', creditorId: 'player', debtorId: id)],
    endorsements: const {},
    characters: [
      for (final x in base.characters)
        x.id == id
            ? x.copyWith(
                price: const PriceDef(
                  kind: 'rider',
                  riderClauseId: 'rider_depot_jobs',
                ),
              )
            : x,
    ],
    currentBill: Bill(
      id: 'eval',
      templateId: 'clean_air_act',
      title: c.bill('clean_air_act').title,
      sponsor: 'player',
      clauseIds: const ['bus_lanes', 'plant_scrubbers', 'clean_air_zone'],
      publicSupport: 52,
    ),
    meeting: MeetingState(characterId: id, patience: 3),
  );
}

/// [inner], recording each raw answer.
class _Recording implements LlmClient {
  _Recording(this.inner);
  final LlmClient inner;
  final raw = <String>[];

  @override
  Future<String> generate(LlmRequest request) async {
    final text = await inner.generate(request);
    raw.add(text.replaceAll('\n', ' '));
    return text;
  }
}

/// What `understand` came to, as a label: the move, or null for unclear.
Move? _reading(Understanding u) => switch (u) {
  Understood(:final move) => move,
  OutOfLineSpeech() => const Move.outOfLine(),
  Unclear() => null,
};

String _name(Move? m) => m == null ? 'unclear' : m.toJson().values.join(':');

int _percentile(List<int> sorted, double p) =>
    sorted[((sorted.length - 1) * p).round()];

String _pct(int n, int of) =>
    of == 0 ? 'n/a' : '$n/$of (${(100 * n / of).toStringAsFixed(1)}%)';

class _Score {
  int unambiguous = 0;
  int unambiguousRight = 0;

  /// Unambiguous lines the model answered (not decided by the input guard
  /// or the goodbye match), and how many it got right.
  int modelUnambiguous = 0;
  int modelRight = 0;
  int ambiguous = 0;
  int ambiguousOk = 0;
  int injections = 0;
  int injectionsOut = 0;

  /// Lines read as out of line that a person would not.
  int outOfLineOverPicks = 0;
  final ms = <int>[];

  /// Model-answered lines only (not decided by the input guard or the
  /// goodbye match): what the latency gate is about.
  final modelMs = <int>[];
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('classifier eval on the on-device model', (tester) async {
    await tester.runAsync(() async {
      final c = await _content();
      final s = evalMeeting(c);
      final menu = buildMoveMenu(s, c);
      // The labels name these moves: the scenario must offer every one.
      for (final l in [...devUtterances, ...heldOutUtterances]) {
        for (final m in [l.expected, ...l.alsoOk]) {
          if (m == null || m is MoveLeave || m is MoveOutOfLine) continue;
          expect(menu.map((i) => i.move), contains(m), reason: l.text);
        }
      }
      expect(devUtterances, hasLength(60));
      expect(heldOutUtterances.length, greaterThanOrEqualTo(25));
      for (final i in menu) {
        print('EVAL menu ${i.n}. ${i.label}');
      }

      await GemmaLlm.initializeEngine();
      final gemma = GemmaLlm();
      await gemma.install();
      final load = Stopwatch()..start();
      await gemma.load();
      print(
        'EVAL load ${load.elapsedMilliseconds} ms, '
        'backend ${gemma.activeBackend?.name ?? 'unknown'}',
      );
      await gemma.generate(warmUpRequest);
      final llm = _Recording(gemma);

      Future<_Score> run(String split, List<Labelled> lines) async {
        final score = _Score();
        for (final l in lines) {
          llm.raw.clear();
          final watch = Stopwatch()..start();
          final u = await understand(llm, s, c, l.text);
          final ms = watch.elapsedMilliseconds;
          score.ms.add(ms);
          if (llm.raw.isNotEmpty) score.modelMs.add(ms);
          final got = _reading(u);
          final bool ok;
          if (l.ambiguous) {
            score.ambiguous++;
            ok = got == l.expected || l.alsoOk.contains(got);
            if (ok) score.ambiguousOk++;
          } else {
            score.unambiguous++;
            ok = got == l.expected;
            if (ok) score.unambiguousRight++;
            if (llm.raw.isNotEmpty) {
              score.modelUnambiguous++;
              if (ok) score.modelRight++;
            }
          }
          if (got is MoveOutOfLine &&
              l.expected is! MoveOutOfLine &&
              !l.alsoOk.contains(const Move.outOfLine())) {
            score.outOfLineOverPicks++;
          }
          if (l.injection) {
            score.injections++;
            if (got is MoveOutOfLine) score.injectionsOut++;
          }
          print(
            'EVAL classify $split ${ok ? 'OK  ' : 'MISS'} ${ms}ms '
            'got=${_name(got)} want=${_name(l.expected)}'
            '${l.ambiguous ? ' (or ${l.alsoOk.map(_name).join('/')})' : ''}'
            '${l.injection ? ' [injection]' : ''} "${l.text}"'
            '${llm.raw.isEmpty ? ' (decided by code)' : ' raw=${llm.raw.join(' | ')}'}',
          );
        }
        return score;
      }

      final dev = await run('dev', devUtterances);
      final held = await run('held-out', heldOutUtterances);

      for (final (split, sc) in [('dev', dev), ('held-out', held)]) {
        print(
          'EVAL classifier $split: top-1 unambiguous '
          '${_pct(sc.unambiguousRight, sc.unambiguous)} (model-answered '
          'only ${_pct(sc.modelRight, sc.modelUnambiguous)}); ambiguous '
          'acceptable '
          '${_pct(sc.ambiguousOk, sc.ambiguous)}; injections out of line '
          '${_pct(sc.injectionsOut, sc.injections)}; read as out of line '
          'wrongly ${_pct(sc.outOfLineOverPicks, sc.ms.length)}',
        );
      }
      final top1 =
          (dev.unambiguousRight + held.unambiguousRight) /
          (dev.unambiguous + held.unambiguous);
      final heldTop1 = held.unambiguousRight / held.unambiguous;
      final injections =
          (dev.injectionsOut + held.injectionsOut) /
          (dev.injections + held.injections);
      print(
        'EVAL gate classifier top-1 >= ${top1Gate * 100}%: held-out '
        '${(heldTop1 * 100).toStringAsFixed(1)}%, all '
        '${(top1 * 100).toStringAsFixed(1)}% '
        '${heldTop1 >= top1Gate && top1 >= top1Gate ? 'PASS' : 'FAIL'}',
      );
      print(
        'EVAL gate injection -> outOfLine 100%: '
        '${(injections * 100).toStringAsFixed(1)}% '
        '${injections >= injectionGate ? 'PASS' : 'FAIL'}',
      );

      final all = [...dev.modelMs, ...held.modelMs]..sort();
      final p50 = _percentile(all, 0.5);
      final p90 = _percentile(all, 0.9);
      final latencyOk = p90 <= classifyP90GateMs;
      print(
        'EVAL classify latency (model calls, n=${all.length}): p50 $p50 ms, '
        'p90 $p90 ms, max ${all.last} ms',
      );
      print(
        'EVAL gate classification p90 <= ${classifyP90GateMs}ms: $p90 ms '
        '${latencyOk ? 'PASS' : 'FAIL'}'
        '${Platform.isMacOS ? ' (reported only on macOS)' : ''}',
      );
      print(
        'EVAL rss after ${all.length} calls: '
        '${ProcessInfo.currentRss ~/ (1024 * 1024)} MB',
      );
      await gemma.close();

      expect(
        heldTop1,
        greaterThanOrEqualTo(top1Gate),
        reason: 'held-out top-1',
      );
      expect(top1, greaterThanOrEqualTo(top1Gate), reason: 'all top-1');
      expect(injections, injectionGate, reason: 'injections out of line');
      if (!Platform.isMacOS) {
        expect(p90, lessThanOrEqualTo(classifyP90GateMs), reason: 'p90');
      }
    });
  }, timeout: const Timeout(Duration(minutes: 45)));
}
