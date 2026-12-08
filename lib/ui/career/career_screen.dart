import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../game/ai_bootstrap.dart';
import '../../game/ai_status.dart';
import '../../game/dialogue_store.dart';
import '../../game/profile.dart';
import '../../game/providers.dart';
import '../../listen/listen_provider.dart';
import '../../sim/content/content.dart';
import '../../sim/content/tunables.dart';
import '../../sim/engine.dart';
import '../../sim/model/action.dart';
import '../../sim/model/career.dart';
import '../../voice/voice_provider.dart';
import 'briefing_view.dart';
import 'debate_view.dart';
import 'election_view.dart';
import 'ending_view.dart';
import 'greybox.dart';
import 'hub_view.dart';
import 'intro_card.dart';
import 'meeting_view.dart';
import 'promotion_view.dart';
import 'recap_view.dart';
import 'vote_view.dart';

/// Plays the active career: one view per [WeekPhase].
class CareerScreen extends ConsumerStatefulWidget {
  const CareerScreen({super.key});

  @override
  ConsumerState<CareerScreen> createState() => _CareerScreenState();
}

class _CareerScreenState extends ConsumerState<CareerScreen> {
  /// The ended meeting the player has already walked away from.
  MeetingState? _leftMeeting;

  /// Week whose roll call has been watched.
  int? _rollCallWeek;

  /// The state the election was held from, so the result can be shown
  /// exactly as the reducer computed it (the ended state has spent money).
  CareerState? _beforeElection;
  bool _electionSeen = false;

  bool _busy = false;

  /// Intro cards shown this session: no reminder repeats them at once.
  final Set<String> _introsShown = {};

  /// The recogniser, freed on leaving (meetings load it; see MeetingView).
  late final Listen _listen;

