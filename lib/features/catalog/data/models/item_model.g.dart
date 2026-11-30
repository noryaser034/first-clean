// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ItemModel _$ItemModelFromJson(Map<String, dynamic> json) => _ItemModel(
  itemID: (json['itemID'] as num).toInt(),
  itemName: json['itemName'] as String,
  services:
      (json['services'] as List<dynamic>?)
          ?.map((e) => ItemServiceModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ItemServiceModel>[],
);

Map<String, dynamic> _$ItemModelToJson(_ItemModel instance) =>
    <String, dynamic>{
      'itemID': instance.itemID,
      'itemName': instance.itemName,
      'services': instance.services,
    };
