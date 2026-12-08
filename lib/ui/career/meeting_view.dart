import 'dart:async';
import 'dart:developer';

import 'package:flutter/gestures.dart' show kPrimaryButton;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dialogue/input_guard.dart';
import '../../game/ai_status.dart';
import '../../game/dialogue_store.dart';
import '../../game/meeting_turn.dart';
import '../../game/providers.dart';
import '../../listen/hotwords.dart';
import '../../listen/listen_provider.dart';
import '../../sim/content/content.dart';
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import '../../sim/model/move.dart';
import '../../sim/rules/lean.dart';
import '../../sim/rules/move_labels.dart';
import 'greybox.dart';

/// A meeting with one character: who they are, the transcript with what each
/// exchange changed, and the move chips; with the model ready, also a text
/// field, a mic to hold and talk (the words heard so far fill the field;
/// letting go leaves them there to correct before Send), the reply building up sentence
/// by sentence, "Did you mean…?" chips and a help notice. With no [actions]
/// it shows an ended meeting (from `lastMeeting`) and a way back to the hub.
class MeetingView extends ConsumerStatefulWidget {
  const MeetingView({
    required this.state,
    required this.content,
    required this.meeting,
    required this.actions,
    required this.onAction,
    this.onLeave,
    super.key,
  });

  final CareerState state;
  final ContentPack content;
  final MeetingState meeting;
  final List<PlayerAction> actions;

  /// Dispatches a chip when there is no meeting turn runner to play it.
  final ValueChanged<PlayerAction> onAction;

  /// Called to leave an ended meeting.
  final VoidCallback? onLeave;

  @override
  ConsumerState<MeetingView> createState() => _MeetingViewState();
}

class _MeetingViewState extends ConsumerState<MeetingView> {
  final _text = TextEditingController();
  final _textFocus = FocusNode();
  late final AppLifecycleListener _lifecycle;
  MeetingTurn? _turn;
  StreamSubscription<String>? _sentences;

  /// A turn is in flight: input is disabled.
  bool _inFlight = false;

  /// Waiting on the model before the reply's first sentence.
  bool _thinking = false;

  /// Transcript index the turn in flight will add, the player's words for
  /// it, and its reply so far.
  int? _pendingIndex;
  String? _pendingWords;
  String _subtitle = '';

  /// Completes when the turn in flight has ended.
  Completer<void>? _idle;

  /// The mic is held here; [_draft] is what the field had before.
  bool _holding = false;
  String _draft = '';

  /// The push-to-talk controller, kept for [dispose] (where `ref` may no
  /// longer be used).
  late final Listen _listen;

