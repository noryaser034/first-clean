import 'package:first_clean/features/admin_coupons/domain/entities/discount_type.dart';
import 'package:first_clean/features/admin_coupons/presentation/cubits/coupon_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'coupon_form_state.freezed.dart';

@freezed
abstract class CouponFormState with _$CouponFormState {
  const CouponFormState._();

  const factory CouponFormState({
    @Default(DiscountType.percentage) DiscountType type,
    @Default(CouponStatus.editing()) CouponStatus status,
    DateTime? expiry,
  }) = _CouponFormState;

  bool get isBusy => status is CouponSaving;
}
