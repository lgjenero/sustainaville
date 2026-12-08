import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/validate.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/codex.dart';
import 'package:sustainaville/sim/rules/ending.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import 'fixture.dart';

void main() {
  final base = loadFixturePack();

  test('an entry with a trigger clause unlocks only on that clause', () {
    final clauses = [
      for (final c in base.clauses)
        if (!c.isRider) c.id,
    ];
    final target = clauses[0];
    final other = clauses[1];
    final pack = base.copyWith(
      codex: [
        const CodexEntry(
          id: 'repeal',
          title: 'Repeal',
          body: 'Body.',
          sources: ['https://a.example', 'https://b.example'],
          trigger: 'clauseCut',
        ).copyWith(triggerClauseId: target),
        const CodexEntry(
          id: 'any_cut',
          title: 'Any cut',
          body: 'Body.',
          sources: ['https://a.example', 'https://b.example'],
          trigger: 'clauseCut',
        ),
      ],
    );
    final s = generateCareer(content: pack, seed: 1);
    CareerState cut(String clauseId) => s.copyWith(
      log: [
        LogEntry(
          kind: LogKind.clauseCut,
          week: 1,
          data: {'clauseId': clauseId},
        ),
      ],
    );

    expect(unlockCodex(cut(other), pack), ['any_cut']);
    expect(unlockCodex(cut(target), pack), ['repeal', 'any_cut']);
    expect(unlockCodex(s.copyWith(log: const []), pack), isEmpty);
  });

  const entry = CodexEntry(
    id: 'x',
    title: 'X',
    body: 'Body.',
    sources: ['https://a.example', 'http://b.example'],
    trigger: 'clauseCut',
  );
  final s = generateCareer(content: base, seed: 1);
  CareerState logged(LogKind kind, int tier) => s.copyWith(
    log: [LogEntry(kind: kind, week: 1, tier: tier)],
  );

  test('an entry with a trigger tier unlocks only from that tier', () {
    final pack = base.copyWith(
      codex: [
        entry.copyWith(id: 'tier2', triggerTier: 2),
        entry.copyWith(id: 'any'),
      ],
    );
    expect(unlockCodex(logged(LogKind.clauseCut, 1), pack), ['any']);
    expect(unlockCodex(logged(LogKind.clauseCut, 2), pack), ['tier2', 'any']);
    expect(unlockCodex(logged(LogKind.clauseCut, 3), pack), ['any']);
  });

  test('an ending trigger unlocks only with that ending title', () {
    final pack = base.copyWith(
      codex: [
        entry.copyWith(id: 'saint', trigger: 'ending:saint'),
        entry.copyWith(id: 'fixer', trigger: 'ending:fixer'),
      ],
    );
    final quiet = s.copyWith(log: const []);
    expect(unlockCodex(quiet, pack), isEmpty);
    expect(unlockCodex(quiet, pack, title: EndingTitle.saint), ['saint']);
    expect(unlockCodex(quiet, pack, title: EndingTitle.fixer), ['fixer']);
    expect(unlockCodex(quiet, pack, title: EndingTitle.votedOut), isEmpty);
    // An ending trigger is not a log kind: a log entry never unlocks it.
    expect(unlockCodex(logged(LogKind.disgraced, 1), pack), isEmpty);
  });

  group('the validator', () {
    List<String> problems(CodexEntry e) =>
        validateContent(base.copyWith(codex: [e]));

    test('accepts the fixture pack and a good entry', () {
      expect(validateContent(base), isEmpty);
      expect(problems(entry), isEmpty);
      expect(problems(entry.copyWith(triggerTier: 1)), isEmpty);
      expect(problems(entry.copyWith(triggerTier: 3)), isEmpty);
      expect(problems(entry.copyWith(trigger: 'ending:kingmaker')), isEmpty);
    });

    test('rejects a trigger tier outside 1..3', () {
      for (final tier in [0, 4]) {
        expect(
          problems(entry.copyWith(triggerTier: tier)).join('\n'),
          contains('trigger tier $tier'),
        );
      }
    });

    test('rejects an unknown ending title', () {
      expect(
        problems(entry.copyWith(trigger: 'ending:champion')).join('\n'),
        contains('unknown trigger "ending:champion"'),
      );
      expect(
        problems(entry.copyWith(trigger: 'ending:')).join('\n'),
        contains('unknown trigger'),
      );
    });

    test('needs at least 2 sources, each an http(s) URL', () {
      expect(
        problems(entry.copyWith(sources: ['https://a.example'])).join('\n'),
        contains('needs at least 2 sources'),
      );
      for (final bad in [
        'IPCC AR6 WGIII',
        'ftp://a.example/x',
        'Title — https://a.example',
        'https://',
      ]) {
        expect(
          problems(entry.copyWith(sources: ['https://a.example', bad]))
              .join('\n'),
          contains('is not an http(s) URL'),
          reason: bad,
        );
      }
    });
  });

  test('every log kind is a trigger and has a hint', () {
    expect(logKindNames, [for (final k in LogKind.values) k.name]);
    expect(codexTriggerHints.keys.toSet(), logKindNames.toSet());
    for (final h in codexTriggerHints.values) {
      expect(h, isNotEmpty);
      expect(h, isNot(matches(RegExp(r'\d'))), reason: h);
      expect(h.toLowerCase(), isNot(contains('tier')), reason: h);
    }
  });
}
