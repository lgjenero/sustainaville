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
  voice: 'm',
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
      expect(
        r.system,
        contains(
          'Present tense for who they are, past tense for what they did.',
        ),
      );
      expect(
        r.system,
        contains(
          'Add no traits, opinions or descriptions the original does not '
          'state.',
        ),
      );
      expect(r.system, contains('Keep every number and place.'));
      expect(r.system, contains('British English'));
      expect(r.system, contains('Example'));
      expect(r.prompt, contains('he/him'));
      expect(
        buildBioRequest(_ch.copyWith(voice: 'f'), _steward).prompt,
        contains('she/her'),
      );
      expect(
        buildBioRequest(_ch.copyWith(voice: null), _steward).prompt,
        contains('they/them'),
      );
      expect(r.prompt, contains(_steward.voiceStyle));
      expect(r.prompt, contains(_bio));
      expect(r.prompt, contains('Dennis Pyle'));
    });
  });

  group('the bio guard', () {
    Future<String> revoice(String text, {SimCharacter ch = _ch}) =>
        revoiceBio(_FakeLlm(_bioJson(text)), ch, _steward);

    test('a bio with the wrong pronoun set falls back', () async {
      const his =
          'Dennis Pyle gave thirty years to the Rivermill floor, and he '
          'never forgives a broken promise.';
      const hers =
          'Dennis Pyle gave thirty years to the Rivermill floor, and she '
          'never forgives a broken promise.';
      const theirs =
          'Dennis Pyle gave thirty years to the Rivermill floor, and they '
          'never forgive a broken promise.';
      final f = _ch.copyWith(voice: 'f');
      final none = _ch.copyWith(voice: null);
      final fBio = f.bio;

      expect(await revoice(his), his);
      expect(await revoice(hers), _bio);
      expect(await revoice(hers, ch: f), hers);
      expect(await revoice(his, ch: f), fBio);
      expect(await revoice(theirs, ch: none), theirs);
      expect(await revoice(his, ch: none), _bio);
      expect(await revoice(hers, ch: none), _bio);

      // Gendered nouns count too.
      const bloke =
          'Dennis Pyle is a bloke with thirty years on the Rivermill floor '
          'who never forgives a broken promise.';
      const lass =
          'Dennis Pyle is a lass with thirty years on the Rivermill floor '
          'who never forgives a broken promise.';
      expect(await revoice(bloke, ch: f), _bio);
      expect(await revoice(lass), _bio);
      expect(await revoice(bloke, ch: none), _bio);
    });

    test('a first-person bio falls back', () async {
      for (final bad in [
        'I gave thirty years to the Rivermill floor, and never forgive a '
            'broken promise.',
        'Thirty years on the Rivermill floor taught us never to forgive a '
            'broken promise.',
        'Dennis Pyle gave thirty years to my Rivermill floor and never '
            'forgives a broken promise.',
      ]) {
        expect(await revoice(bad), _bio, reason: bad);
      }
    });

    test('a bio that drops a number falls back', () async {
      const leaflet = Archetype(
        id: 'green_purist',
        title: 'Green Purist',
        role: 'councillor',
        voiceStyle: 'earnest and clipped',
      );
      final ch = _ch.copyWith(
        bio: "Ran on a one-word leaflet: 'River.' Won by eleven votes.",
      );
      Future<String> say(String t) =>
          revoiceBio(_FakeLlm(_bioJson(t)), ch, leaflet);

      expect(
        await say("Dennis Pyle ran on one word, 'River.' He won by eleven."),
        "Dennis Pyle ran on one word, 'River.' He won by eleven.",
      );
      expect(
        await say("Dennis Pyle ran on one word, 'River.' He won by 11."),
        "Dennis Pyle ran on one word, 'River.' He won by 11.",
      );
      expect(
        await say("Dennis Pyle ran on one word, 'River.' And he won."),
        ch.bio,
      );
    });

    test('a bio over half as long again as the original falls back', () async {
      const long =
          'Dennis Pyle gave thirty years to the Rivermill shop floor, and he '
          'backs anything green that comes with a payslip attached, and he '
          'never, ever forgives a broken promise, whoever made it and '
          'whatever anyone says.';
      expect(long.length, greaterThan(_bio.length * 1.5));
      expect(long.length, lessThan(240));
      expect(await revoice(long), _bio);
    });

    test('a truncated bio falls back', () async {
      // Cut off at the token limit: no closing brace, or a sentence that
      // never ends.
      expect(
        await revoiceBio(
          _FakeLlm('{"bio": "Dennis Pyle gave thirty years to the'),
          _ch,
          _steward,
        ),
        _bio,
      );
      expect(
        await revoice(
          'Dennis Pyle gave thirty years to the Rivermill floor and never',
        ),
        _bio,
      );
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
