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
import 'profile.dart';
import 'save_repository.dart';

part 'providers.g.dart';

const _contentFiles = [
  'archetypes',
  'clauses',
  'bills',
  'events',
  'donors',
  'campaigns',
  'codex',
  'lines',
  'tunables',
  'world',
];

@Riverpod(keepAlive: true)
Future<ContentPack> contentPack(Ref ref) async {
  final files = {
    for (final f in _contentFiles)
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
    return repo.loadProfile();
  }

  Future<void> save(Profile p) async {
    final repo = await ref.read(saveRepositoryProvider.future);
    await repo.saveProfile(p);
    state = AsyncData(p);
  }
}

@Riverpod(keepAlive: true)
class CareerNotifier extends _$CareerNotifier {
  @override
  Future<CareerState?> build() async {
    final repo = await ref.watch(saveRepositoryProvider.future);
    return repo.loadCareer();
  }

  Future<void> newCareer({int? seed, String backgroundId = 'activist'}) async {
    final content = await ref.read(contentPackProvider.future);
    final repo = await ref.read(saveRepositoryProvider.future);
    final s = generateCareer(
      content: content,
      seed: seed ?? DateTime.now().microsecondsSinceEpoch,
      backgroundId: backgroundId,
    );
    state = AsyncData(s);
    await repo.saveCareer(s);
  }

  Future<void> dispatch(PlayerAction a) async {
    final current = await future;
    if (current == null) throw StateError('No active career');
    final content = await ref.read(contentPackProvider.future);
    final repo = await ref.read(saveRepositoryProvider.future);
    final next = reduce(current, content, a);
    state = AsyncData(next);
    await repo.saveCareer(next);
    final ending = next.ending;
    if (ending != null) {
      final profile = await ref.read(profileProvider.future);
      await ref
          .read(profileProvider.notifier)
          .save(
            profile.copyWith(
              codexUnlocked: {...profile.codexUnlocked, ...next.codexUnlocked},
              endingsReached: {...profile.endingsReached, ending.name},
              careersPlayed: profile.careersPlayed + 1,
            ),
          );
      await repo.clearCareer();
    }
  }

  Future<void> abandon() async {
    final repo = await ref.read(saveRepositoryProvider.future);
    await repo.clearCareer();
    state = const AsyncData(null);
  }
}
