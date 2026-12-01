import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/expanded_item_card.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/service_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_backend.dart';
import '../../support/admin_driver.dart';
import '../../support/auth_driver.dart';
import '../../support/catalog_fixtures.dart';
import '../../support/fake_adapter.dart';

void main() {
  late AdminBackend backend;
  late FakeAdapter catalog;

  setUp(() {
    backend = configureAdmin();
    catalog = useCatalog();
  });
  tearDown(getIt.reset);

  Future<void> openItems(WidgetTester tester) async {
    await open(tester);
    await visit(tester, Routes.adminItems);
    catalog.sent.clear();
  }

  bool refreshed() => catalog.sent.containsKey(Endpoints.userItems);

  Future<void> save(WidgetTester tester) async {
    await tester.tap(find.text(AdminItemStrings.save));
    await tester.pumpAndSettle();
  }

  testWidgets('shows the hidden service and one open item', (tester) async {
    await openItems(tester);
    expect(find.byType(ExpandedItemCard), findsOneWidget);
    expect(find.byType(ServiceRow), findsNWidgets(3));
    expect(find.text(AdminItemStrings.hiddenService), findsOneWidget);
    expect(find.text('1 خدمة · 30 ج'), findsOneWidget);
    await tester.tap(find.text('فستان'));
    await tester.pumpAndSettle();
    expect(find.byType(ServiceRow), findsOneWidget);
    await tester.tap(find.text('فستان'));
    await tester.pumpAndSettle();
    expect(find.byType(ExpandedItemCard), findsNothing);
  });

  testWidgets('creates an item and refreshes', (tester) async {
    await openItems(tester);
    await tester.tap(find.byTooltip(AdminItemStrings.newItem));
    await tester.pumpAndSettle();
    await save(tester);
    expect(find.text(AdminItemStrings.requiredName), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), ' جاكيت ');
    await save(tester);
    expect(backend.sentTo(Endpoints.adminCreateItem), {'itemName': 'جاكيت'});
    expect(find.text(AdminItemStrings.save), findsNothing);
    expect(refreshed(), isTrue);
  });

  testWidgets('adds a service to the open item', (tester) async {
    await openItems(tester);
    await tester.tap(find.text(AdminItemStrings.addService));
    await tester.pumpAndSettle();
    await fill(tester, ['تنظيف جاف', '٠', '0']);
    await save(tester);
    expect(find.text(AdminItemStrings.invalidPrice), findsOneWidget);
    expect(find.text(AdminItemStrings.invalidDays), findsOneWidget);
    await fill(tester, ['تنظيف جاف', '١٢٠٫٥', '3']);
    await save(tester);
    expect(backend.sentTo(Endpoints.adminCreateService), {
      'itemID': 1,
      'serviceName': 'تنظيف جاف',
      'price': 120.5,
      'durationDays': 3,
    });
    expect(refreshed(), isTrue);
  });

  testWidgets('edits a service and shows the server message', (tester) async {
    backend.rejecting[Endpoints.adminUpdateService] = 'Service not found';
    await openItems(tester);
    await tester.tap(find.byTooltip(AdminItemStrings.editService).last);
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextFormField, '15'), findsOneWidget);
    catalog.sent.clear();
    await fill(tester, ['18', '2']);
    await save(tester);
    expect(find.text('Service not found'), findsOneWidget);
    expect(refreshed(), isFalse);
    backend.rejecting.clear();
    await save(tester);
    expect(backend.sentTo(Endpoints.adminUpdateService), {
      'itemServiceID': 2,
      'price': 18.0,
      'durationDays': 2,
    });
    expect(refreshed(), isTrue);
  });

  testWidgets('deletes only after confirming', (tester) async {
    await openItems(tester);
    await tester.tap(find.byTooltip(AdminItemStrings.deleteItem));
    await tester.pumpAndSettle();
    expect(find.text('تحذف قميص؟'), findsOneWidget);
    await tester.tap(find.text(AdminItemStrings.cancel));
    await tester.pumpAndSettle();
    expect(backend.count(Endpoints.adminDeleteItem(1)), 0);
    await tester.tap(find.byTooltip(AdminItemStrings.deleteItem));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AdminItemStrings.delete));
    await tester.pumpAndSettle();
    expect(backend.count(Endpoints.adminDeleteItem(1)), 1);
    expect(find.byType(AlertDialog), findsNothing);
    expect(refreshed(), isTrue);
  });

  testWidgets('shows the empty state', (tester) async {
    useCatalog(body: {'isSuccess': true, 'data': <Object>[]});
    await open(tester);
    await visit(tester, Routes.adminItems);
    expect(find.text(AdminItemStrings.emptyTitle), findsOneWidget);
  });
}
