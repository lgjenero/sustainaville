// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Profile _$ProfileFromJson(Map<String, dynamic> json) => _Profile(
  schemaVersion: (json['schemaVersion'] as num?)?.toInt() ?? 1,
  codexUnlocked:
      (json['codexUnlocked'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toSet() ??
      const {},
  endingsReached:
      (json['endingsReached'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toSet() ??
      const {},
  careersPlayed: (json['careersPlayed'] as num?)?.toInt() ?? 0,
  voicesOn: json['voicesOn'] as bool? ?? true,
  micOn: json['micOn'] as bool? ?? true,
  micDenied: json['micDenied'] as bool? ?? false,
  modelLoadInProgress: json['modelLoadInProgress'] as bool? ?? false,
  seenIntros:
      (json['seenIntros'] as List<dynamic>?)?.map((e) => e as String).toSet() ??
      const {},
);

Map<String, dynamic> _$ProfileToJson(_Profile instance) => <String, dynamic>{
  'schemaVersion': instance.schemaVersion,
  'codexUnlocked': instance.codexUnlocked.toList(),
  'endingsReached': instance.endingsReached.toList(),
  'careersPlayed': instance.careersPlayed,
  'voicesOn': instance.voicesOn,
  'micOn': instance.micOn,
  'micDenied': instance.micDenied,
  'modelLoadInProgress': instance.modelLoadInProgress,
  'seenIntros': instance.seenIntros.toList(),
};
