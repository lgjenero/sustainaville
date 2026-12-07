// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'world.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorldStats _$WorldStatsFromJson(Map<String, dynamic> json) => _WorldStats(
  emissions: (json['emissions'] as num).toDouble(),
  airWater: (json['airWater'] as num).toDouble(),
  nature: (json['nature'] as num).toDouble(),
  jobs: (json['jobs'] as num).toDouble(),
  costOfLiving: (json['costOfLiving'] as num).toDouble(),
);

Map<String, dynamic> _$WorldStatsToJson(_WorldStats instance) =>
    <String, dynamic>{
      'emissions': instance.emissions,
      'airWater': instance.airWater,
      'nature': instance.nature,
      'jobs': instance.jobs,
      'costOfLiving': instance.costOfLiving,
    };
