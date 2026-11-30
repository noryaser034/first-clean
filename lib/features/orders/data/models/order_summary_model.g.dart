// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_summary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderSummaryModel _$OrderSummaryModelFromJson(Map<String, dynamic> json) =>
    _OrderSummaryModel(
      orderID: (json['orderID'] as num).toInt(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      statusName: json['statusName'] as String? ?? '',
    );

Map<String, dynamic> _$OrderSummaryModelToJson(_OrderSummaryModel instance) =>
    <String, dynamic>{
      'orderID': instance.orderID,
      'totalAmount': instance.totalAmount,
      'statusName': instance.statusName,
    };
