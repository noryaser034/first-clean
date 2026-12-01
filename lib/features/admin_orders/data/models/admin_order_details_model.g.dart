// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_order_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdminOrderDetailsModel _$AdminOrderDetailsModelFromJson(
  Map<String, dynamic> json,
) => _AdminOrderDetailsModel(
  orderID: (json['orderID'] as num).toInt(),
  subTotal: (json['subTotal'] as num).toDouble(),
  discountAmount: (json['discountAmount'] as num).toDouble(),
  totalAmount: (json['totalAmount'] as num).toDouble(),
  statusName: json['statusName'] as String? ?? '',
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => OrderItemModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <OrderItemModel>[],
  personID: (json['personID'] as num?)?.toInt(),
  customerID: (json['customerID'] as num?)?.toInt(),
);

Map<String, dynamic> _$AdminOrderDetailsModelToJson(
  _AdminOrderDetailsModel instance,
) => <String, dynamic>{
  'orderID': instance.orderID,
  'subTotal': instance.subTotal,
  'discountAmount': instance.discountAmount,
  'totalAmount': instance.totalAmount,
  'statusName': instance.statusName,
  'items': instance.items,
  'personID': instance.personID,
  'customerID': instance.customerID,
};
