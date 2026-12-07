import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/ai/speak_streamed.dart';

const _request = LlmRequest(system: 's', prompt: 'p', jsonSchema: {});
const _breakOff = 'I lost my thread.';

class _StreamingLlm implements StreamingLlmClient {
  _StreamingLlm(this.chunks);
  final List<String> chunks;
  final Completer<void> release = Completer<void>();
  bool holdLast = false;

  @override
  Stream<String> generateStream(LlmRequest request) async* {
    for (var i = 0; i < chunks.length; i++) {
      if (holdLast && i == chunks.length - 1) await release.future;
      yield chunks[i];
    }
  }

  @override
  Future<String> generate(LlmRequest request) async =>
      throw const LlmException('not used');
}

class _PlainLlm implements LlmClient {
  _PlainLlm(this.reply);
  final String reply;
  int calls = 0;

  @override
  Future<String> generate(LlmRequest request) async {
    calls++;
    return reply;
  }
}

void main() {
  test(
    'sentences are handed over as they complete, before the reply finishes',
    () async {
      final llm = _StreamingLlm([
        '{"reply": "I was in the chamber. ',
        'Nobody saw me.", "x": 1}',
      ])..holdLast = true;
      final spoken = <String>[];
      final result = speakStreamed(
        llm,
        _request,
        onSentence: spoken.add,
        allows: (_) => true,
        breakOffLine: _breakOff,
      );
      await pumpEventQueue();
      expect(spoken, ['I was in the chamber.']);
      llm.release.complete();
      final r = await result;
      expect(spoken, ['I was in the chamber.', 'Nobody saw me.']);
      expect(r.text, 'I was in the chamber. Nobody saw me.');
      expect(r.brokeOff, isFalse);
      expect(r.json?['x'], 1);
    },
  );

  test(
    'a sentence failing allows is never emitted and breakOffLine fires',
    () async {
      final llm = _StreamingLlm([
        '{"reply": "I was in the chamber. Oh damn it all. Check the ledger."}',
      ]);
      final spoken = <String>[];
      final r = await speakStreamed(
        llm,
        _request,
        onSentence: spoken.add,
        allows: (cumulative) => !cumulative.contains('damn'),
        breakOffLine: _breakOff,
      );
      expect(spoken, ['I was in the chamber.', _breakOff]);
      expect(r.text, 'I was in the chamber. $_breakOff');
      expect(r.brokeOff, isTrue);
      expect(r.json, isNull);
    },
  );

  test('allows sees the cumulative text of everything said so far', () async {
    final llm = _StreamingLlm(['{"reply": "One. Two. Three."}']);
    final seen = <String>[];
    await speakStreamed(
      llm,
      _request,
      onSentence: (_) {},
      allows: (c) {
        seen.add(c);
        return true;
      },
      breakOffLine: _breakOff,
    );
    expect(seen, ['One.', 'One. Two.', 'One. Two. Three.']);
  });

  test('non-streaming client yields one chunk', () async {
    final llm = _PlainLlm('{"reply": "Good evening. I saw nothing."}');
    final spoken = <String>[];
    final r = await speakStreamed(
      llm,
      _request,
      onSentence: spoken.add,
      allows: (_) => true,
      breakOffLine: _breakOff,
    );
    expect(llm.calls, 1);
    expect(spoken, ['Good evening.', 'I saw nothing.']);
    expect(r.json?['reply'], 'Good evening. I saw nothing.');
  });

  test('broken JSON after speech keeps what was said, without json', () async {
    final llm = _StreamingLlm([
      '{"reply": "I was in the chamber. And then',
      ' — oh',
    ]);
    final spoken = <String>[];
    final r = await speakStreamed(
      llm,
      _request,
      onSentence: spoken.add,
      allows: (_) => true,
      breakOffLine: _breakOff,
    );
    expect(spoken.first, 'I was in the chamber.');
    expect(r.json, isNull);
    expect(r.brokeOff, isFalse);
  });
}
