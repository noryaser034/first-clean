import 'package:first_clean/features/admin_coupons/domain/entities/discount_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'coupon.freezed.dart';

@freezed
abstract class Coupon with _$Coupon {
  const factory Coupon({
    required String code,
    required DiscountType type,
    required double value,
    int? maxUses,
    DateTime? expiry,
  }) = _Coupon;
}
