import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/dialogue/flavour.dart';
import 'package:sustainaville/dialogue/narration.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/model/career.dart';

/// Answers every request with [answer] (a function is run per request).
class _FakeLlm implements LlmClient {
  _FakeLlm(this.answer);
  final Object answer;
  final requests = <LlmRequest>[];

  @override
  Future<String> generate(LlmRequest request) async {
    requests.add(request);
    final a = answer;
    return a is Future<String> Function() ? a() : a as String;
  }
}

const _bio =
    'Thirty years on the Rivermill shop floor. Will back anything green that '
    'comes with a payslip attached, and never forgives a broken promise.';

const _steward = Archetype(
  id: 'union_steward',
  title: 'Union Steward',
  role: 'councillor',
  voiceStyle: 'blunt, warm, Northern turns of phrase',
);

const _ch = SimCharacter(
  id: 'c1',
  archetypeId: 'union_steward',
  name: 'Dennis Pyle',
  bio: _bio,
  role: 'councillor',
  price: PriceDef(kind: 'none'),
  fear: 'voters',
);

String _bioJson(String text) => jsonEncode({'bio': text});
String _newsJson(String text) => jsonEncode({'news': text});

const _template = '{name} gave {amount} to the River Trust appeal.';
const _slots = {'name': 'Victor Lamb', 'amount': r'$15k'};
const _rendered = r'Victor Lamb gave $15k to the River Trust appeal.';

void main() {
  group('revoiceBio', () {
    test('revoiced bio keeps the name and adds no new names', () async {
      const good =
          'Dennis Pyle has put thirty years into the Rivermill shop floor, '
          'and backs green only when a payslip comes with it. Break a promise '
          'to Dennis and he never forgets.';
      expect(await revoiceBio(_FakeLlm(_bioJson(good)), _ch, _steward), good);

      // A name nobody cleared: the hand-written bio stands.
      const invented =
          'Dennis Pyle drinks with Mayor Grant and backs green only for a '
          'payslip, and never forgives a broken promise.';
      expect(
        await revoiceBio(_FakeLlm(_bioJson(invented)), _ch, _steward),
        _bio,
      );
    });

    test('a revoiced bio with a new number falls back', () async {
      const counted =
          'Dennis Pyle gave 40 years to the Rivermill floor, and never '
          'forgives a broken promise.';
      expect(
        await revoiceBio(_FakeLlm(_bioJson(counted)), _ch, _steward),
        _bio,
      );
    });

    test('the bio request keeps the flaw and speaks in the voice', () {
      final r = buildBioRequest(_ch, _steward);
      expect(r.temperature, 0.8);
      expect(r.maxOutputTokens, 80);
      expect(
        r.system,
        contains('keep every weakness or flaw the original mentions'),
      );
      expect(r.system, contains('third person'));
      expect(r.system, contains('present tense'));
      expect(r.system, contains('British English'));
      expect(r.prompt, contains(_steward.voiceStyle));
      expect(r.prompt, contains(_bio));
      expect(r.prompt, contains('Dennis Pyle'));
    });
  });

  group('rewordNews', () {
    test('news rewording keeps slot values', () async {
      const reworded =
          r'The River Trust appeal is $15k richer, from Victor Lamb.';
      final llm = _FakeLlm(_newsJson(reworded));
      expect(await rewordNews(llm, _template, _slots), reworded);
      expect(llm.requests.single.prompt, contains(_rendered));
      expect(llm.requests.single.prompt, contains('Victor Lamb'));
    });

    test('news rewording that drops a slot value falls back', () async {
      const dropped = 'Victor Lamb has given money to the River Trust appeal.';
      expect(
        await rewordNews(_FakeLlm(_newsJson(dropped)), _template, _slots),
        _rendered,
      );
    });

    test(
      'news rewording that adds a digit, name or number falls back',
      () async {
        for (final bad in [
          r'Victor Lamb gave $15k to the River Trust appeal, 3 times over.',
          r'Victor Lamb and Mayor Grant gave $15k to the River Trust appeal.',
          r'Victor Lamb gave $15k to the River Trust appeal, twenty years on.',
        ]) {
          expect(
            await rewordNews(_FakeLlm(_newsJson(bad)), _template, _slots),
            _rendered,
            reason: bad,
          );
        }
      },
    );

    test('news with no money in it may not gain money talk', () async {
      expect(
        await rewordNews(
          _FakeLlm(_newsJson('Groceries cost more, and money is tight.')),
          'Groceries cost more again.',
          const {},
        ),
        'Groceries cost more again.',
      );
    });
  });

  test('flavour failure leaves hand-written text', () async {
    final broken = _FakeLlm(() async => throw const LlmException('engine'));
    expect(await revoiceBio(broken, _ch, _steward), _bio);
    expect(await rewordNews(broken, _template, _slots), _rendered);

    final unparsable = _FakeLlm('not json');
    expect(await revoiceBio(unparsable, _ch, _steward), _bio);
    expect(await rewordNews(unparsable, _template, _slots), _rendered);

    // Past the budget: the hand-written text, and the call is dropped.
    final hanging = _FakeLlm(() => Completer<String>().future);
    const budget = Duration(milliseconds: 20);
    expect(await revoiceBio(hanging, _ch, _steward, budget: budget), _bio);
    expect(
      await rewordNews(hanging, _template, _slots, budget: budget),
      _rendered,
    );
  });

  test('a flavour call has a 10 second budget', () {
    expect(flavourBudget, const Duration(seconds: 10));
  });
}
