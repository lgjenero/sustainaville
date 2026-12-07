import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/ai/llm_client.dart';

class _ScriptedLlm implements LlmClient {
  _ScriptedLlm(this.replies);
  final List<Object> replies; // String reply, or an Exception to throw
  final List<LlmRequest> requests = [];

  @override
  Future<String> generate(LlmRequest request) async {
    requests.add(request);
    final next = replies[requests.length - 1];
    if (next is Exception) throw next;
    return next as String;
  }
}

const _request = LlmRequest(system: 's', prompt: 'p', jsonSchema: {}, seed: 5);

void main() {
  group('extractJsonObject', () {
    test('reads an object out of code fences and chatter', () {
      expect(extractJsonObject('Sure!\n```json\n{"a": 1}\n```'), {'a': 1});
    });

    test('returns null when there is no object', () {
      expect(extractJsonObject('no braces here'), isNull);
      expect(extractJsonObject('} backwards {'), isNull);
    });

    test('repairs an unescaped inner quote that jsonDecode rejects', () {
      const raw =
          '{"mood": "calm", "reply": "He said "stop" twice.", "n": "1"}';
      expect(() => jsonDecode(raw), throwsFormatException);
      final json = extractJsonObject(raw);
      expect(json, isNotNull);
      expect(json!['mood'], 'calm');
      expect(json['reply'], isA<String>());
      expect(json['n'], '1');
    });

    test('repairs a list missing its closing bracket', () {
      const raw = '{"mood": "calm", "names": ["a", "b", "n": "1"}';
      expect(() => jsonDecode(raw), throwsFormatException);
      expect(extractJsonObject(raw), {
        'mood': 'calm',
        'names': ['a', 'b'],
        'n': '1',
      });
    });

    test('repairs a list missing its opening bracket', () {
      const raw = '{"mood": "calm", "names": "a", "b"], "n": "1"}';
      expect(() => jsonDecode(raw), throwsFormatException);
      expect(extractJsonObject(raw), {
        'mood': 'calm',
        'names': ['a', 'b'],
        'n': '1',
      });
    });
  });

  group('generateJson', () {
    test('retries with a new seed until the reply parses', () async {
      final llm = _ScriptedLlm(['garbage', '{"ok": true}']);
      final json = await generateJson(llm, _request);
      expect(json, {'ok': true});
      expect(llm.requests.map((r) => r.seed), [5, 5 + 7919]);
    });

    test('a throwing call counts as a failed attempt', () async {
      final llm = _ScriptedLlm([const LlmException('boom'), '{"ok": 1}']);
      expect(await generateJson(llm, _request), {'ok': 1});
    });

    test('accept can reject replies; null after every attempt fails', () async {
      final llm = _ScriptedLlm(['{"n": 1}', '{"n": 2}']);
      final json = await generateJson(
        llm,
        _request,
        attempts: 2,
        accept: (j) => j['n'] == 3,
      );
      expect(json, isNull);
      expect(llm.requests, hasLength(2));
    });

    test('isCancelled stops before calling the model', () async {
      final llm = _ScriptedLlm(['{"a": 1}']);
      expect(
        await generateJson(llm, _request, isCancelled: () => true),
        isNull,
      );
      expect(llm.requests, isEmpty);
    });
  });

  group('streamReply', () {
    test(
      'a non-streaming client yields its whole reply as one chunk',
      () async {
        final llm = _ScriptedLlm(['hello']);
        expect(await streamReply(llm, _request).toList(), ['hello']);
      },
    );
  });

  group('schema helpers', () {
    test('objectSchema requires every property', () {
      final schema = objectSchema({
        'reply': stringSchema(description: 'what is said'),
      });
      expect(schema['required'], ['reply']);
      expect(schema['additionalProperties'], false);
      expect(
        describeSchema(schema),
        contains('"reply": string — what is said'),
      );
    });
  });
}
