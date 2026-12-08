import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dialogue/debate_menu.dart';
import '../../game/ai_status.dart';
import '../../game/meeting_turn.dart';
import '../../game/providers.dart';
import '../../listen/hotwords.dart';
import '../../listen/listen_provider.dart';
import '../../sim/content/content.dart';
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import '../../sim/rng.dart';
import '../../sim/rules/debate.dart';
import '../../sim/rules/lines.dart';
import 'greybox.dart';
import 'meeting_view.dart' show HelpNotice, MicButton;

/// One hand-written debate line ([key], one of `debateKeys`) in its
/// speaker's words: the moderator's or the rival's. The pick is fixed by
/// the career's seed and [salt], so a line reads the same on every build.
String debateLine(
  CareerState s,
  ContentPack c,
  String key, {
  required int salt,
  String? question,
}) {
  final id = debateSpeaker(s, key);
  final speaker = id == null
      ? null
      : s.characters.where((x) => x.id == id).firstOrNull;
  return renderLine(c.lines, speaker?.archetypeId ?? '', key, {
    'name': ?speaker?.name,
    'question': ?question,
  }, SimRng(s.seed ^ (salt * 0x9E3779B1)));
}

/// Who says [key], for the transcript: the moderator or the rival.
String debateSpeakerName(CareerState s, String key) {
  final id = debateSpeaker(s, key);
  return s.characters.where((x) => x.id == id).firstOrNull?.name ??
      'The moderator';
}

/// "The room: +8" for a debate answer's effect on the audience.
String debateResultText(int delta) => 'The room: ${signed(delta)}';

/// The audience meter, -100..100, in words and as a bar.
class AudienceMeter extends StatelessWidget {
  const AudienceMeter({required this.meter, super.key});
  final int meter;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text('Audience: ${signed(meter)}'),
      const SizedBox(height: 4),
      LinearProgressIndicator(value: (meter + 100) / 200),
    ],
  );
}

/// The answers given so far: each question, the answer, the moderator's
/// verdict, the rival's line and the room's reaction.
class DebateTranscript extends StatelessWidget {
  const DebateTranscript({
    required this.state,
    required this.content,
    super.key,
  });

  final CareerState state;
  final ContentPack content;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final c = content;
    final d = s.debate;
    if (d == null) return const SizedBox.shrink();
    final small = Theme.of(context).textTheme.bodySmall;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, t) in d.turns.indexed)
          Section(
            title: 'Question ${i + 1}',
            children: [
              Text(c.debate.firstWhere((q) => q.id == t.questionId).text),
              Text('You: ${debateMoveLabel(t.move)}'),
              Text(debateSpeakerName(s, t.outcomeKey), style: small),
              Text(debateLine(s, c, t.outcomeKey, salt: 2 * i + 1)),
              Text(debateSpeakerName(s, rivalDebateKey(t.move)), style: small),
              Text(debateLine(s, c, rivalDebateKey(t.move), salt: 2 * i + 2)),
              Text(
                debateResultText(t.delta),
                key: ValueKey('debate-result-$i'),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
      ],
    );
  }
}

/// The tier-3 debate against the rival: the moderator's question, five
/// answer chips and, with the model ready, a text field and a mic; the
/// audience meter and the result of each answer.
class DebateView extends ConsumerStatefulWidget {
  const DebateView({
    required this.state,
    required this.content,
    required this.actions,
    required this.onAction,
    super.key,
  });

  final CareerState state;
  final ContentPack content;
  final List<PlayerAction> actions;
  final ValueChanged<PlayerAction> onAction;

  @override
  ConsumerState<DebateView> createState() => _DebateViewState();
}

class _DebateViewState extends ConsumerState<DebateView> {
  final _text = TextEditingController();
  late final Listen _listen;
  MeetingTurn? _turn;
  bool _inFlight = false;
  bool _holding = false;
  bool _distress = false;

  @override
  void initState() {
    super.initState();
    _listen = ref.read(listenProvider.notifier);
    // The player may talk here: load the recogniser now if it may load
    // without asking (see Listen.prepare).
    unawaited(_listen.prepare());
    ref.listenManual(meetingTurnProvider, (_, next) {
      final turn = next.value;
      if (turn == null || identical(turn, _turn)) return;
      if (mounted) {
        setState(() => _turn = turn);
      } else {
        _turn = turn;
      }
    }, fireImmediately: true);
  }

