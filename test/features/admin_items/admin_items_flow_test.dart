import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/app_checkbox_row.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/expanded_item_card.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/item_picker_tile.dart';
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

  Map<String, Object?> catalogWith(String name) => {
    'isSuccess': true,
    'data': [
      {'itemID': 99, 'itemName': name, 'services': <Object>[]},
    ],
    'errorCode': null,
    'message': 'ok',
  };

  testWidgets('picks a catalog item, creates it, opens its services', (
    tester,
  ) async {
    await openItems(tester);
    await tester.tap(find.byTooltip(AdminItemStrings.newItem));
    await tester.pumpAndSettle();
    expect(find.text(AdminItemStrings.pickTitle), findsOneWidget);
    expect(find.text(AdminItemStrings.exists), findsWidgets);
    await tester.tap(find.text('تيشيرت'));
    await tester.pump();
    catalog = useCatalog(body: catalogWith('تيشيرت'));
    await tester.tap(find.text(AdminItemStrings.addItem('تيشيرت')));
    await tester.pumpAndSettle();
    expect(backend.sentTo(Endpoints.adminCreateItem), {'itemName': 'تيشيرت'});
    expect(refreshed(), isTrue);
    expect(find.text(AdminItemStrings.pickTitle), findsNothing);
    expect(
      find.text(AdminItemStrings.newServiceTitle('تيشيرت')),
      findsOneWidget,
    );
  });

  testWidgets('the picker fits a small screen with large text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await openItems(tester);
    tester.view.physicalSize = const Size(320, 568);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(AdminItemStrings.newItem));
    await tester.pumpAndSettle();
    expect(find.text(AdminItemStrings.pickTitle), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an existing catalog item cannot be picked', (tester) async {
    await openItems(tester);
    await tester.tap(find.byTooltip(AdminItemStrings.newItem));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ItemPickerTile, 'قميص'));
    await tester.pump();
    expect(find.text(AdminItemStrings.addItem('قميص')), findsNothing);
    expect(backend.sentTo(Endpoints.adminCreateItem), isNull);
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
      'isDynamicPrice': false,
    });
    expect(refreshed(), isTrue);
  });

  final dynamicBox = find.widgetWithText(
    AppCheckboxRow,
    AdminItemStrings.dynamicPrice,
  );

  testWidgets('a dynamic service is sent and accepts price zero', (
    tester,
  ) async {
    await openItems(tester);
    await tester.tap(find.text(AdminItemStrings.addService));
    await tester.pumpAndSettle();
    expect(dynamicBox, findsOneWidget);
    await tester.tap(dynamicBox);
    await tester.pump();
    await fill(tester, ['تنظيف سجاد', '0', '2']);
    await save(tester);
    expect(find.text(AdminItemStrings.invalidPrice), findsNothing);
    expect(backend.sentTo(Endpoints.adminCreateService), {
      'itemID': 1,
      'serviceName': 'تنظيف سجاد',
      'price': 0.0,
      'durationDays': 2,
      'isDynamicPrice': true,
    });
  });

  testWidgets('switches an edited service to dynamic', (tester) async {
    await openItems(tester);
    await tester.tap(find.byTooltip(AdminItemStrings.editService).last);
    await tester.pumpAndSettle();
    expect(tester.widget<AppCheckboxRow>(dynamicBox).isChecked, isFalse);
    await tester.tap(dynamicBox);
    await tester.pump();
    await save(tester);
    expect(backend.sentTo(Endpoints.adminUpdateService), {
      'itemServiceID': 2,
      'price': 15.0,
      'durationDays': 1,
      'isDynamicPrice': true,
    });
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
      'isDynamicPrice': false,
    });
    expect(refreshed(), isTrue);
  });
}