  /// What the last typed turn came to when nothing was dispatched.
  List<Move> _suggestions = const [];
  bool _distress = false;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onHide: () => _turn?.cancel());
    _listen = ref.read(listenProvider.notifier);
    // An open meeting is where the player may talk: load the recogniser now
    // if it may load without asking (see Listen.prepare).
    if (widget.actions.isNotEmpty) unawaited(_listen.prepare());
    // While the mic is held, the field shows the words heard so far.
    ref.listenManual(listenProvider.select((l) => l.partial), (_, partial) {
      if (!_holding || partial.isEmpty) return;
      _text.value = TextEditingValue(
        text: partial,
        selection: TextSelection.collapsed(offset: partial.length),
      );
    });
    ref.listenManual(meetingTurnProvider, (_, next) {
      final turn = next.value;
      if (turn == null || identical(turn, _turn)) return;
      _sentences?.cancel();
      _sentences = turn.sentences.listen(_onSentence);
      // The text field shows only once there is a turn runner.
      if (mounted) {
        setState(() => _turn = turn);
      } else {
        _turn = turn;
      }
    }, fireImmediately: true);
  }

  @override
  void didUpdateWidget(MeetingView old) {
    super.didUpdateWidget(old);
    // The meeting ended while the mic was held.
    if (widget.actions.isEmpty) _dropListen();
  }

  /// Drops a listen this meeting started; nothing is sent.
  void _dropListen() {
    if (_holding) unawaited(_listen.cancel());
  }

  @override
  void dispose() {
    // Leaving the meeting drops whatever was being said.
    _dropListen();
    _lifecycle.dispose();
    _sentences?.cancel();
    _turn?.cancel();
    _text.dispose();
    _textFocus.dispose();
    super.dispose();
  }

  void _onSentence(String sentence) {
    if (!mounted || !_inFlight) return;
    setState(() {
      _thinking = false;
      _subtitle = _subtitle.isEmpty ? sentence : '$_subtitle $sentence';
    });
  }

  void _begin(String? words) => setState(() {
    _idle = Completer<void>();
    _inFlight = true;
    _thinking = true;
    _pendingIndex = widget.meeting.transcript.length;
    _pendingWords = words;
    _subtitle = '';
    _suggestions = const [];
    _distress = false;
  });

  void _end() {
    final idle = _idle;
    _idle = null;
    if (idle != null && !idle.isCompleted) idle.complete();
    if (!mounted) return;
    setState(() {
      _inFlight = false;
      _thinking = false;
      _pendingIndex = null;
      _pendingWords = null;
      _subtitle = '';
    });
  }

  /// Tells the player a turn failed, in plain words; the detail is logged.
  void _report(Object e, StackTrace s) {
    log('Meeting turn failed', error: e, stackTrace: s, name: 'MeetingView');
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("That didn't go through. Try again, or use the chips."),
      ),
    );
  }

  Future<void> _chip(Move m) async {
    final turn = _turn;
    if (turn == null) return widget.onAction(PlayerAction.move(m));
    if (_inFlight) return;
    _begin(null);
    try {
      await turn.chip(m);
    } catch (e, s) {
      _report(e, s);
    } finally {
      _end();
    }
  }

  Future<void> _send() async {
    final words = _text.text.trim();
    final turn = _turn;
    if (words.isEmpty || turn == null || _inFlight) return;
    _text.clear();
    _begin(words);
    try {
      final outcome = await turn.say(words);
      if (mounted) {
        setState(() {
          // With distress, only the help notice: no moves offered.
          _distress = outcome.distress;
          _suggestions = outcome.distress ? const [] : outcome.suggestions;
        });
      }
    } catch (e, s) {
      // Give the words back so the player need not type them again.
      if (_text.text.isEmpty) _text.text = words;
      _report(e, s);
    } finally {
      _end();
      // Disabling the field took its focus; give it back for the next words
      // once it is enabled again.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _textFocus.requestFocus();
      });
    }
  }

  /// The mic is held: the character stops talking and any turn in flight
  /// stops (barge-in), then the player's words are heard until they let go.
  /// Words heard stay in the field for the player to edit and send.
  Future<void> _micDown() async {
    if (_holding || ref.read(listenProvider).listening) return;
    try {
      await _hold();
    } catch (e, s) {
      if (mounted && _holding) setState(() => _holding = false);
      _report(e, s);
    }
  }

  Future<void> _hold() async {
    _draft = _text.text;
    _turn?.cancel();
    setState(() => _holding = true);
    final words = await _listen.listen(
      hotwordsFor(widget.state, widget.content),
    );
    if (!mounted) return;
    setState(() => _holding = false);
    if (words != null) {
      // The words wait in the field for the player to correct, then Send
      // (spec §5.4: a live transcript the player can correct before sending).
      _text.value = TextEditingValue(
        text: words,
        selection: TextSelection.collapsed(offset: words.length),
      );
      _textFocus.requestFocus();
      return;
    }
    _text.text = _draft;
    final notice = switch (_listen.lastEnd) {
      // The mic is hidden from now on (and after a relaunch), so this is
      // said once.
      ListenEnd.denied => 'Microphone is off — you can type instead.',
      // The recogniser could not load: the mic is hidden for the session.
      ListenEnd.failed when ref.read(listenProvider).unavailable =>
        "Listening isn't working here — you can type instead.",
      ListenEnd.nothingHeard || ListenEnd.failed => "Didn't catch that",
      // Let go before recording (as when the permission prompt took the
      // touch), or dropped by the app: nothing to say.
      _ => null,
    };
    if (notice != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(notice)));
    }
  }

  /// The player let go of the mic.
  void _micUp() {
    if (_holding) unawaited(_listen.stop());
  }

  /// Heat right after exchange [i]: today's heat less every later change.
  int _heatAfter(int i) {
    var heat = widget.state.resources.heat;
    for (final e in widget.meeting.transcript.skip(i + 1)) {
      heat -= e.deltas['heat'] ?? 0;
    }
    return heat;
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.state;
    final c = widget.content;
    final meeting = widget.meeting;
    final ch = character(s, meeting.characterId);
    final all = widget.actions.whereType<MakeMove>().toList();
    final ended = all.isEmpty;
    // outOfLine is legal but never a chip.
    final moves = [
      for (final a in all)
        if (a.move is! MoveOutOfLine) a,
    ];
    final dialogue = ref.watch(dialogueProvider).value ?? const DialogueStore();
    final canTalk =
        !ended &&
        _turn != null &&
        ref.watch(aiStatusProvider) == AiStatus.ready;
    final listen = ref.watch(listenProvider);
    final profile = ref.watch(profileProvider).value;
    final canListen =
        canTalk &&
        profile != null &&
        profile.micOn &&
        !profile.micDenied &&
        !listen.denied &&
        !listen.unavailable;
    final muted = TextStyle(color: Colors.grey.shade700);
    final pending = _inFlight ? _pendingIndex : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(
          state: s,
          content: c,
          meeting: meeting,
          character: ch,
          bio: dialogue.bioOf(ch),
        ),
        Expanded(
          child: SingleChildScrollView(
            reverse: true,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (meeting.transcript.isEmpty && pending == null)
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text('${ch.name} is waiting for you to speak.'),
                  ),
                for (final (i, e) in meeting.transcript.indexed)
                  _ExchangeTile(
                    exchange: e,
                    you: i == pending && _pendingWords != null
                        ? _pendingWords!
                        : dialogue[playerWordsKey(
                                exchangeKey(meeting.ordinal, i),
                              )] ??
                              moveLabel(e.move, s, c),
                    line: i == pending
                        ? (_subtitle.isEmpty ? '…' : _subtitle)
                        : dialogue.displayLine(
                            e,
                            exchangeKey(meeting.ordinal, i),
                          ),
                    speaker: ch.name,
                    heatAfter: _heatAfter(i),
                    live: i == pending,
                  ),
                if (pending != null && pending >= meeting.transcript.length)
                  if (_pendingWords case final words?)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Text(
                        'You: $words',
                        textAlign: TextAlign.right,
                        style: muted,
                      ),
                    ),
                if (_thinking)
                  Semantics(
                    liveRegion: true,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          const SizedBox.square(
                            dimension: 14,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                          const SizedBox(width: 8),
                          Text('thinking…', style: muted),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const Divider(height: 1),
        ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.4,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: ended
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text('The meeting is over.'),
                      const SizedBox(height: 8),
                      FilledButton(
                        onPressed: widget.onLeave,
                        child: const Text('Back to the week'),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (_distress) const HelpNotice(),
                      if (_suggestions.isNotEmpty) ...[
                        const Text('Did you mean…?'),
                        const SizedBox(height: 4),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final (i, m) in _suggestions.indexed)
                              ActionChip(
                                key: ValueKey('suggestion-$i'),
                                label: Text(moveLabel(m, s, c)),
                                onPressed: _inFlight ? null : () => _chip(m),
                              ),
                          ],
                        ),
                        const Divider(),
                      ],
                      _Chips(
                        state: s,
                        content: c,
                        moves: moves,
                        onMove: _inFlight ? null : _chip,
                      ),
                    ],
                  ),
          ),
        ),
        if (canTalk)
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    key: const ValueKey('meeting-text'),
                    controller: _text,
                    focusNode: _textFocus,
                    enabled: !_inFlight,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _send(),
                    decoration: InputDecoration(
                      labelText: 'Talk to ${ch.name}',
                      hintText: !_holding
                          ? 'Say something…'
                          : listen.ready
                          ? 'Listening…'
                          : 'Getting ready to listen…',
                    ),
                  ),
                ),
                if (canListen)
                  MicButton(held: _holding, onDown: _micDown, onUp: _micUp),
                IconButton(
                  key: const ValueKey('meeting-send'),
                  tooltip: 'Send',
                  icon: const Icon(Icons.send),
                  onPressed: _inFlight ? null : _send,
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Hold to talk, let go to stop: one primary-button pointer at a time. A
/// screen reader taps once to start and once to stop.
class MicButton extends StatefulWidget {
  const MicButton({
    required this.held,
    required this.onDown,
    required this.onUp,
    super.key,
  });

  final bool held;
  final VoidCallback onDown;
  final VoidCallback onUp;

  @override
  State<MicButton> createState() => _MicButtonState();
}

class _MicButtonState extends State<MicButton> {
  /// The pointer holding the mic.
  int? _pointer;

  void _down(PointerDownEvent e) {
    if (_pointer != null || e.buttons & kPrimaryButton == 0) return;
    _pointer = e.pointer;
    widget.onDown();
  }

  void _up(PointerEvent e) {
    if (e.pointer != _pointer) return;
    _pointer = null;
    widget.onUp();
  }

  @override
  Widget build(BuildContext context) {
    final held = widget.held;
    final label = held ? 'Listening… let go to stop' : 'Hold to talk';
    return Semantics(
      key: const ValueKey('meeting-mic'),
      button: true,
      enabled: true,
      label: label,
      excludeSemantics: true,
      onTap: held ? widget.onUp : widget.onDown,
      child: Listener(
        onPointerDown: _down,
        onPointerUp: _up,
        onPointerCancel: _up,
        child: Tooltip(
          message: label,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Icon(
              held ? Icons.mic : Icons.mic_none,
              color: held ? Theme.of(context).colorScheme.error : null,
            ),
          ),
        ),
      ),
    );
  }
}

