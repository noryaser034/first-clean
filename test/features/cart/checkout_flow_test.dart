import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/customer_bottom_nav.dart';
import 'package:first_clean/features/addresses/presentation/address_strings.dart';
import 'package:first_clean/features/addresses/presentation/widgets/address_card.dart';
import 'package:first_clean/features/cart/presentation/cart_strings.dart';
import 'package:first_clean/features/cart/presentation/widgets/cart_line_card.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../support/auth_driver.dart';
import '../../support/cart_driver.dart';
import '../../support/checkout_fixtures.dart';

void main() {
  late CheckoutBackend backend;

  setUp(() => backend = configureCheckout());
  tearDown(getIt.reset);

  Finder selected(int id) => find.byWidgetPredicate(
    (widget) =>
        widget is AddressCard &&
        widget.isSelected &&
        widget.address.addressID == id,
  );

  testWidgets('places an order and shows the server totals', (tester) async {
    await openCart(tester);
    expect(find.byType(CustomerBottomNav), findsNothing);
    expect(find.text('65 ج'), findsNWidgets(2));
    expect(selected(5), findsOneWidget);
    await submit(tester);
    expect(backend.orders.single, {
      'addressID': 5,
      'couponCode': '',
      'items': [
        {'itemServiceID': 1, 'quantity': 2},
        {'itemServiceID': 2, 'quantity': 1},
      ],
      'agreedToDynamicPricing': false,
    });
    for (final text in [
      AppStrings.orderSuccess,
      '#104',
      '65 ج',
      '− 6.50 ج',
      '58.50 ج',
      'أقرب تسليم متوقع: الأحد 29 نوفمبر',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
    await tester.ensureVisible(find.text(OrderStrings.backHome));
    await tester.tap(find.text(OrderStrings.backHome));
    await tester.pumpAndSettle();
    getIt<GoRouter>().go(Routes.cart);
    await tester.pumpAndSettle();
    expect(find.text(CartStrings.emptyTitle), findsOneWidget);
  });

  testWidgets('adds an address and selects it', (tester) async {
    await openCart(tester);
    await tester.tap(find.text(CartStrings.newAddress));
    await tester.pumpAndSettle();
    await submit(tester);
    expect(find.text(AddressStrings.requiredArea), findsOneWidget);
    await fill(tester, ['الدقي', 'شارع', '12', '4', '01012345678', '']);
    await submit(tester);
    expect(selected(9), findsOneWidget);
    expect(find.text('عمارة 12 · شقة 4 · مترو'), findsOneWidget);
  });

  testWidgets('removes a line by swiping and goes back home', (tester) async {
    await openCart(tester);
    await tester.drag(find.byType(CartLineCard).first, const Offset(380, 0));
    await tester.pumpAndSettle();
    expect(find.byType(CartLineCard), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(CustomerBottomNav), findsOneWidget);
  });

  testWidgets('fits a small screen with large text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await openCart(tester);
    tester.view.physicalSize = const Size(320, 568);
    for (final route in [
      Routes.cart,
      Routes.cartNewAddress,
      Routes.orderSuccess(104),
    ]) {
      getIt<GoRouter>().go(route);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: route);
    }
  });
}
