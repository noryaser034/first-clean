// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_change_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServiceChangeModel _$ServiceChangeModelFromJson(Map<String, dynamic> json) =>
    _ServiceChangeModel(
      itemServiceID: (json['itemServiceID'] as num).toInt(),
      price: (json['price'] as num).toDouble(),
      durationDays: (json['durationDays'] as num).toInt(),
      isDynamicPrice: json['isDynamicPrice'] as bool,
    );

Map<String, dynamic> _$ServiceChangeModelToJson(_ServiceChangeModel instance) =>
    <String, dynamic>{
      'itemServiceID': instance.itemServiceID,
      'price': instance.price,
      'durationDays': instance.durationDays,
      'isDynamicPrice': instance.isDynamicPrice,
    };
