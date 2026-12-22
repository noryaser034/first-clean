import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/status_option.dart';
import 'package:first_clean/core/widgets/status_picker_option.dart';
import 'package:first_clean/core/widgets/status_select.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/order_status_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_backend.dart';
import '../../support/admin_driver.dart';
import '../../support/auth_driver.dart';
import '../../support/checkout_fixtures.dart';

import 'dart:async';

void main() {
  late AdminBackend backend;

  setUp(() => backend = configureAdmin());
  tearDown(getIt.reset);

  Finder select(int index) => find.byType(StatusSelect).at(index);

  String shown(WidgetTester tester, int index) =>
      tester.widget<StatusSelect>(select(index)).statusName;

  Future<void> choose(WidgetTester tester, int index, String status) async {
    await tester.tap(select(index));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(PopupMenuItem<StatusOption>, status));
    await tester.pumpAndSettle();
  }

  final orderStatus = find.byType(OrderStatusPicker);

  String orderStatusShown(WidgetTester tester) =>
      tester.widget<OrderStatusPicker>(orderStatus).statusName;

  Future<void> chooseOrderStatus(WidgetTester tester, String status) async {
    await tester.tap(orderStatus);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(StatusPickerOption, status));
    await tester.pumpAndSettle();
  }

  testWidgets('shows an online order with its customer', (tester) async {
    await open(tester);
    await visit(tester, Routes.adminOrder(104));
    for (final text in [
      'طلب #104',
      'محمد علي',
      '01012345678',
      'الدقي · شارع 5 · عمارة 12',
      'قميص · غسيل وكوي',
      '2 × 25 ج = 50 ج · تسليم 30 نوفمبر',
      '58.50 ج',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
    expect(find.widgetWithText(AppBar, AppStrings.online), findsOneWidget);
    expect(find.byType(StatusSelect), findsNWidgets(2));
    expect(orderStatus, findsOneWidget);
  });

  testWidgets('never guesses between several addresses', (tester) async {
    backend.addresses.add(addressJson(6));
    await open(tester);
    await visit(tester, Routes.adminOrder(104));
    expect(find.text('عناوين العميل: 2'), findsOneWidget);
  });

  testWidgets('shows an offline customer by number', (tester) async {
    await open(tester);
    await visit(tester, Routes.adminOrder(105));
    expect(find.text('عميل أوفلاين #8'), findsOneWidget);
    expect(find.widgetWithText(AppBar, AppStrings.offline), findsOneWidget);
    expect(
      backend.requests.where((request) => request.$2.contains('Persons')),
      isEmpty,
    );
  });

  testWidgets('retries the customer alone', (tester) async {
    backend.failing.add(Endpoints.adminPerson(12));
    await open(tester);
    await visit(tester, Routes.adminOrder(104));
    backend.failing.clear();
    await tester.tap(find.text(AdminOrderStrings.customerFailed));
    await tester.pumpAndSettle();
    expect(find.text('محمد علي'), findsOneWidget);
  });

  testWidgets('changes the order and refreshes the list', (tester) async {
    await open(tester);
    await visit(tester, Routes.adminOrder(104));
    final loads = backend.count(Endpoints.adminOrders);
    await chooseOrderStatus(tester, 'جاري التسليم');
    expect(orderStatusShown(tester), 'جاري التسليم');
    expect(backend.sentTo(Endpoints.adminUpdateOrderStatus), {
      'orderID': 104,
      'statusID': 3,
    });
    expect(backend.count(Endpoints.adminOrders), loads + 1);
  });

  testWidgets('changes one item at once and rolls it back', (tester) async {
    backend
      ..gate = Completer()
      ..failing.add(Endpoints.adminUpdateItemStatus);
    await open(tester);
    await visit(tester, Routes.adminOrder(104));
    await choose(tester, 0, 'تم الكي');
    expect(shown(tester, 0), 'تم الكي');
    expect(tester.widget<StatusSelect>(select(0)).onSelected, isNull);
    expect(tester.widget<StatusSelect>(select(1)).onSelected, isNotNull);
    backend.gate!.complete();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(shown(tester, 0), 'قيد الغسيل');
    expect(shown(tester, 1), 'تم الانتهاء');
    expect(find.text(AppStrings.serverError), findsOneWidget);
    expect(backend.sentTo(Endpoints.adminUpdateItemStatus), {
      'orderItemID': 201,
      'statusID': 3,
    });
  });
}
