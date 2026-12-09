import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../sim/content/content.dart';
import '../sim/content/content_loader.dart';
import '../sim/content/validate.dart';
import '../sim/engine.dart';
import '../sim/model/action.dart';
import '../sim/model/career.dart';
import '../sim/rules/run_generator.dart';
import 'dialogue_store.dart';
import 'profile.dart';
import 'save_repository.dart';

part 'providers.g.dart';

@Riverpod(keepAlive: true)
Future<ContentPack> contentPack(Ref ref) async {
  final files = {
    for (final f in contentFileNames)
      '$f.json': await rootBundle.loadString('assets/content/$f.json'),
  };
  final pack = parseContent(files);
  final problems = validateContent(pack);
  if (problems.isNotEmpty) {
    final msg = 'Content validation failed:\n${problems.join('\n')}';
    if (kDebugMode) throw StateError(msg);
    debugPrint(msg);
  }
  return pack;
}

@Riverpod(keepAlive: true)
Future<SaveRepository> saveRepository(Ref ref) async {
  final dir = await getApplicationSupportDirectory();
  return SaveRepository(FileSaveStore(Directory(dir.path)));
}

@Riverpod(keepAlive: true)
class ProfileNotifier extends _$ProfileNotifier {
  @override
  Future<Profile> build() async {
    final repo = await ref.watch(saveRepositoryProvider.future);
    final saved = await repo.loadProfile();
    if (saved.schemaVersion >= 2) return saved;
    // An M3 save: its career in progress counts, and the migration is saved
    // at once, so a new career that replaces this one keeps the tier. Read
    // without the career's queue: nothing queued writes the profile before
    // this build is done, as every such job awaits it first.
    final migrated = migrateProfile(
      saved,
      inProgress: await ref.read(careerProvider.future),
    );
    await repo.saveProfile(migrated);
    return migrated;
  }

  Future<void> save(Profile p) async {
    final repo = await ref.read(saveRepositoryProvider.future);
    await repo.saveProfile(p);
    state = AsyncData(p);
  }

  /// Turns character voices on or off, and saves it.
  Future<void> setVoicesOn(bool on) async =>
      save((await future).copyWith(voicesOn: on));

  /// Turns talking by microphone on or off, and saves it. Turning it on
  /// forgets an earlier refusal of the microphone (asked again on the next
  /// hold).
  Future<void> setMicOn(bool on) async {
    final p = await future;
    await save(p.copyWith(micOn: on, micDenied: on ? false : p.micDenied));
  }

  /// Remembers that the player refused the microphone.
  Future<void> setMicDenied(bool denied) async =>
      save((await future).copyWith(micDenied: denied));

  /// Remembers that the intro cards of [systems] have been shown.
  Future<void> markIntrosSeen(Iterable<String> systems) async {
    final p = await future;
    await save(p.copyWith(seenIntros: {...p.seenIntros, ...systems}));
  }

  /// Forgets all progress ([resetProgress]) and saves. A career in
  /// progress is left alone.
  Future<void> reset() async => save(resetProgress(await future));

  /// Saves whether the model's install and load are under way (the
  /// crash-loop guard; see aiBootstrap).
  Future<void> setModelLoadInProgress(bool on) async =>
      save((await future).copyWith(modelLoadInProgress: on));
}

@Riverpod(keepAlive: true)
class CareerNotifier extends _$CareerNotifier {
  @override
  Future<CareerState?> build() async {
    final repo = await ref.watch(saveRepositoryProvider.future);
    return repo.loadCareer();
  }

  /// The career, once loaded; null when there is none.
  Future<CareerState?> get loaded => future;

  Future<void> _tail = Future.value();

  /// Bumped when a career starts or is abandoned, so work begun for one
  /// career (a late AI reply) can tell it no longer applies.
  int get generation => _generation;
  int _generation = 0;

  /// The profile as it was just before the career ended, kept so the ending
  /// can show what it reached for the first time. Null until a career ends
  /// in this session; never saved, so after a restart it is null again.
  Profile? get profileBeforeEnding => _profileBeforeEnding;
  Profile? _profileBeforeEnding;

  /// Runs [job] after every previously queued job has finished, so state
  /// reads and disk writes never interleave. A failing job doesn't block
  /// later ones.
  Future<T> _enqueue<T>(Future<T> Function() job) {
    final run = _tail.then((_) => job());
    _tail = run.then((_) {}, onError: (_) {});
    return run;
  }

