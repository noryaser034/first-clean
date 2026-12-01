import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/config/validation_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/widgets/app_select.dart';
import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/pages/admin_order_page.dart';
import 'package:first_clean/features/admin_orders/presentation/pages/admin_orders_page.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/offline_line_card.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/domain/entities/item_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_backend.dart';
import '../../support/admin_driver.dart';
import '../../support/auth_driver.dart';

void main() {
  late AdminBackend backend;

  setUp(() => backend = configureAdmin());
  tearDown(getIt.reset);

  Future<void> openForm(WidgetTester tester) async {
    await open(tester);
    await tester.tap(find.text(AdminOrderStrings.newOffline));
    await tester.pumpAndSettle();
  }

  Future<void> add(WidgetTester tester) async {
    await tester.tap(find.text(OfflineOrderStrings.add));
    await tester.pump();
  }

  Future<void> pick<T>(WidgetTester tester, String from, String to) async {
    await tester.tap(find.widgetWithText(AppSelect<T>, from));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(PopupMenuItem<T>, to));
    await tester.pumpAndSettle();
  }

  testWidgets('needs a name and one item', (tester) async {
    await openForm(tester);
    await submit(tester);
    expect(find.text(OfflineOrderStrings.requiredName), findsOneWidget);
    await fill(tester, ['أحمد', '123']);
    await submit(tester);
    expect(find.text(ValidationStrings.invalidPhone), findsOneWidget);
    await fill(tester, ['أحمد', '']);
    await submit(tester);
    expect(find.text(OfflineOrderStrings.requiredLines), findsOneWidget);
    expect(backend.count(Endpoints.adminCreateOfflineOrder), 0);
  });

  testWidgets('hides service zero and items without services', (tester) async {
    await openForm(tester);
    expect(find.text('غسيل فقط'), findsOneWidget);
    await tester.tap(find.byType(AppSelect<ItemService>));
    await tester.pumpAndSettle();
    expect(find.text('غسيل وكوي'), findsNothing);
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(AppSelect<Item>));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(PopupMenuItem<Item>, 'شال'), findsNothing);
  });

  testWidgets('creates the order and opens its details', (tester) async {
    await openForm(tester);
    await fill(tester, ['أحمد محمد', '', '']);
    await add(tester);
    await add(tester);
    await add(tester);
    expect(find.text('غسيل فقط × 3'), findsOneWidget);
    await pick<Item>(tester, 'قميص', 'فستان');
    await add(tester);
    expect(find.text('90 ج'), findsOneWidget);
    expect(find.text('الإجمالي · 4 قطع'), findsOneWidget);
    await submit(tester);
    expect(backend.sentTo(Endpoints.adminCreateOfflineOrder), {
      'fullName': 'أحمد محمد',
      'phoneNumber': '',
      'address': '',
      'items': [
        {'itemServiceID': 1, 'quantity': 3},
        {'itemServiceID': 10, 'quantity': 1},
      ],
    });
    expect(find.byType(AdminOrderPage), findsOneWidget);
    expect(find.text('طلب #105'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(AdminOrdersPage), findsOneWidget);
  });

  testWidgets('removes a line and keeps the form after a failure', (
    tester,
  ) async {
    backend.failing.add(Endpoints.adminCreateOfflineOrder);
    await openForm(tester);
    await fill(tester, ['أحمد محمد', '01099887766', 'المهندسين']);
    await add(tester);
    await pick<ItemService>(tester, 'غسيل فقط', 'كوي فقط');
    await add(tester);
    await tester.tap(find.byTooltip(OfflineOrderStrings.remove).first);
    await tester.pump();
    expect(find.byType(OfflineLineCard), findsOneWidget);
    await tester.tap(find.byType(PrimaryButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text(AppStrings.serverError), findsOneWidget);
    expect(find.text('أحمد محمد'), findsOneWidget);
    expect(find.byType(OfflineLineCard), findsOneWidget);
  });
}