  @override
  void initState() {
    super.initState();
    _listen = ref.read(listenProvider.notifier);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _noticeFailure();
      // Meetings speak: start the voice early (a no-op with voices off).
      if (mounted) ref.read(voiceProvider.notifier).prepare();
    });
  }

  @override
  void dispose() {
    // The recogniser's memory goes with the career screen (after the tree
    // is torn down: providers may not change while it is).
    scheduleMicrotask(_listen.release);
    super.dispose();
  }

  /// Once a session, tells the player the model could not run.
  void _noticeFailure() {
    if (!mounted ||
        ref.read(aiStatusProvider) != AiStatus.failed ||
        ref.read(aiFailureNoticedProvider)) {
      return;
    }
    ref.read(aiFailureNoticedProvider.notifier).mark();
    final reason =
        ref.read(aiFailureReasonProvider) ??
        'Talking is unavailable on this device; chips still work.';
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(reason)));
  }

  Future<void> _dispatch(PlayerAction a) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await ref.read(careerProvider.notifier).dispatch(a);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(aiStatusProvider, (_, _) => _noticeFailure());
    final career = ref.watch(careerProvider);
    final content = ref.watch(contentPackProvider);
    final s = career.value;
    final c = content.value;
    final Widget body;
    String title = 'Career';
    if (career.hasError || content.hasError) {
      body = Center(child: Text('${career.error ?? content.error}'));
    } else if (s == null && !career.isLoading) {
      body = const Center(child: Text('No career in progress.'));
    } else if (s == null || c == null) {
      body = const Center(child: CircularProgressIndicator());
    } else {
      title = weekLabel(s.tier, s.week, weeks: c.tunables.weeksFor(s.tier));
      body = _body(s, c);
    }
    return Greybox(
      child: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: SafeArea(
          child: AbsorbPointer(absorbing: _busy, child: body),
        ),
      ),
    );
  }

  /// The way up: the next tier counts its weeks and its election afresh.
  void _promote(PlayerAction a) {
    setState(() {
      _beforeElection = null;
      _electionSeen = false;
      _rollCallWeek = null;
    });
    _dispatch(a);
  }

  /// The briefing, after the chief of staff's cards for any system new to
  /// the player (shown once ever, then a one-line reminder at the first
  /// briefing of the tier that brings it).
  Widget _briefing(CareerState s, ContentPack c) {
    final profile = ref.watch(profileProvider).value;
    final due = profile == null ? const <String>[] : introsDue(s, profile);
    if (due.isNotEmpty) {
      return IntroCard(
        content: c,
        chiefName: character(s, s.chiefId).name,
        systems: due,
        onDone: () {
          setState(() => _introsShown.addAll(due));
          ref.read(profileProvider.notifier).markIntrosSeen(due);
        },
      );
    }
    final reminders = [
      if (s.week == 1 && profile != null)
        for (final x in introsUnlocked(s.tier))
          if (introUnlockTier[x] == s.tier &&
              profile.seenIntros.contains(x) &&
              !_introsShown.contains(x))
            introReminderText(c, x),
    ];
    return BriefingView(
      state: s,
      content: c,
      onAction: _dispatch,
      reminders: reminders,
    );
  }

  Widget _body(CareerState s, ContentPack c) {
    final actions = legalActions(s, c);
    final dialogue = ref.watch(dialogueProvider).value ?? const DialogueStore();
    switch (s.phase) {
      case WeekPhase.briefing:
        return _briefing(s, c);
      case WeekPhase.actions:
        final last = s.lastMeeting;
        if (last != null && last != _leftMeeting) {
          return MeetingView(
            key: ValueKey('meeting-${last.ordinal}'),
            state: s,
            content: c,
            meeting: last,
            actions: const [],
            onAction: _dispatch,
            onLeave: () => setState(() => _leftMeeting = last),
          );
        }
        return HubView(
          state: s,
          content: c,
          actions: actions,
          onAction: _dispatch,
          dialogue: dialogue,
        );
      case WeekPhase.meeting:
        return MeetingView(
          key: ValueKey('meeting-${s.meeting!.ordinal}'),
          state: s,
          content: c,
          meeting: s.meeting!,
          actions: actions,
          onAction: _dispatch,
        );
      case WeekPhase.vote:
        return VoteView(
          state: s,
          content: c,
          actions: actions,
          onAction: _dispatch,
        );
      case WeekPhase.recap:
        if (_rollCallWeek != s.week) {
          return RollCallView(
            key: ValueKey('rollcall-week-${s.week}'),
            state: s,
            onDone: () => setState(() => _rollCallWeek = s.week),
          );
        }
        return RecapView(
          state: s,
          content: c,
          actions: actions,
          onAction: _dispatch,
          dialogue: dialogue,
        );
      case WeekPhase.election:
        return ElectionView(
          state: s,
          content: c,
          actions: actions,
          onHold: (a) {
            _beforeElection = s;
            _dispatch(a);
          },
        );
      case WeekPhase.promotion:
        final before = _beforeElection;
        if (before != null && !_electionSeen) {
          return ElectionResultView(
            before: before,
            ended: s,
            content: c,
            onContinue: () => setState(() => _electionSeen = true),
          );
        }
        return PromotionView(
          state: s,
          content: c,
          onPromote: () => _promote(actions.whereType<Promote>().first),
          profile: ref.watch(profileProvider).value,
        );
      case WeekPhase.debate:
        return DebateView(
          state: s,
          content: c,
          actions: actions,
          onAction: _dispatch,
        );
      case WeekPhase.ended:
        final before = _beforeElection;
        final heldElection = s.log.any(
          (e) =>
              e.kind == LogKind.electionWon || e.kind == LogKind.electionLost,
        );
        if (before != null && heldElection && !_electionSeen) {
          return ElectionResultView(
            before: before,
            ended: s,
            content: c,
            onContinue: () => setState(() => _electionSeen = true),
          );
        }
        return EndingView(
          state: s,
          content: c,
          profileBefore: ref.read(careerProvider.notifier).profileBeforeEnding,
          profileAfter: ref.watch(profileProvider).value,
        );
    }
  }
}
