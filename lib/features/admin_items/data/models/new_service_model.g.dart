// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_service_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NewServiceModel _$NewServiceModelFromJson(Map<String, dynamic> json) =>
    _NewServiceModel(
      itemID: (json['itemID'] as num).toInt(),
      serviceName: json['serviceName'] as String,
      price: (json['price'] as num).toDouble(),
      durationDays: (json['durationDays'] as num).toInt(),
    );

Map<String, dynamic> _$NewServiceModelToJson(_NewServiceModel instance) =>
    <String, dynamic>{
      'itemID': instance.itemID,
      'serviceName': instance.serviceName,
      'price': instance.price,
      'durationDays': instance.durationDays,
    };
