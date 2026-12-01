// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offline_order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OfflineOrderModel _$OfflineOrderModelFromJson(Map<String, dynamic> json) =>
    _OfflineOrderModel(
      fullName: json['fullName'] as String,
      phoneNumber: json['phoneNumber'] as String,
      address: json['address'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => NewOrderItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OfflineOrderModelToJson(_OfflineOrderModel instance) =>
    <String, dynamic>{
      'fullName': instance.fullName,
      'phoneNumber': instance.phoneNumber,
      'address': instance.address,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };
