import 'dart:convert';
import 'dart:io';

import '../sim/model/career.dart';
import 'dialogue_store.dart';
import 'profile.dart';

abstract class SaveStore {
  Future<String?> read(String name);
  Future<void> write(String name, String data);
  Future<void> delete(String name);
}

/// Files in [dir]; writes go to `<name>.tmp` then rename over `<name>`.
class FileSaveStore implements SaveStore {
  FileSaveStore(this.dir);
  final Directory dir;

  File _file(String name) => File('${dir.path}/$name');

  @override
  Future<String?> read(String name) async {
    final f = _file(name);
    return await f.exists() ? f.readAsString() : null;
  }

  @override
  Future<void> write(String name, String data) async {
    await dir.create(recursive: true);
    final tmp = File('${dir.path}/$name.tmp');
    await tmp.writeAsString(data, flush: true);
    await tmp.rename(_file(name).path);
  }

  @override
  Future<void> delete(String name) async {
    final f = _file(name);
    if (await f.exists()) await f.delete();
  }
}

class MemorySaveStore implements SaveStore {
  final Map<String, String> files = {};

  @override
  Future<String?> read(String name) async => files[name];

  @override
  Future<void> write(String name, String data) async => files[name] = data;

  @override
  Future<void> delete(String name) async => files.remove(name);
}

class SaveRepository {
  SaveRepository(this._store);
  final SaveStore _store;

  static const careerFile = 'career.json';
  static const profileFile = 'profile.json';
  static const dialogueFile = 'dialogue.json';
  static const supportedCareerSchema = 1;

  /// Null when absent, corrupt, or from an unknown schema version.
  Future<CareerState?> loadCareer() async {
    try {
      final raw = await _store.read(careerFile);
      if (raw == null) return null;
      final json = jsonDecode(raw) as Map<String, dynamic>;
      if (json['schemaVersion'] != supportedCareerSchema) {
        return null;
      }
      return CareerState.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveCareer(CareerState s) =>
      _store.write(careerFile, jsonEncode(s.toJson()));

  /// Clears the career and its dialogue together.
  Future<void> clearCareer() async {
    await _store.delete(careerFile);
    await clearDialogue();
  }

  /// Empty when absent or corrupt.
  Future<DialogueStore> loadDialogue() async {
    try {
      final raw = await _store.read(dialogueFile);
      if (raw == null) return const DialogueStore();
      return DialogueStore.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return const DialogueStore();
    }
  }

  Future<void> saveDialogue(DialogueStore d) =>
      _store.write(dialogueFile, jsonEncode(d.toJson()));

  Future<void> clearDialogue() => _store.delete(dialogueFile);

  Future<Profile> loadProfile() async {
    try {
      final raw = await _store.read(profileFile);
      if (raw == null) return const Profile();
      return Profile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return const Profile();
    }
  }

  Future<void> saveProfile(Profile p) =>
      _store.write(profileFile, jsonEncode(p.toJson()));
}
