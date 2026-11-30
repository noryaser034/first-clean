import 'package:dio/dio.dart';
import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/customer_bottom_nav.dart';
import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/features/addresses/presentation/address_strings.dart';
import 'package:first_clean/features/addresses/presentation/widgets/address_card.dart';
import 'package:first_clean/features/cart/presentation/cart_strings.dart';
import 'package:first_clean/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:first_clean/features/cart/presentation/widgets/cart_line_card.dart';
import 'package:first_clean/features/cart/presentation/widgets/coupon_field.dart';
import 'package:first_clean/features/catalog/presentation/pages/home_page.dart';
import 'package:first_clean/features/orders/domain/order_errors.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../support/auth_driver.dart';
import '../../support/catalog_fixtures.dart';
import '../../support/checkout_fixtures.dart';
import '../../support/fake_token.dart';
import '../../support/stored_values.dart';

void main() {
  late CheckoutBackend backend;

  setUp(() {
    configureDependencies();
    useCatalog();
    backend = CheckoutBackend();
    getIt<Dio>().httpClientAdapter = backend.adapter;
    FlutterSecureStorage.setMockInitialValues(storedValues(fakeToken('User')));
  });
  tearDown(getIt.reset);

  Future<void> openCart(WidgetTester tester) async {
    await open(tester);
    tester.element(find.byType(HomePage)).read<CartCubit>()
      ..add(cartLine(1, 25, 2))
      ..add(cartLine(2, 15, 1));
    getIt<GoRouter>().go(Routes.cart);
    await tester.pumpAndSettle();
  }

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
