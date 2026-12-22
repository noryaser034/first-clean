import 'dart:ui';

import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/app_checkbox_row.dart';
import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/features/cart/presentation/cart_strings.dart';
import 'package:first_clean/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:first_clean/features/catalog/presentation/pages/home_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../support/auth_driver.dart';
import '../../support/cart_driver.dart';
import '../../support/checkout_fixtures.dart';

void main() {
  late CheckoutBackend backend;

  setUp(() => backend = configureCheckout());
  tearDown(getIt.reset);

  Future<void> openDynamicCart(WidgetTester tester) async {
    await open(tester);
    tester.element(find.byType(HomePage)).read<CartCubit>()
      ..add(cartLine(1, 25, 2))
      ..add(cartLine(3, 0, 1).copyWith(isDynamicPrice: true));
    getIt<GoRouter>().go(Routes.cart);
    await tester.pumpAndSettle();
  }

  PrimaryButton button(WidgetTester tester) =>
      tester.widget<PrimaryButton>(find.byType(PrimaryButton));

  testWidgets('shows the later price and totals the fixed lines only', (
    tester,
  ) async {
    await openDynamicCart(tester);
    expect(find.text(AppStrings.pricedLater), findsOneWidget);
    expect(find.text('50 ج'), findsNWidgets(3));
    expect(find.text(CartStrings.pendingPrices), findsOneWidget);
  });

  testWidgets('confirm waits for the agreement and then sends true', (
    tester,
  ) async {
    await openDynamicCart(tester);
    expect(find.text(CartStrings.agreeDynamic), findsOneWidget);
    expect(button(tester).onPressed, isNull);
    await tester.tap(find.byType(PrimaryButton), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(backend.orders, isEmpty);
    await tester.ensureVisible(find.byType(AppCheckboxRow));
    await tester.tap(find.byType(AppCheckboxRow));
    await tester.pump();
    expect(button(tester).onPressed, isNotNull);
    await submit(tester);
    expect(backend.orders.single, {
      'addressID': 5,
      'couponCode': '',
      'items': [
        {'itemServiceID': 1, 'quantity': 2},
        {'itemServiceID': 3, 'quantity': 1},
      ],
      'agreedToDynamicPricing': true,
    });
  });

  testWidgets('a cart without dynamic lines shows no agreement', (
    tester,
  ) async {
    await openCart(tester);
    expect(find.text(CartStrings.agreeDynamic), findsNothing);
    expect(find.text(CartStrings.pendingPrices), findsNothing);
    expect(button(tester).onPressed, isNotNull);
  });

  testWidgets('the dynamic cart fits a small screen with large text', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await open(tester);
    tester.view.physicalSize = const Size(320, 568);
    addTearDown(tester.view.resetPhysicalSize);
    await openDynamicCart(tester);
    expect(tester.takeException(), isNull);
  });
}
