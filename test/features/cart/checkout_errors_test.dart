import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/features/addresses/presentation/address_strings.dart';
import 'package:first_clean/features/cart/presentation/cart_strings.dart';
import 'package:first_clean/features/cart/presentation/widgets/coupon_field.dart';
import 'package:first_clean/features/orders/domain/order_errors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/auth_driver.dart';
import '../../support/cart_driver.dart';
import '../../support/checkout_fixtures.dart';

void main() {
  late CheckoutBackend backend;

  setUp(() => backend = configureCheckout());
  tearDown(getIt.reset);

  testWidgets('shows a rejected coupon in arabic', (tester) async {
    backend.orderReply = (
      status: 400,
      body: {'message': OrderErrors.invalidCoupon, 'data': null},
    );
    await openCart(tester);
    await tester.ensureVisible(find.byType(CouponField));
    await tester.enterText(find.byType(TextField), 'WRONG');
    await tester.pump();
    await tester.tap(find.text(CartStrings.applyCoupon));
    await tester.pump();
    expect(find.text(CartStrings.couponApplied), findsOneWidget);
    await tester.tap(find.byType(PrimaryButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text(CartStrings.invalidCoupon), findsOneWidget);
    expect(find.text(CartStrings.couponRejected), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await tester.ensureVisible(find.text(CartStrings.cancelCoupon));
    await tester.tap(find.text(CartStrings.cancelCoupon));
    await tester.pumpAndSettle();
    expect(find.byType(CouponField), findsOneWidget);
  });

  testWidgets('asks for an address before ordering', (tester) async {
    backend.addresses.clear();
    await openCart(tester);
    expect(find.text(AddressStrings.emptyTitle), findsOneWidget);
    await submit(tester);
    expect(find.text(CartStrings.chooseAddress), findsOneWidget);
    expect(backend.orders, isEmpty);
  });
}
