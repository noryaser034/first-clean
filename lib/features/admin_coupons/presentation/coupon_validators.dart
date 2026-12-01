import 'package:first_clean/core/utils/number_input.dart';
import 'package:first_clean/core/utils/validators.dart';
import 'package:first_clean/features/admin_coupons/domain/entities/discount_type.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_strings.dart';

abstract final class CouponValidators {
  static const _maxPercentage = 100;
  static final _space = RegExp(r'\s');

  static String? code(String? value) =>
      Validators.filled(value, CouponStrings.requiredCode) ??
      (value!.trim().contains(_space) ? CouponStrings.invalidCode : null);

  static String? value(String? text, DiscountType type) {
    final value = NumberInput.toDecimal(text ?? '');
    if (value == null || value <= 0) return CouponStrings.invalidValue;
    return type == DiscountType.percentage && value > _maxPercentage
        ? CouponStrings.invalidPercentage
        : null;
  }

  static String? maxUses(String? text) {
    if (text == null || text.trim().isEmpty) return null;
    final uses = NumberInput.toInteger(text);
    return uses != null && uses > 0 ? null : CouponStrings.invalidMaxUses;
  }

  static String? expiry(DateTime? expiry) =>
      expiry == null || expiry.isAfter(DateTime.now())
      ? null
      : CouponStrings.pastExpiry;
}
