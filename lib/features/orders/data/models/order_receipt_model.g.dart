// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_receipt_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderReceiptModel _$OrderReceiptModelFromJson(Map<String, dynamic> json) =>
    _OrderReceiptModel(
      orderID: (json['orderID'] as num).toInt(),
      subTotal: (json['subTotal'] as num).toDouble(),
      discountAmount: (json['discountAmount'] as num).toDouble(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
    );

Map<String, dynamic> _$OrderReceiptModelToJson(_OrderReceiptModel instance) =>
    <String, dynamic>{
      'orderID': instance.orderID,
      'subTotal': instance.subTotal,
      'discountAmount': instance.discountAmount,
      'totalAmount': instance.totalAmount,
    };
