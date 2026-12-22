import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/edit_price_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_backend.dart';
import '../../support/admin_driver.dart';
import '../../support/auth_driver.dart';
import '../../support/catalog_fixtures.dart';

Map<String, Object?> _catalog({required bool isDynamic}) => {
  'isSuccess': true,
  'data': [
    {
      'itemID': 1,
      'itemName': 'قميص',
      'services': [
        {
          'itemServiceID': 1,
          'serviceName': 'غسيل وكوي',
          'price': 25,
          'durationDays': 2,
          'isDynamicPrice': isDynamic,
        },
      ],
    },
    {
      'itemID': 2,
      'itemName': 'بنطلون',
      'services': [
        {
          'itemServiceID': 2,
          'serviceName': 'كوي فقط',
          'price': 15,
          'durationDays': 1,
          'isDynamicPrice': false,
        },
      ],
    },
  ],
  'errorCode': null,
  'message': 'ok',
};

void main() {
  late AdminBackend backend;

  setUp(() => backend = configureAdmin());
  tearDown(getIt.reset);

  final priceField = find.byType(TextFormField);

  Future<void> openOrder(WidgetTester tester, int id) async {
    await open(tester);
    await visit(tester, Routes.adminOrder(id));
  }

  testWidgets('only a dynamic line offers a price update', (tester) async {
    useCatalog(body: _catalog(isDynamic: true));
    await openOrder(tester, 104);
    expect(find.byType(EditPriceButton), findsOneWidget);
    expect(find.text(AdminOrderStrings.updatePrice), findsOneWidget);
  });

  testWidgets('a fixed price line has no price update', (tester) async {
    useCatalog(body: _catalog(isDynamic: false));
    await openOrder(tester, 104);
    expect(find.byType(EditPriceButton), findsNothing);
  });

  testWidgets('no price update when the catalog cannot be read', (
    tester,
  ) async {
    useCatalog(status: 500, body: {'message': 'boom'});
    await openOrder(tester, 104);
    expect(find.byType(EditPriceButton), findsNothing);
  });

  testWidgets('an offline order can update a dynamic line too', (tester) async {
    useCatalog(body: _catalog(isDynamic: true));
    await openOrder(tester, 105);
    expect(find.byType(EditPriceButton), findsOneWidget);
  });

  testWidgets('saves the price and reloads the order and the list', (
    tester,
  ) async {
    useCatalog(body: _catalog(isDynamic: true));
    await openOrder(tester, 104);
    final details = backend.count(Endpoints.adminOrderDetails(104));
    final list = backend.count(Endpoints.adminOrders);
    await tester.tap(find.text(AdminOrderStrings.updatePrice));
    await tester.pumpAndSettle();
    await tester.enterText(priceField, '٠');
    await tester.tap(find.text(AdminOrderStrings.savePrice));
    await tester.pumpAndSettle();
    expect(find.text(AdminOrderStrings.invalidPrice), findsOneWidget);
    expect(backend.count(Endpoints.adminUpdateItemPrice), 0);
    await tester.enterText(priceField, '١٢٠٫٥');
    await tester.tap(find.text(AdminOrderStrings.savePrice));
    await tester.pumpAndSettle();
    expect(backend.sentTo(Endpoints.adminUpdateItemPrice), {
      'orderID': 104,
      'orderItemID': 201,
      'newPrice': 120.5,
    });
    expect(find.text(AdminOrderStrings.savePrice), findsNothing);
    expect(backend.count(Endpoints.adminOrderDetails(104)), details + 1);
    expect(backend.count(Endpoints.adminOrders), list + 1);
  });

  testWidgets('keeps the sheet open and shows the server message', (
    tester,
  ) async {
    useCatalog(body: _catalog(isDynamic: true));
    backend.rejecting[Endpoints.adminUpdateItemPrice] = 'Failed to update';
    await openOrder(tester, 104);
    await tester.tap(find.text(AdminOrderStrings.updatePrice));
    await tester.pumpAndSettle();
    await tester.enterText(priceField, '90');
    await tester.tap(find.text(AdminOrderStrings.savePrice));
    await tester.pumpAndSettle();
    expect(find.text('Failed to update'), findsOneWidget);
    expect(find.text(AdminOrderStrings.savePrice), findsOneWidget);
  });
}