  @override
  void dispose() {
    if (_holding) unawaited(_listen.cancel());
    _turn?.cancel();
    _text.dispose();
    super.dispose();
  }

  void _notice(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  /// The player's own words: heard as one of the five answers and
  /// dispatched, or nothing at all ("didn't catch that"; never a penalty).
  Future<void> _send() async {
    final words = _text.text.trim();
    final turn = _turn;
    if (words.isEmpty || turn == null || _inFlight) return;
    setState(() {
      _inFlight = true;
      _distress = false;
    });
    try {
      final heard = await turn.debate(words);
      if (!mounted) return;
      if (heard.move != null) {
        _text.clear();
      } else if (heard.distress) {
        setState(() => _distress = true);
      } else {
        _notice("Didn't catch that. Try again, or pick an answer.");
      }
    } catch (e, s) {
      log('Debate turn failed', error: e, stackTrace: s, name: 'DebateView');
      _notice("That didn't go through. Try again, or pick an answer.");
    } finally {
      if (mounted) setState(() => _inFlight = false);
    }
  }

  Future<void> _micDown() async {
    if (_holding || ref.read(listenProvider).listening) return;
    final draft = _text.text;
    _turn?.cancel();
    setState(() => _holding = true);
    final words = await _listen.listen(
      hotwordsFor(widget.state, widget.content),
    );
    if (!mounted) return;
    setState(() => _holding = false);
    if (words != null) {
      _text.text = words;
      return;
    }
    _text.text = draft;
    if (_listen.lastEnd == ListenEnd.nothingHeard) {
      _notice("Didn't catch that");
    }
  }

  void _micUp() {
    if (_holding) unawaited(_listen.stop());
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.state;
    final c = widget.content;
    final d = s.debate!;
    final tt = Theme.of(context).textTheme;
    final answers = widget.actions.whereType<DebateAnswer>().toList();
    final open = d.index < d.questionIds.length;
    final question = open
        ? c.debate.firstWhere((q) => q.id == d.questionIds[d.index])
        : null;
    // MeetingTurn.debate needs the model: without it, chips only.
    final canTalk =
        open && _turn != null && ref.watch(aiStatusProvider) == AiStatus.ready;
    final listen = ref.watch(listenProvider);
    final profile = ref.watch(profileProvider).value;
    final canListen =
        canTalk &&
        profile != null &&
        profile.micOn &&
        !profile.micDenied &&
        !listen.denied &&
        !listen.unavailable;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('The debate', style: tt.headlineSmall),
          Text(
            'You against ${character(s, s.rivalId).name}, before the '
            'election. Each answer moves the room.',
          ),
          const SizedBox(height: 8),
          AudienceMeter(meter: d.meter),
          DebateTranscript(state: s, content: c),
          if (question != null)
            Section(
              title: 'Question ${d.index + 1} of ${d.questionIds.length}',
              children: [
                Text(
                  debateSpeakerName(s, 'debate_question'),
                  style: tt.bodySmall,
                ),
                Text(
                  debateLine(
                    s,
                    c,
                    'debate_question',
                    salt: 1000 + d.index,
                    question: question.text,
                  ),
                ),
              ],
            ),
          if (_distress) const HelpNotice(),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final a in answers)
                ActionChip(
                  label: Text(debateMoveLabel(a.move)),
                  onPressed: _inFlight ? null : () => widget.onAction(a),
                ),
            ],
          ),
          if (canTalk)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      key: const ValueKey('debate-text'),
                      controller: _text,
                      enabled: !_inFlight,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _send(),
                      decoration: InputDecoration(
                        labelText: 'Answer the question',
                        hintText: _holding ? 'Listening…' : 'Say something…',
                      ),
                    ),
                  ),
                  if (canListen)
                    MicButton(held: _holding, onDown: _micDown, onUp: _micUp),
                  IconButton(
                    key: const ValueKey('debate-send'),
                    tooltip: 'Send',
                    icon: const Icon(Icons.send),
                    onPressed: _inFlight ? null : _send,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
