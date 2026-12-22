// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NewOrderModel _$NewOrderModelFromJson(Map<String, dynamic> json) =>
    _NewOrderModel(
      addressID: (json['addressID'] as num).toInt(),
      couponCode: json['couponCode'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => NewOrderItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      agreedToDynamicPricing: json['agreedToDynamicPricing'] as bool? ?? false,
    );

Map<String, dynamic> _$NewOrderModelToJson(_NewOrderModel instance) =>
    <String, dynamic>{
      'addressID': instance.addressID,
      'couponCode': instance.couponCode,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'agreedToDynamicPricing': instance.agreedToDynamicPricing,
    };
