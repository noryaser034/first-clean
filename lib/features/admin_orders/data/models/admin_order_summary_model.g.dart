// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_order_summary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdminOrderSummaryModel _$AdminOrderSummaryModelFromJson(
  Map<String, dynamic> json,
) => _AdminOrderSummaryModel(
  orderID: (json['orderID'] as num).toInt(),
  totalAmount: (json['totalAmount'] as num).toDouble(),
  statusID: (json['statusID'] as num?)?.toInt() ?? 0,
  statusName: json['statusName'] as String? ?? '',
  personID: const OptionalId().fromJson(json['personID'] as num?),
  customerID: const OptionalId().fromJson(json['customerID'] as num?),
);

Map<String, dynamic> _$AdminOrderSummaryModelToJson(
  _AdminOrderSummaryModel instance,
) => <String, dynamic>{
  'orderID': instance.orderID,
  'totalAmount': instance.totalAmount,
  'statusID': instance.statusID,
  'statusName': instance.statusName,
  'personID': const OptionalId().toJson(instance.personID),
  'customerID': const OptionalId().toJson(instance.customerID),
};
