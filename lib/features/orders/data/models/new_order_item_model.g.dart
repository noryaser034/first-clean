// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_order_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NewOrderItemModel _$NewOrderItemModelFromJson(Map<String, dynamic> json) =>
    _NewOrderItemModel(
      itemServiceID: (json['itemServiceID'] as num).toInt(),
      quantity: (json['quantity'] as num).toInt(),
    );

Map<String, dynamic> _$NewOrderItemModelToJson(_NewOrderItemModel instance) =>
    <String, dynamic>{
      'itemServiceID': instance.itemServiceID,
      'quantity': instance.quantity,
    };
