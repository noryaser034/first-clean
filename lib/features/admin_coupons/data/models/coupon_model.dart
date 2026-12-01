import 'package:first_clean/core/utils/server_date.dart';
import 'package:first_clean/features/admin_coupons/domain/entities/coupon.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'coupon_model.freezed.dart';
part 'coupon_model.g.dart';

@freezed
abstract class CouponModel with _$CouponModel {
  const factory CouponModel({
    required String code,
    required String discountType,
    required double discountValue,
    int? maxUses,
    @ServerDate() DateTime? expiryDate,
  }) = _CouponModel;

  factory CouponModel.fromEntity(Coupon coupon) => CouponModel(
    code: coupon.code,
    discountType: coupon.type.apiName,
    discountValue: coupon.value,
    maxUses: coupon.maxUses,
    expiryDate: coupon.expiry,
  );

  factory CouponModel.fromJson(Map<String, dynamic> json) =>
      _$CouponModelFromJson(json);
}
