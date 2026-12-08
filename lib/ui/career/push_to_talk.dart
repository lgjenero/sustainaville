/// Push to talk, shared by every screen the player may speak on: hold the
/// mic and the words heard so far fill the field; let go and they stay there
/// to correct before Send (spec §5.4). Nothing is ever sent by the mic.
library;

import 'dart:async';

import 'package:flutter/gestures.dart' show kPrimaryButton;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../listen/listen_provider.dart';

/// The notice for a listen that ended with [end] and no words, or null for
/// none. [unavailable]: the recogniser could not load (the mic is hidden for
/// the session).
String? listenNotice(ListenEnd? end, {required bool unavailable}) =>
    switch (end) {
      // The mic is hidden from now on (and after a relaunch), so this is
      // said once.
      ListenEnd.denied => 'Microphone is off — you can type instead.',
      ListenEnd.failed when unavailable =>
        "Listening isn't working here — you can type instead.",
      ListenEnd.nothingHeard || ListenEnd.failed => "Didn't catch that",
      // Let go before recording (as when the permission prompt took the
      // touch), or dropped by the app: nothing to say.
      _ => null,
    };

/// The push-to-talk half of a screen with a text field: the held state, the
/// words heard so far streaming into [talkField], the draft given back when
/// nothing was heard, and the notices. Call [initPushToTalk] from
/// `initState` and [dropListen] from `dispose`.
mixin PushToTalk<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  /// The field the words go into.
  TextEditingController get talkField;

  /// Focused for the player to correct the words heard.
  FocusNode get talkFocus;

  /// Words the recogniser should favour on this screen.
  List<String> get hotwords;

  /// Called as the mic is pressed, before listening (stop a turn in
  /// flight). May throw: reported through [onTalkFailed].
  void beforeListen();

  /// A press of the mic failed.
  void onTalkFailed(Object e, StackTrace s);

  /// The mic is held; [_draft] is what the field had before.
  bool holding = false;
  String _draft = '';

  /// The push-to-talk controller, kept for `dispose` (where `ref` may no
  /// longer be used).
  late final Listen talk;

  void initPushToTalk() {
    talk = ref.read(listenProvider.notifier);
    // While the mic is held, the field shows the words heard so far.
    ref.listenManual(listenProvider.select((l) => l.partial), (_, partial) {
      if (!holding || partial.isEmpty) return;
      talkField.value = TextEditingValue(
        text: partial,
        selection: TextSelection.collapsed(offset: partial.length),
      );
    });
  }

  /// The field's hint: what the mic is doing.
  String talkHint(ListenState listen) => !holding
      ? 'Say something…'
      : listen.ready
      ? 'Listening…'
      : 'Getting ready to listen…';

  /// Drops a listen this screen started; nothing is kept.
  void dropListen() {
    if (holding) unawaited(talk.cancel());
  }

  /// The mic is held: [beforeListen], then the player's words are heard
  /// until they let go. Words heard stay in the field for the player to
  /// edit and send.
  Future<void> micDown() async {
    if (holding || ref.read(listenProvider).listening) return;
    try {
      await _hold();
    } catch (e, s) {
      if (mounted && holding) setState(() => holding = false);
      onTalkFailed(e, s);
    }
  }

  Future<void> _hold() async {
    _draft = talkField.text;
    beforeListen();
    setState(() => holding = true);
    final words = await talk.listen(hotwords);
    if (!mounted) return;
    setState(() => holding = false);
    if (words != null) {
      talkField.value = TextEditingValue(
        text: words,
        selection: TextSelection.collapsed(offset: words.length),
      );
      talkFocus.requestFocus();
      return;
    }
    talkField.text = _draft;
    final notice = listenNotice(
      talk.lastEnd,
      unavailable: ref.read(listenProvider).unavailable,
    );
    if (notice != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(notice)));
    }
  }

  /// The player let go of the mic.
  void micUp() {
    if (holding) unawaited(talk.stop());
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
