// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderItemModel _$OrderItemModelFromJson(Map<String, dynamic> json) =>
    _OrderItemModel(
      orderItemID: (json['orderItemID'] as num).toInt(),
      itemName: json['itemName'] as String? ?? '',
      serviceName: json['serviceName'] as String? ?? '',
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
      unitPrice: (json['unitPrice'] as num?)?.toDouble() ?? 0,
      subTotal: (json['subTotal'] as num?)?.toDouble() ?? 0,
      statusName: json['statusName'] as String? ?? '',
      expectedDeliveryDate: _$JsonConverterFromJson<String, DateTime>(
        json['expectedDeliveryDate'],
        const ServerDate().fromJson,
      ),
    );

Map<String, dynamic> _$OrderItemModelToJson(_OrderItemModel instance) =>
    <String, dynamic>{
      'orderItemID': instance.orderItemID,
      'itemName': instance.itemName,
      'serviceName': instance.serviceName,
      'quantity': instance.quantity,
      'unitPrice': instance.unitPrice,
      'subTotal': instance.subTotal,
      'statusName': instance.statusName,
      'expectedDeliveryDate': _$JsonConverterToJson<String, DateTime>(
        instance.expectedDeliveryDate,
        const ServerDate().toJson,
      ),
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
