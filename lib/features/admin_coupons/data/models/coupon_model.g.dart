// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coupon_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CouponModel _$CouponModelFromJson(Map<String, dynamic> json) => _CouponModel(
  code: json['code'] as String,
  discountType: json['discountType'] as String,
  discountValue: (json['discountValue'] as num).toDouble(),
  maxUses: (json['maxUses'] as num?)?.toInt(),
  expiryDate: _$JsonConverterFromJson<String, DateTime>(
    json['expiryDate'],
    const ServerDate().fromJson,
  ),
);

Map<String, dynamic> _$CouponModelToJson(_CouponModel instance) =>
    <String, dynamic>{
      'code': instance.code,
      'discountType': instance.discountType,
      'discountValue': instance.discountValue,
      'maxUses': instance.maxUses,
      'expiryDate': _$JsonConverterToJson<String, DateTime>(
        instance.expiryDate,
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
