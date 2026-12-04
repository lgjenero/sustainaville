// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RoomFurniture _$RoomFurnitureFromJson(Map<String, dynamic> json) =>
    _RoomFurniture(
      type: json['type'] as String,
      position: $enumDecode(_$RoomFurniturePositionEnumMap, json['position']),
    );

Map<String, dynamic> _$RoomFurnitureToJson(_RoomFurniture instance) =>
    <String, dynamic>{
      'type': instance.type,
      'position': _$RoomFurniturePositionEnumMap[instance.position]!,
    };

const _$RoomFurniturePositionEnumMap = {
  RoomFurniturePosition.left: 'left',
  RoomFurniturePosition.right: 'right',
  RoomFurniturePosition.back: 'back',
  RoomFurniturePosition.center: 'center',
};

_RoomWindows _$RoomWindowsFromJson(Map<String, dynamic> json) => _RoomWindows(
  type: json['type'] as String,
  count: (json['count'] as num).toInt(),
);

Map<String, dynamic> _$RoomWindowsToJson(_RoomWindows instance) =>
    <String, dynamic>{'type': instance.type, 'count': instance.count};

_RoomDesign _$RoomDesignFromJson(Map<String, dynamic> json) => _RoomDesign(
  size: json['size'] as String,
  walls: json['walls'] as String,
  floor: json['floor'] as String,
  windows: RoomWindows.fromJson(json['windows'] as Map<String, dynamic>),
  furniture:
      (json['furniture'] as List<dynamic>?)
          ?.map((e) => RoomFurniture.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$RoomDesignToJson(_RoomDesign instance) =>
    <String, dynamic>{
      'size': instance.size,
      'walls': instance.walls,
      'floor': instance.floor,
      'windows': instance.windows.toJson(),
      'furniture': instance.furniture.map((e) => e.toJson()).toList(),
    };

_Room _$RoomFromJson(Map<String, dynamic> json) => _Room(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  design: RoomDesign.fromJson(json['design'] as Map<String, dynamic>),
  clues: (json['clues'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$RoomToJson(_Room instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'design': instance.design.toJson(),
  'clues': instance.clues,
};
