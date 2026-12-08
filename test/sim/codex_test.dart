import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/codex.dart';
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
}
