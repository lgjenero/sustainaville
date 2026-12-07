/// One player turn in a meeting: the player's words or chip become a move,
/// the sim resolves it, and the character's reply is written, streamed and
/// stored beside the save. The sim never sees the AI's words.
library;

import 'dart:async';

import '../ai/llm_client.dart';
import '../dialogue/classifier.dart';
import '../dialogue/move_menu.dart';
import '../dialogue/reply_facts.dart';
import '../dialogue/reply_prompt.dart';
import '../sim/content/content.dart';
import '../sim/model/action.dart';
import '../sim/model/career.dart';
import '../sim/model/move.dart';
import '../sim/rules/meeting.dart';
import 'ai_status.dart';
import 'dialogue_store.dart';
import 'providers.dart';

/// What a spoken or typed turn came to.
class TurnOutcome {
  const TurnOutcome({
    this.understood,
    this.suggestions = const [],
    this.distress = false,
    this.line,
  });

  /// The move made, or null when nothing was dispatched.
  final Move? understood;

  /// "Did you mean…?" moves when nothing was dispatched.
  final List<Move> suggestions;

  /// The player's words suggested distress: show the help text.
  final bool distress;

  /// The character's line for the exchange: the AI's when it finished, else
  /// the hand-written one. Null when nothing was dispatched.
  final String? line;
}

/// Runs meeting turns against the career. One reply is in flight at a time:
/// a new turn, or [cancel], stops the previous one.
class MeetingTurn {
  MeetingTurn({
    required this.llm,
    required this.content,
    required this.career,
    required this.dialogue,
    required this.aiStatus,
  });

  final LlmClient llm;
  final ContentPack content;
  final CareerNotifier career;
  final DialogueNotifier dialogue;
  final AiStatus Function() aiStatus;

  final _sentences = StreamController<String>.broadcast();
  _Cancellation? _inFlight;

  /// Each line as it may be said and shown: accepted reply sentences as they
  /// stream, or the hand-written line whole.
  Stream<String> get sentences => _sentences.stream;

  /// The player's own words: classified, checked against the current state,
  /// dispatched, replied to. Unclear words and distress dispatch nothing.
  Future<TurnOutcome> say(String utterance) async {
    if (aiStatus() != AiStatus.ready) throw StateError('AI not ready');
    final token = _begin();
    final current = await career.loaded;
    if (current == null || current.meeting == null) {
      throw StateError('No open meeting');
    }
    final Move move;
    switch (await understand(llm, current, content, utterance)) {
      case Unclear(:final suggestions, :final distress):
        return TurnOutcome(suggestions: suggestions, distress: distress);
      case OutOfLineSpeech():
        move = const Move.outOfLine();
      case Understood(move: final m):
        move = m;
    }
    // The state may have moved on while the model was classifying.
    final result = await career.dispatchWithResult(
      PlayerAction.move(move),
      precondition: (s) =>
          s.meeting != null && legalMoves(s, content).contains(move),
    );
    if (result == null) {
      final now = await career.loaded;
      return TurnOutcome(
        suggestions: now?.meeting == null
            ? const []
            : [
                for (final item in buildMoveMenu(
                  now!,
                  content,
                ).take(maxSuggestions))
                  item.move,
              ],
      );
    }
    final line = await _reply(
      result.$1,
      result.$2,
      token,
      utterance: utterance.trim(),
    );
    return TurnOutcome(understood: move, line: line);
  }

  /// A chip: dispatched as is, then replied to like [say]. With the model
  /// not ready, the hand-written line is said.
  Future<void> chip(Move m) async {
    final token = _begin();
    final (before, after) = (await career.dispatchWithResult(
      PlayerAction.move(m),
    ))!;
    await _reply(before, after, token);
  }

  /// Cancels the turn in flight and starts a new one.
  _Cancellation _begin() {
    cancel();
    return _inFlight = _Cancellation();
  }

  /// Stops the reply in flight; nothing is stored for it. A move already
  /// classified is still dispatched, with its hand-written line.
  void cancel() {
    _inFlight?.cancel();
    _inFlight = null;
  }

  void dispose() {
    cancel();
    _sentences.close();
  }

  /// Says and stores the line for the first exchange [after] gained over
  /// [before]; a closing line after it stays hand-written. Returns the line
  /// to show, or null when the move produced no exchange.
  Future<String?> _reply(
    CareerState before,
    CareerState after,
    _Cancellation token, {
    String? utterance,
  }) async {
    final open = before.meeting!;
    final earlier = open.transcript;
    // A move that ends the meeting leaves its transcript in lastMeeting.
    final meeting = after.meeting ?? after.lastMeeting;
    if (meeting == null ||
        meeting.characterId != open.characterId ||
        meeting.transcript.length <= earlier.length) {
      return null;
    }
    final index = earlier.length;
    final ex = meeting.transcript[index];
    final key = exchangeKey(before.week, open.characterId, index);

    if (token.cancelled) return ex.line;
    if (aiStatus() != AiStatus.ready) {
      _emit(ex.line);
      return ex.line;
    }
    final line = await writeReply(
      _CancellableLlm(llm, token),
      buildReplyFacts(before, after, content, ex),
      earlier,
      onSentence: (s) {
        if (!token.cancelled) _emit(s);
      },
    );
    if (token.cancelled) return ex.line;
    if (identical(_inFlight, token)) _inFlight = null;
    await dialogue.put({
      key: line,
      playerWordsKey(key): ?utterance,
    }, seed: before.seed);
    return line;
  }

  void _emit(String line) {
    if (!_sentences.isClosed) _sentences.add(line);
  }
}

class _Cancellation {
  bool cancelled = false;
  final _onCancel = <void Function()>[];

  void cancel() {
    if (cancelled) return;
    cancelled = true;
    for (final f in _onCancel) {
      f();
    }
    _onCancel.clear();
  }
}

/// [inner], cut off when [token] is cancelled: a streaming reply's
/// subscription is cancelled (closing the model's session) and the stream
/// ends at once.
class _CancellableLlm implements StreamingLlmClient {
  _CancellableLlm(this.inner, this.token);
  final LlmClient inner;
  final _Cancellation token;

  @override
  Future<String> generate(LlmRequest request) {
    if (token.cancelled) throw const LlmException('cancelled');
    return inner.generate(request);
  }

  @override
  Stream<String> generateStream(LlmRequest request) {
    late final StreamController<String> out;
    StreamSubscription<String>? sub;
    void stop() {
      sub?.cancel();
      if (!out.isClosed) out.close();
    }

    out = StreamController<String>(
      onListen: () {
        if (token.cancelled) return stop();
        sub = streamReply(inner, request).listen(
          out.add,
          onError: out.addError,
          onDone: () {
            if (!out.isClosed) out.close();
          },
        );
        token._onCancel.add(stop);
      },
      onPause: () => sub?.pause(),
      onResume: () => sub?.resume(),
      onCancel: () => sub?.cancel(),
    );
    return out.stream;
  }
}
