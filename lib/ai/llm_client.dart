/// The seam between game logic and the language model.
///
/// Game logic only sees [LlmClient], so it runs
/// against the on-device Gemma model in the app and against scripted fakes in
/// unit tests.
library;

import 'dart:convert';
import 'dart:developer';

import 'package:sustainaville/ai/json_repair.dart';

class LlmRequest {
  final String system;
  final String prompt;

  /// JSON Schema the reply must match. Engines that can constrain decoding
  /// enforce it; the prompt also states it so unconstrained engines follow.
  final Map<String, Object?> jsonSchema;
  final double temperature;
  final int maxOutputTokens;
  final int seed;

  const LlmRequest({
    required this.system,
    required this.prompt,
    required this.jsonSchema,
    this.temperature = 0.8,
    this.maxOutputTokens = 512,
    this.seed = 1,
  });

  LlmRequest withSeed(int seed) => LlmRequest(
    system: system,
    prompt: prompt,
    jsonSchema: jsonSchema,
    temperature: temperature,
    maxOutputTokens: maxOutputTokens,
    seed: seed,
  );
}

abstract interface class LlmClient {
  /// Returns the model's raw reply text.
  Future<String> generate(LlmRequest request);
}

/// A client that can also hand over its reply as it is written.
abstract interface class StreamingLlmClient implements LlmClient {
  /// The model's raw reply text, in chunks as they are generated.
  Stream<String> generateStream(LlmRequest request);
}

/// [client]'s reply as a stream: chunks as generated when it can stream,
/// otherwise the whole reply as one chunk.
Stream<String> streamReply(LlmClient client, LlmRequest request) =>
    client is StreamingLlmClient
    ? client.generateStream(request)
    : Stream.fromFuture(client.generate(request));

class LlmException implements Exception {
  final String message;
  const LlmException(this.message);

  @override
  String toString() => 'LlmException: $message';
}

/// Runs [request] until the reply parses as a JSON object that [accept]
/// approves, retrying with a new seed. Returns null when every attempt fails
/// — callers fall back to deterministic content, so a game always starts.
Future<Map<String, dynamic>?> generateJson(
  LlmClient client,
  LlmRequest request, {
  bool Function(Map<String, dynamic> json)? accept,
  int attempts = 3,
  bool Function()? isCancelled,
}) async {
  for (var attempt = 0; attempt < attempts; attempt++) {
    if (isCancelled?.call() == true) return null;
    final String text;
    try {
      text = await client.generate(
        request.withSeed(request.seed + attempt * 7919),
      );
    } on Object catch (e) {
      log('LLM call failed (attempt ${attempt + 1}): ${e.runtimeType}');
      continue;
    }
    final json = extractJsonObject(text);
    if (json == null) {
      log('LLM reply was not a JSON object (attempt ${attempt + 1})');
      continue;
    }
    if (accept != null && !accept(json)) {
      log('LLM reply rejected by validation (attempt ${attempt + 1})');
      continue;
    }
    return json;
  }
  return null;
}

/// Pulls the first JSON object out of a model reply, tolerating code fences,
/// leading chatter and the common small-model JSON mistakes.
Map<String, dynamic>? extractJsonObject(String text) {
  var body = text.trim();
  final start = body.indexOf('{');
  final end = body.lastIndexOf('}');
  if (start < 0 || end <= start) return null;
  body = body.substring(start, end + 1);

  for (final candidate in [
    body,
    fixJsonQuotesNew(fixJsonLists(sanitiseAiJsonText(body))),
  ]) {
    try {
      final decoded = jsonDecode(candidate);
      if (decoded is Map<String, dynamic>) return decoded;
    } on FormatException {
      continue;
    }
  }
  return null;
}

/// Schema helpers (the JSON Schema subset flutter_edge_ai constrains).
Map<String, Object?> objectSchema(
  Map<String, Map<String, Object?>> properties,
) => {
  'type': 'object',
  'properties': properties,
  'required': properties.keys.toList(),
  'additionalProperties': false,
};

Map<String, Object?> stringSchema({int maxLength = 600, String? description}) =>
    {
      'type': 'string',
      'minLength': 1,
      'maxLength': maxLength,
      'description': ?description,
    };

/// Renders [schema] as a short, readable field list for the prompt.
String describeSchema(Map<String, Object?> schema) {
  final properties = schema['properties'] as Map<String, Object?>? ?? const {};
  final buffer = StringBuffer('{\n');
  properties.forEach((name, value) {
    final field = value as Map<String, Object?>;
    final type = field['enum'] != null
        ? 'one of ${jsonEncode(field['enum'])}'
        : field['type'];
    final description = field['description'];
    buffer.writeln(
      '  "$name": $type${description != null ? ' — $description' : ''}',
    );
  });
  buffer.write('}');
  return buffer.toString();
}
