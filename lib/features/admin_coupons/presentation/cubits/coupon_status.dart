import 'package:first_clean/core/error/failure.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'coupon_status.freezed.dart';

@freezed
sealed class CouponStatus with _$CouponStatus {
  const factory CouponStatus.editing() = CouponEditing;
  const factory CouponStatus.saving() = CouponSaving;
  const factory CouponStatus.saved() = CouponSaved;
  const factory CouponStatus.failed(Failure failure) = CouponFailed;
}
