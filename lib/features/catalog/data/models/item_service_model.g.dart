// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_service_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ItemServiceModel _$ItemServiceModelFromJson(Map<String, dynamic> json) =>
    _ItemServiceModel(
      itemServiceID: (json['itemServiceID'] as num).toInt(),
      serviceName: json['serviceName'] as String,
      price: (json['price'] as num).toDouble(),
      durationDays: (json['durationDays'] as num).toInt(),
      isDynamicPrice: json['isDynamicPrice'] as bool? ?? false,
    );

Map<String, dynamic> _$ItemServiceModelToJson(_ItemServiceModel instance) =>
    <String, dynamic>{
      'itemServiceID': instance.itemServiceID,
      'serviceName': instance.serviceName,
      'price': instance.price,
      'durationDays': instance.durationDays,
      'isDynamicPrice': instance.isDynamicPrice,
    };