  Future<void> newCareer({int? seed, String backgroundId = 'activist'}) =>
      _enqueue(() async {
        // The profile first: migrating an M3 one counts the career this
        // one replaces.
        await ref.read(profileProvider.future);
        final content = await ref.read(contentPackProvider.future);
        final repo = await ref.read(saveRepositoryProvider.future);
        final s = generateCareer(
          content: content,
          seed: seed ?? DateTime.now().microsecondsSinceEpoch,
          backgroundId: backgroundId,
        );
        _generation++;
        _profileBeforeEnding = null;
        await repo.clearDialogue();
        ref.invalidate(dialogueProvider);
        state = AsyncData(s);
        await repo.saveCareer(s);
      });

  Future<void> dispatch(PlayerAction a) => dispatchWithResult(a);

  /// Applies [a] and returns the state before and after it. With
  /// [precondition], [a] is applied only if the state it would apply to
  /// passes; otherwise nothing changes and the result is null.
  Future<(CareerState, CareerState)?> dispatchWithResult(
    PlayerAction a, {
    bool Function(CareerState current)? precondition,
  }) => _enqueue(() async {
    final current = await future;
    if (current == null) throw StateError('No active career');
    if (current.ending != null) throw StateError('Career has ended');
    if (precondition != null && !precondition(current)) return null;
    final content = await ref.read(contentPackProvider.future);
    final repo = await ref.read(saveRepositoryProvider.future);
    final next = reduce(current, content, a);
    if (next.tier != current.tier) {
      // A promotion: bios re-voiced for an old role no longer fit. Dropped
      // before the new state is seen, so flavour re-voices them.
      await ref
          .read(dialogueProvider.notifier)
          ._forget(rerolledBioKeys(current, next));
      // Saved before the career, so abandoning it later keeps the tier.
      final profile = await ref.read(profileProvider.future);
      await ref
          .read(profileProvider.notifier)
          .save(recordPromotion(profile, next));
    }
    final ending = next.ending;
    if (ending == null) {
      state = AsyncData(next);
      await repo.saveCareer(next);
      return (current, next);
    }
    // Kept before the ended state is seen, so the ending view has it.
    final profile = await ref.read(profileProvider.future);
    _profileBeforeEnding = profile;
    state = AsyncData(next);
    // Profile first, then clear the career: a crash in between leaves the
    // last pre-ending save, never a lost ending.
    await ref
        .read(profileProvider.notifier)
        .save(recordEnding(profile, next, content));
    await repo.clearCareer();
    ref.invalidate(dialogueProvider);
    return (current, next);
  });

  Future<void> abandon() => _enqueue(() async {
    _generation++;
    _profileBeforeEnding = null;
    final repo = await ref.read(saveRepositoryProvider.future);
    await repo.clearCareer();
    ref.invalidate(dialogueProvider);
    state = const AsyncData(null);
  });
}

/// AI-written lines of the current career, saved beside it in
/// `dialogue.json` and cleared with it.
@Riverpod(keepAlive: true)
class DialogueNotifier extends _$DialogueNotifier {
  @override
  Future<DialogueStore> build() async {
    final repo = await ref.watch(saveRepositoryProvider.future);
    return repo.loadDialogue();
  }

  /// The store, once loaded.
  Future<DialogueStore> get loaded => future;

  /// Drops [keys] and saves. Called from inside the career's queue.
  Future<void> _forget(Iterable<String> keys) async {
    final store = await future;
    final next = store.without(keys);
    if (next.lines.length == store.lines.length) return;
    final repo = await ref.read(saveRepositoryProvider.future);
    await repo.saveDialogue(next);
    state = AsyncData(next);
  }

  /// Adds [entries] for the career of [generation]
  /// ([CareerNotifier.generation]) and saves them. Runs on the career's
  /// queue, so it never races a clear; dropped when that career is no
  /// longer the active one.
  Future<void> put(Map<String, String> entries, {required int generation}) {
    final career = ref.read(careerProvider.notifier);
    return career._enqueue(() async {
      final current = await career.loaded;
      if (current == null ||
          current.ending != null ||
          career.generation != generation) {
        return;
      }
      final repo = await ref.read(saveRepositoryProvider.future);
      final next = (await future).withLines(entries);
      await repo.saveDialogue(next);
      state = AsyncData(next);
    });
  }
}
