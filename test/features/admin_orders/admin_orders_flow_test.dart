import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/app_chip.dart';
import 'package:first_clean/core/widgets/status_badge.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_order_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_backend.dart';
import '../../support/admin_driver.dart';
import '../../support/admin_json.dart';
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
    await tester.tap(find.text(AppStrings.online).first);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.widgetWithText(AppChip, 'تم التسليم'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(AppChip, 'تم التسليم'));
    await tester.pump();
    expect(shown(tester), [101]);
    await tester.tap(find.text(AdminOrderStrings.all).first);
    await tester.pump();
    expect(shown(tester), hasLength(5));
    expect(find.byType(AppChip), findsNothing);
    expect(find.byType(StatusBadge), findsNothing);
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

  testWidgets('keeps the orders and retries when the statuses fail', (
    tester,
  ) async {
    backend.failing.add(Endpoints.adminOrderStatuses);
    await open(tester);
    expect(shown(tester), hasLength(5));
    await tester.tap(find.text(AppStrings.online).first);
    await tester.pump();
    await tester.pumpAndSettle();
    expect(find.widgetWithText(AppChip, AppStrings.retry), findsOneWidget);
    expect(shown(tester), hasLength(3));
    backend.failing.clear();
    await tester.tap(find.widgetWithText(AppChip, AppStrings.retry));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(AppChip, AppStrings.retry), findsNothing);
    expect(find.widgetWithText(AppChip, 'جاري التسليم'), findsOneWidget);
  });

  List<String> chips(WidgetTester tester) => [
    for (final chip in tester.widgetList<AppChip>(find.byType(AppChip)))
      chip.label,
  ];

  testWidgets('each tab builds its chips from its own statuses', (
    tester,
  ) async {
    await open(tester);
    expect(chips(tester), isEmpty);
    await tester.tap(find.text(AppStrings.offline).first);
    await tester.pumpAndSettle();
    expect(chips(tester), [
      AdminOrderStrings.all,
      'جاري العمل عليه',
      'تم الانتهاء',
      'تم التسليم للعميل',
    ]);
    await tester.tap(find.text(AppStrings.online).first);
    await tester.pumpAndSettle();
    expect(chips(tester), [
      AdminOrderStrings.all,
      'جاري الاستلام',
      'تم الاستلام بواسطة المغسلة',
      'جاري التسليم',
      'تم التسليم',
    ]);
    expect(backend.count(Endpoints.adminOfflineStatuses), 1);
    expect(backend.count(Endpoints.adminOrderStatuses), 1);
  });

  testWidgets('filters the offline tab by status id and resets', (
    tester,
  ) async {
    backend.orders.add(orderJson(106, 30, 6, 'تم الانتهاء', customer: 9));
    await open(tester);
    await tester.tap(find.text(AppStrings.offline).first);
    await tester.pumpAndSettle();
    expect(shown(tester), [106, 105, 102]);
    expect(find.byType(StatusBadge), findsNWidgets(3));
    await tester.ensureVisible(find.widgetWithText(AppChip, 'تم الانتهاء'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(AppChip, 'تم الانتهاء'));
    await tester.pump();
    expect(shown(tester), [106]);
    await tester.tap(find.text(AppStrings.online).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppStrings.offline).first);
    await tester.pumpAndSettle();
    expect(shown(tester), [106, 105, 102]);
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
