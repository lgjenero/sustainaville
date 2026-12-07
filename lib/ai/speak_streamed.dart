import 'dart:developer';

import 'package:sustainaville/ai/llm_client.dart';
import 'package:sustainaville/ai/reply_stream.dart';

/// What a streamed reply came to.
class SpokenReply {
  const SpokenReply({required this.text, required this.brokeOff, this.json});

  /// Everything handed to `onSentence`, joined (with the break-off line).
  final String text;

  /// A sentence failed the check: the speaker broke off with the break-off
  /// line.
  final bool brokeOff;

  /// The whole reply as JSON, when it parsed and had a non-empty "reply".
  final Map<String, dynamic>? json;
}

/// Streams [request]'s `"reply"` sentence by sentence: each one goes to
/// [onSentence] only once [allows] passes everything said so far. A failing
/// sentence is never handed over: the speaker breaks off with [breakOffLine]
/// and the stream is abandoned.
Future<SpokenReply> speakStreamed(
  LlmClient llm,
  LlmRequest request, {
  required void Function(String sentence) onSentence,
  required bool Function(String cumulative) allows,
  required String breakOffLine,
}) async {
  final spoken = <String>[];
  bool speak(String sentence) {
    if (!allows([...spoken, sentence].join(' '))) return false;
    spoken.add(sentence);
    onSentence(sentence);
    return true;
  }

  SpokenReply brokeOff() {
    onSentence(breakOffLine);
    return SpokenReply(
      text: [...spoken, breakOffLine].join(' '),
      brokeOff: true,
    );
  }

  final parser = ReplyStreamParser();
  final splitter = SentenceSplitter();
  final raw = StringBuffer();
  try {
    await for (final chunk in streamReply(llm, request)) {
      raw.write(chunk);
      for (final sentence in splitter.add(parser.add(chunk))) {
        if (!speak(sentence)) return brokeOff();
      }
    }
  } on Object catch (e, s) {
    log('Streaming reply failed', error: e, stackTrace: s);
  }
  for (final sentence in splitter.flush()) {
    if (!speak(sentence)) return brokeOff();
  }
  final json = extractJsonObject(raw.toString());
  final reply = json?['reply'];
  return SpokenReply(
    text: spoken.join(' '),
    brokeOff: false,
    json: reply is String && reply.trim().isNotEmpty ? json : null,
  );
}
