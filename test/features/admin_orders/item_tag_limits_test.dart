import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_tag_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_backend.dart';
import '../../support/admin_driver.dart';
import '../../support/auth_driver.dart';

void main() {
  late AdminBackend backend;

  setUp(() => backend = configureAdmin());
  tearDown(getIt.reset);

  Future<void> openSheet(WidgetTester tester) async {
    await open(tester);
    await visit(tester, Routes.adminOrder(104));
    await tester.tap(find.text(AdminTagStrings.assign).first);
    await tester.pumpAndSettle();
  }

  Future<void> addCode(WidgetTester tester, String code) async {
    await tester.enterText(find.byType(TextFormField), code);
    await tester.tap(find.text(AdminTagStrings.add));
    await tester.pumpAndSettle();
  }

  testWidgets('a code of exactly the maximum length is sent', (tester) async {
    final code = 'A' * AdminTagStrings.maxLength;
    await openSheet(tester);
    await addCode(tester, code);
    expect(AdminTagStrings.maxLength, 50);
    expect(backend.sentTo(Endpoints.adminCreateTag), {'tagCode': code});
    expect(find.text(AdminTagStrings.tagTooLong), findsNothing);
  });

  testWidgets('a code one over the maximum is refused without a request', (
    tester,
  ) async {
    await openSheet(tester);
    await addCode(tester, 'A' * (AdminTagStrings.maxLength + 1));
    expect(find.text(AdminTagStrings.tagTooLong), findsOneWidget);
    expect(backend.count(Endpoints.adminCreateTag), 0);
  });

  testWidgets('spaces only show the required message without a request', (
    tester,
  ) async {
    await openSheet(tester);
    await addCode(tester, '     ');
    expect(find.text(AdminTagStrings.tagRequired), findsOneWidget);
    expect(backend.count(Endpoints.adminCreateTag), 0);
  });

  testWidgets('retry after a failed load asks the server again', (
    tester,
  ) async {
    backend.failing.add(Endpoints.adminAvailableTags);
    await openSheet(tester);
    final failedLoads = backend.count(Endpoints.adminAvailableTags);
    expect(find.text(AppStrings.retry), findsOneWidget);
    backend.failing.clear();
    await tester.tap(find.text(AppStrings.retry));
    await tester.pumpAndSettle();
    expect(backend.count(Endpoints.adminAvailableTags), failedLoads + 1);
    expect(find.text(AppStrings.retry), findsNothing);
  });

  testWidgets('a created code reloads the list', (tester) async {
    await openSheet(tester);
    final loads = backend.count(Endpoints.adminAvailableTags);
    await addCode(tester, 'C1');
    expect(backend.count(Endpoints.adminAvailableTags), loads + 1);
  });
}
