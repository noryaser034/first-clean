// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_status_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderStatusModel _$OrderStatusModelFromJson(Map<String, dynamic> json) =>
    _OrderStatusModel(
      statusID: (json['statusID'] as num).toInt(),
      statusName: json['statusName'] as String,
    );

Map<String, dynamic> _$OrderStatusModelToJson(_OrderStatusModel instance) =>
    <String, dynamic>{
      'statusID': instance.statusID,
      'statusName': instance.statusName,
    };
