import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/sim/engine.dart';
import 'package:sustainaville/sim/model/action.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import '../sim/fixture.dart';
import 'tiers.dart';

void main() {
  test('career save/load round-trips', () async {
    final repo = SaveRepository(MemorySaveStore());
    final s = generateCareer(content: loadFixturePack(), seed: 7);
    await repo.saveCareer(s);
    expect(await repo.loadCareer(), s);
    await repo.clearCareer();
    expect(await repo.loadCareer(), isNull);
  });

  test('corrupt career file loads as null', () async {
    final store = MemorySaveStore();
    final repo = SaveRepository(store);
    store.files['career.json'] = '{not json';
    expect(await repo.loadCareer(), isNull);
    store.files['career.json'] = '{"schemaVersion": 99}';
    expect(await repo.loadCareer(), isNull);
    store.files['career.json'] = '{"schemaVersion": 1}';
    expect(await repo.loadCareer(), isNull);
  });

  test('profile round-trips', () async {
    final repo = SaveRepository(MemorySaveStore());
    expect(await repo.loadProfile(), const Profile());
    const p = Profile(codexUnlocked: {'a'}, endingsReached: {'promoted'});
    await repo.saveProfile(p);
    expect(await repo.loadProfile(), p);
  });

  test(
    'voices are on by default, also for a profile saved before them',
    () async {
      expect(const Profile().voicesOn, isTrue);
      final store = MemorySaveStore();
      store.files['profile.json'] =
          '{"schemaVersion":1,"codexUnlocked":["a"],"endingsReached":[],'
          '"careersPlayed":2}';
      final p = await SaveRepository(store).loadProfile();
      expect(p.voicesOn, isTrue);
      expect(p.careersPlayed, 2);
      final repo = SaveRepository(MemorySaveStore());
      await repo.saveProfile(p.copyWith(voicesOn: false));
      expect((await repo.loadProfile()).voicesOn, isFalse);
    },
  );

  test('a career saved before voice tags loads, with no voice', () async {
    final s = generateCareer(content: loadFixturePack(), seed: 7);
    final json = jsonDecode(jsonEncode(s.toJson())) as Map<String, dynamic>;
    for (final ch in json['characters'] as List) {
      (ch as Map).remove('voice');
    }
    final store = MemorySaveStore();
    store.files['career.json'] = jsonEncode(json);
    final loaded = await SaveRepository(store).loadCareer();
    expect(loaded, isNotNull);
    expect(loaded!.characters.every((c) => c.voice == null), isTrue);
  });

  test('a saved mid-debate career resumes exactly', () async {
    final pack = loadFixturePack();
    final s = reduce(
      inDebate(pack),
      pack,
      const PlayerAction.debate(DebateMove.attack),
    );
    expect(s.phase, WeekPhase.debate);
    expect(s.debate!.index, 1);
    final repo = SaveRepository(MemorySaveStore());
    await repo.saveCareer(s);
    final loaded = (await repo.loadCareer())!;
    expect(loaded, s);
    // The rest of the debate plays out the same from the save.
    CareerState finish(CareerState x) {
      while (x.phase == WeekPhase.debate) {
        x = reduce(x, pack, const PlayerAction.debate(DebateMove.appeal));
      }
      return reduce(x, pack, const PlayerAction.holdElection());
    }

    expect(finish(loaded), finish(s));
  });

  test('a profile saved before intros loads with none seen', () async {
    final store = MemorySaveStore();
    store.files['profile.json'] =
        '{"schemaVersion":1,"codexUnlocked":[],"endingsReached":[],'
        '"careersPlayed":1}';
    final p = await SaveRepository(store).loadProfile();
    expect(p.seenIntros, isEmpty);
    final repo = SaveRepository(MemorySaveStore());
    await repo.saveProfile(p.copyWith(seenIntros: {'dig'}));
    expect((await repo.loadProfile()).seenIntros, {'dig'});
  });
}
