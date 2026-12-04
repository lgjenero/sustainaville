// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'representative_bills.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RepresentativeBill _$RepresentativeBillFromJson(Map<String, dynamic> json) =>
    _RepresentativeBill(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
    );

Map<String, dynamic> _$RepresentativeBillToJson(_RepresentativeBill instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
    };

_RepresentativeBills _$RepresentativeBillsFromJson(Map<String, dynamic> json) =>
    _RepresentativeBills(
      representativeId: json['representativeId'] as String,
      bills: (json['bills'] as List<dynamic>)
          .map((e) => RepresentativeBill.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RepresentativeBillsToJson(
  _RepresentativeBills instance,
) => <String, dynamic>{
  'representativeId': instance.representativeId,
  'bills': instance.bills.map((e) => e.toJson()).toList(),
};
