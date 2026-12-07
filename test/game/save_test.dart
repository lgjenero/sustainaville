import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/game/profile.dart';
import 'package:sustainaville/game/save_repository.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

import '../sim/fixture.dart';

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
}
