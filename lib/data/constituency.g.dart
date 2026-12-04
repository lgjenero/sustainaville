// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'constituency.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Constituency _$ConstituencyFromJson(
  Map<String, dynamic> json,
) => _Constituency(
  id: json['id'] as String,
  name: json['name'] as String,
  geographicalArea: const StringConverter().fromJson(
    json['geographicalArea'] as Object,
  ),
  economy: const StringConverter().fromJson(json['economy'] as Object),
  demography: const StringConverter().fromJson(json['demography'] as Object),
  keyIssues: const StringListConverter().fromJson(json['keyIssues'] as Object),
);

Map<String, dynamic> _$ConstituencyToJson(
  _Constituency instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'geographicalArea': const StringConverter().toJson(instance.geographicalArea),
  'economy': const StringConverter().toJson(instance.economy),
  'demography': const StringConverter().toJson(instance.demography),
  'keyIssues': const StringListConverter().toJson(instance.keyIssues),
};
