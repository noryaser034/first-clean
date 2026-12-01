import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/app_chip.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_order_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_backend.dart';
import '../../support/admin_driver.dart';
import '../../support/auth_driver.dart';

void main() {
  late AdminBackend backend;

  setUp(() => backend = configureAdmin());
  tearDown(getIt.reset);

  List<int> shown(WidgetTester tester) => [
    for (final card in tester.widgetList<AdminOrderCard>(
      find.byType(AdminOrderCard),
    ))
      card.order.orderID,
  ];

  testWidgets('lists the newest orders with counts', (tester) async {
    await open(tester);
    expect(shown(tester), [105, 104, 103, 102, 101]);
    expect(find.text('5 طلب · 2 قيد الانتظار'), findsOneWidget);
  });

  testWidgets('filters by source and status', (tester) async {
    await open(tester);
    await tester.tap(find.text(AppStrings.offline).first);
    await tester.pump();
    expect(shown(tester), [105, 102]);
    await tester.ensureVisible(find.widgetWithText(AppChip, 'تم التسليم'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(AppChip, 'تم التسليم'));
    await tester.pump();
    expect(find.text(AdminOrderStrings.noMatchTitle), findsOneWidget);
    await tester.tap(find.text(AdminOrderStrings.all));
    await tester.pump();
    expect(shown(tester), [101]);
    await tester.ensureVisible(find.text(AdminOrderStrings.allStatuses));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AdminOrderStrings.allStatuses));
    await tester.pump();
    expect(shown(tester), hasLength(5));
  });

  testWidgets('searches by order number', (tester) async {
    await open(tester);
    await tester.tap(find.byTooltip(AdminOrderStrings.search));
    await tester.pump();
    await tester.enterText(find.byType(TextField), '١٠٣');
    await tester.pump();
    expect(shown(tester), [103]);
    await tester.tap(find.byTooltip(AdminOrderStrings.closeSearch));
    await tester.pump();
    expect(shown(tester), hasLength(5));
  });

  testWidgets('keeps the orders when the statuses fail', (tester) async {
    backend.failing.add(Endpoints.adminOrderStatuses);
    await open(tester);
    expect(shown(tester), hasLength(5));
    expect(find.byType(AppChip), findsOneWidget);
  });

  testWidgets('shows an error and retries', (tester) async {
    backend.failing.add(Endpoints.adminOrders);
    await open(tester);
    expect(find.text(AppStrings.serverError), findsOneWidget);
    backend.failing.clear();
    await tester.ensureVisible(find.text(AppStrings.retry));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppStrings.retry));
    await tester.pumpAndSettle();
    expect(shown(tester), hasLength(5));
  });

  testWidgets('shows the empty state', (tester) async {
    backend.orders.clear();
    await open(tester);
    expect(find.text(AdminOrderStrings.emptyTitle), findsOneWidget);
  });

  testWidgets('fits a small screen with large text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await open(tester);
    tester.view.physicalSize = const Size(320, 568);
    for (final route in [
      Routes.adminOrders,
      Routes.adminOrder(104),
      Routes.adminOfflineOrder,
    ]) {
      await visit(tester, route);
      expect(tester.takeException(), isNull, reason: route);
    }
  });
}
