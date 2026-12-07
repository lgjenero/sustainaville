import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/ai/reply_stream.dart';

void main() {
  group('ReplyStreamParser', () {
    String feed(List<String> chunks) {
      final p = ReplyStreamParser();
      return chunks.map(p.add).join();
    }

    test('a fenced or prose-prefixed JSON reply is still found', () {
      expect(
        feed(['```json\n{"reply": ', '"Fine, Councillor."}\n```']),
        'Fine, Councillor.',
      );
      expect(feed(['Sure! Here it is: {"reply": "Fine."}']), 'Fine.');
    });

    test('unconstrained output with no JSON reply yields nothing to say', () {
      for (final chunks in [
        ['```\nFine, Councillor. I will back it.\n```'],
        ['Reply: Fine, Councillor. ', 'I will back it.'],
        ['reply: "Fine," she says, ', "'and that is that.'"],
        ['He said "no {reply} " and left. ', 'Then: "reply": "x"'],
      ]) {
        expect(feed(chunks), isEmpty, reason: chunks.join());
      }
    });

    test(
      'decodes the reply string as it streams, escapes split across chunks',
      () {
        expect(
          feed([
            '{"re',
            'ply": "I was',
            ' in the \\"chamber\\".',
            ' Mr. Hale ',
            'saw me.\\u00e',
            '9!", "suspicion": 3}',
          ]),
          'I was in the "chamber". Mr. Hale saw me.é!',
        );
      },
    );

    test('handles every simple escape and a backslash at a chunk edge', () {
      expect(feed(['{"reply": "a\\', 'nb\\tc\\\\d\\/e"}']), 'a\nb\tc\\d/e');
    });

    test(
      'finds the reply when it is not the first field and ignores the rest',
      () {
        expect(feed(['{"a": 1, "reply": "Hi.", "x": "not this"}']), 'Hi.');
        expect(
          feed(['{"note": "reply", "reply": "Yes."}']),
          'Yes.',
          reason: '"reply" as a value is not the key',
        );
      },
    );

    test('a raw emoji split across chunks comes out whole', () {
      const emoji = '\u{1F600}';
      final text = feed([
        '{"reply": "Me ',
        emoji.substring(0, 1),
        emoji.substring(1),
        ' too."}',
      ]);
      expect(text, 'Me $emoji too.');
    });

    test('an escaped surrogate pair split across chunks comes out whole', () {
      expect(feed(['{"reply": "\\ud83d', '\\ude00 ok"}']), '\u{1F600} ok');
    });

    test('a stream without a reply yields nothing', () {
      expect(feed(['{"suspicion": 4}']), '');
      expect(feed(['not json']), '');
    });
  });

  group('SentenceSplitter', () {
    List<String> split(List<String> parts) {
      final s = SentenceSplitter();
      return [...parts.expand(s.add), ...s.flush()];
    }

    test('a title at a chunk edge does not end the sentence', () {
      expect(split(['I saw Mr.', ' Hale go out. ', 'Then I slept.']), [
        'I saw Mr. Hale go out.',
        'Then I slept.',
      ]);
      expect(split(['I saw Mr', '. Hale go out. Then I slept.']), [
        'I saw Mr. Hale go out.',
        'Then I slept.',
      ]);
    });

    test('emits complete sentences, the last on flush', () {
      final s = SentenceSplitter();
      expect(s.add('I was in the "chamber". Mr. Hale saw'), [
        'I was in the "chamber".',
      ]);
      expect(
        s.add(' me.é!'),
        isEmpty,
        reason: 'not followed by whitespace yet',
      );
      expect(s.flush(), ['Mr. Hale saw me.é!']);
    });

    test('titles and Latin abbreviations do not end a sentence', () {
      expect(split(['Prof. Hale said so. Yes.']), [
        'Prof. Hale said so.',
        'Yes.',
      ]);
      expect(split(['I saw Mrs. Moss, e.g. at dinner. Then Dr. Hale left!']), [
        'I saw Mrs. Moss, e.g. at dinner.',
        'Then Dr. Hale left!',
      ]);
      expect(split(['She lives at No. 7 Church Lane. Truly.']), [
        'She lives at No. 7 Church Lane.',
        'Truly.',
      ]);
    });

    test('closing quotes stay with their sentence; blanks are dropped', () {
      expect(split(['"Go away!" she said. ', '  ']), [
        '"Go away!"',
        'she said.',
      ]);
      expect(split(['Really?! Yes… quite.']), ['Really?!', 'Yes… quite.']);
      expect(split(['   ']), isEmpty);
    });
  });
}
