import 'package:first_clean/features/admin_coupons/domain/entities/discount_type.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_strings.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const percentage = DiscountType.percentage;
  const fixed = DiscountType.fixed;

  test('a percentage stops at 100 but an amount does not', () {
    expect(CouponValidators.value('100', percentage), isNull);
    expect(CouponValidators.value('٢٠', percentage), isNull);
    expect(
      CouponValidators.value('100.5', percentage),
      CouponStrings.invalidPercentage,
    );
    expect(CouponValidators.value('150', fixed), isNull);
    for (final text in ['', '0', '-5', 'x']) {
      expect(CouponValidators.value(text, fixed), CouponStrings.invalidValue);
    }
  });

  test('the number of uses is optional', () {
    expect(CouponValidators.maxUses(''), isNull);
    expect(CouponValidators.maxUses('100'), isNull);
    for (final text in ['0', '-1', '1.5', 'x']) {
      expect(CouponValidators.maxUses(text), CouponStrings.invalidMaxUses);
    }
  });

  test('the expiry is optional and must be in the future', () {
    final now = DateTime.now();
    expect(CouponValidators.expiry(null), isNull);
    expect(
      CouponValidators.expiry(now.add(const Duration(minutes: 1))),
      isNull,
    );
    expect(
      CouponValidators.expiry(now.subtract(const Duration(minutes: 1))),
      CouponStrings.pastExpiry,
    );
  });

  test('the code has no spaces', () {
    expect(CouponValidators.code(' FIRST20 '), isNull);
    expect(CouponValidators.code('FIRST 20'), CouponStrings.invalidCode);
    expect(CouponValidators.code(' '), CouponStrings.requiredCode);
  });
}
