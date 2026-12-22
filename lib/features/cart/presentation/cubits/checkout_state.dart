import 'package:first_clean/features/cart/presentation/cubits/checkout_status.dart';
import 'package:first_clean/features/cart/presentation/cubits/coupon_stage.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'checkout_state.freezed.dart';

@freezed
abstract class CheckoutState with _$CheckoutState {
  const CheckoutState._();

  const factory CheckoutState({
    @Default('') String couponCode,
    @Default(CouponStage.editing) CouponStage couponStage,
    @Default(CheckoutStatus.idle()) CheckoutStatus status,
    @Default(false) bool agreedToDynamicPricing,
  }) = _CheckoutState;

  bool get hasCoupon => couponCode.isNotEmpty;

  bool get isBusy => status is CheckoutSubmitting || status is CheckoutPlaced;
}