/// Shown when the player's words suggest they are at risk outside the game.
class HelpNotice extends StatelessWidget {
  const HelpNotice({super.key});

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 8),
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.favorite_outline),
          const SizedBox(width: 8),
          const Expanded(child: Text(distressHelpText)),
        ],
      ),
    ),
  );
}

class _Header extends StatelessWidget {
  const _Header({
    required this.state,
    required this.content,
    required this.meeting,
    required this.character,
    required this.bio,
  });

  final CareerState state;
  final ContentPack content;
  final MeetingState meeting;
  final SimCharacter character;

  /// The character's bio: re-voiced when stored, else hand-written.
  final String bio;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final ch = character;
    final know = s.knowledge[ch.id] ?? const Knowledge();
    final tt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(nameWithRole(s, ch), style: tt.titleLarge),
          Text(
            '${content.archetype(ch.archetypeId).title}. $bio',
            style: tt.bodySmall,
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 16,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              // Only a council member has a vote to lean with.
              if (s.currentBill != null && ch.role == 'councillor') ...[
                const Text('On the bill:'),
                LeanLabel(
                  known: visibleStep(s, content, ch.id),
                  estimate: estimatedStep(s, content, ch.id),
                ),
              ],
              Text('Trust: ${ch.trust}'),
              Text(
                'Patience ${meeting.patience.clamp(0, ch.patienceMax)}/${ch.patienceMax}',
              ),
              Text(
                'Exchanges ${meeting.exchanges}/${content.tunables.maxExchanges}',
              ),
            ],
          ),
          if (know.priceKnown) Text('Price: ${priceText(ch.price, content)}'),
          if (know.fearKnown) Text(fearText(ch.fear)),
        ],
      ),
    );
  }
}

