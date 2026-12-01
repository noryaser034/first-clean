import 'package:dio/dio.dart';
import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/customer_bottom_nav.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:first_clean/features/orders/presentation/pages/order_details_page.dart';
import 'package:first_clean/features/orders/presentation/widgets/item_delivery.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_item_card.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../support/auth_driver.dart';
import '../../support/catalog_fixtures.dart';
import '../../support/fake_token.dart';
import '../../support/orders_backend.dart';
import '../../support/stored_values.dart';

void main() {
  late OrdersBackend backend;

  setUp(() {
    configureDependencies();
    useCatalog();
    backend = OrdersBackend();
    getIt<Dio>().httpClientAdapter = backend.adapter;
    FlutterSecureStorage.setMockInitialValues(storedValues(fakeToken('User')));
  });
  tearDown(getIt.reset);

  Future<void> visit(WidgetTester tester, String route) async {
    getIt<GoRouter>().go(route);
    await tester.pumpAndSettle();
  }

  testWidgets('lists orders and opens the details', (tester) async {
    await open(tester);
    await visit(tester, Routes.orders);
    final cards = tester.widgetList<OrderCard>(find.byType(OrderCard));
    expect(cards.map((card) => card.order.orderID), [104, 98, 91]);
    expect(find.text('جاري الاستلام'), findsOneWidget);
    await tester.tap(find.text('طلب #104'));
    await tester.pumpAndSettle();
    expect(find.byType(CustomerBottomNav), findsOneWidget);
    for (final text in [
      'قميص · غسيل وكوي',
      '2 × 25 ج = 50 ج',
      'التسليم المتوقع الاثنين 30 نوفمبر',
      'قيد الغسيل',
      'Lost',
      '58.50 ج',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
    expect(find.text('تم الاستلام بواسطة المغسلة'), findsNWidgets(3));
    expect(find.byType(ItemDelivery), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(OrderCard), findsNWidgets(3));
  });

  testWidgets('refreshes by pulling and shows the empty state', (tester) async {
    await open(tester);
    await visit(tester, Routes.orders);
    backend.orders = [];
    await tester.fling(find.byType(OrderCard).first, const Offset(0, 400), 900);
    await tester.pumpAndSettle();
    expect(backend.loads, 2);
    expect(find.text(OrderStrings.emptyTitle), findsOneWidget);
  });

  testWidgets('shows an error and retries', (tester) async {
    backend.status = 500;
    await open(tester);
    await visit(tester, Routes.orders);
    expect(find.text(AppStrings.serverError), findsOneWidget);
    backend.status = 200;
    await tester.tap(find.text(AppStrings.retry));
    await tester.pumpAndSettle();
    expect(find.byType(OrderCard), findsNWidgets(3));
  });

  testWidgets('the success screen opens the order details', (tester) async {
    await open(tester);
    await visit(tester, Routes.orderSuccess(104));
    await tester.ensureVisible(find.text(OrderStrings.trackOrder));
    await tester.tap(find.text(OrderStrings.trackOrder));
    await tester.pumpAndSettle();
    expect(find.byType(OrderDetailsPage), findsOneWidget);
    expect(find.byType(OrderItemCard), findsNWidgets(2));
  });

  testWidgets('explains a missing order in arabic', (tester) async {
    await open(tester);
    await visit(tester, Routes.order(7));
    expect(find.text(OrderStrings.missingOrder), findsOneWidget);
  });

  testWidgets('fits a small screen with large text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await open(tester);
    tester.view.physicalSize = const Size(320, 568);
    for (final route in [Routes.orders, Routes.order(104)]) {
      await visit(tester, route);
      expect(tester.takeException(), isNull, reason: route);
    }
  });
}
