import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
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