class _ExchangeTile extends StatelessWidget {
  const _ExchangeTile({
    required this.exchange,
    required this.you,
    required this.line,
    required this.speaker,
    required this.heatAfter,
    this.live = false,
  });

  final Exchange exchange;

  /// The player's words, or the move's label.
  final String you;

  /// The character's line as shown.
  final String line;
  final String speaker;
  final int heatAfter;

  /// The line is still being written: announce it as it grows.
  final bool live;

  @override
  Widget build(BuildContext context) {
    final e = exchange;
    final closing = e.outcomeKey == 'patience_out';
    final muted = TextStyle(color: Colors.grey.shade700);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!closing)
            Text('You: $you', textAlign: TextAlign.right, style: muted),
          Card(
            margin: const EdgeInsets.symmetric(vertical: 4),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(speaker, style: Theme.of(context).textTheme.bodySmall),
                  Semantics(liveRegion: live, child: Text(line)),
                ],
              ),
            ),
          ),
          if (!closing || e.deltas.isNotEmpty)
            Text(
              [
                deltaText(e.deltas, heatAfter: heatAfter),
                if (e.outcomeKey == 'threaten_backfires')
                  'They leaked your threat to the press',
              ].join(' · '),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
        ],
      ),
    );
  }
}

class _Chips extends StatelessWidget {
  const _Chips({
    required this.state,
    required this.content,
    required this.moves,
    required this.onMove,
  });

  final CareerState state;
  final ContentPack content;
  final List<MakeMove> moves;

  /// Plays a chip; null while a turn is in flight.
  final ValueChanged<Move>? onMove;

  Future<void> _pickClause(
    BuildContext context,
    String title,
    List<MakeMove> options,
  ) async {
    final a = await showGreyboxSheet<MakeMove>(
      context,
      (ctx) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: Theme.of(ctx).textTheme.titleLarge),
          for (final o in options)
            ListTile(
              title: Text(moveLabel(o.move, state, content)),
              subtitle: Text(
                effectsText(content.clause(_clauseId(o.move)).effects),
              ),
              onTap: () => Navigator.of(ctx).pop(o),
            ),
        ],
      ),
    );
    if (a != null) onMove?.call(a.move);
  }

  static String _clauseId(Move m) => switch (m) {
    MoveCutClause(:final clauseId) => clauseId,
    MoveAddClause(:final clauseId) => clauseId,
    _ => throw ArgumentError.value(m, 'm', 'not a clause move'),
  };

  @override
  Widget build(BuildContext context) {
    final cuts = [
      for (final a in moves)
        if (a.move is MoveCutClause) a,
    ];
    final adds = [
      for (final a in moves)
        if (a.move is MoveAddClause) a,
    ];
    final plain = [
      for (final a in moves)
        if (a.move is! MoveCutClause && a.move is! MoveAddClause) a,
    ];
    final play = onMove;
    Widget chip(MakeMove a) => ActionChip(
      label: Text(moveLabel(a.move, state, content)),
      onPressed: play == null ? null : () => play(a.move),
    );
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final a in plain)
          if (a.move is! MoveLeave) chip(a),
        if (cuts.isNotEmpty)
          ActionChip(
            label: const Text('Drop a clause…'),
            onPressed: play == null
                ? null
                : () => _pickClause(context, 'Drop which clause?', cuts),
          ),
        if (adds.isNotEmpty)
          ActionChip(
            label: const Text('Add a clause…'),
            onPressed: play == null
                ? null
                : () => _pickClause(context, 'Add which clause?', adds),
          ),
        for (final a in plain)
          if (a.move is MoveLeave) chip(a),
      ],
    );
  }
}
