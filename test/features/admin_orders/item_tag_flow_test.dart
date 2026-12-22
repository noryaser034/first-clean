import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_tag_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/item_tag_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_backend.dart';
import '../../support/admin_driver.dart';
import '../../support/auth_driver.dart';

void main() {
  late AdminBackend backend;

  setUp(() => backend = configureAdmin());
  tearDown(getIt.reset);

  final assignButtons = find.text(AdminTagStrings.assign);
  final codeField = find.byType(TextFormField);
  final confirm = find.text(AdminTagStrings.confirm);

  Future<void> openSheet(WidgetTester tester, {int order = 104}) async {
    await open(tester);
    await visit(tester, Routes.adminOrder(order));
    await tester.tap(assignButtons.first);
    await tester.pumpAndSettle();
  }

  Future<void> addCode(WidgetTester tester, String code) async {
    await tester.enterText(codeField, code);
    await tester.tap(find.text(AdminTagStrings.add));
    await tester.pumpAndSettle();
  }

  bool confirmEnabled(WidgetTester tester) => tester
      .widget<FilledButton>(
        find.ancestor(of: confirm, matching: find.byType(FilledButton)),
      )
      .enabled;

  testWidgets('every item without a tag offers to link one', (tester) async {
    await open(tester);
    await visit(tester, Routes.adminOrder(104));
    expect(assignButtons, findsNWidgets(2));
    expect(find.byType(ItemTagBadge), findsNothing);
  });

  testWidgets('an offline order links tags too', (tester) async {
    await open(tester);
    await visit(tester, Routes.adminOrder(105));
    expect(assignButtons, findsNWidgets(2));
  });

  testWidgets('a linked item shows its code instead of the button', (
    tester,
  ) async {
    backend.assignedTags[201] = 'A1';
    await open(tester);
    await visit(tester, Routes.adminOrder(104));
    expect(find.byType(ItemTagBadge), findsOneWidget);
    expect(find.text('A1'), findsOneWidget);
    expect(assignButtons, findsOneWidget);
  });

  testWidgets('lists the available tags and waits for a choice', (
    tester,
  ) async {
    await openSheet(tester);
    expect(find.text('A1'), findsOneWidget);
    expect(find.text('B1'), findsOneWidget);
    expect(confirmEnabled(tester), isFalse);
    await tester.tap(find.text('B1'));
    await tester.pumpAndSettle();
    expect(confirmEnabled(tester), isTrue);
  });

  testWidgets('links the chosen tag, closes and shows the badge', (
    tester,
  ) async {
    await openSheet(tester);
    final details = backend.count(Endpoints.adminOrderDetails(104));
    await tester.tap(find.text('A1'));
    await tester.pumpAndSettle();
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    expect(backend.sentTo(Endpoints.adminAssignTag), {
      'orderItemID': 201,
      'tagID': 1,
    });
    expect(confirm, findsNothing);
    expect(backend.count(Endpoints.adminOrderDetails(104)), details + 1);
    expect(find.byType(ItemTagBadge), findsOneWidget);
    expect(find.text('A1'), findsOneWidget);
    expect(assignButtons, findsOneWidget);
  });

  testWidgets('a new code is added, selected and ready to link', (
    tester,
  ) async {
    await openSheet(tester);
    await addCode(tester, ' C1 ');
    expect(backend.sentTo(Endpoints.adminCreateTag), {'tagCode': 'C1'});
    expect(find.text('C1'), findsOneWidget);
    expect(confirmEnabled(tester), isTrue);
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    expect(backend.sentTo(Endpoints.adminAssignTag), {
      'orderItemID': 201,
      'tagID': 12,
    });
    expect(find.text('C1'), findsOneWidget);
  });

  testWidgets('a blank or too long code is not sent', (tester) async {
    await openSheet(tester);
    await addCode(tester, '   ');
    expect(find.text(AdminTagStrings.tagRequired), findsOneWidget);
    await addCode(tester, 'A' * (AdminTagStrings.maxLength + 1));
    expect(find.text(AdminTagStrings.tagTooLong), findsOneWidget);
    expect(backend.count(Endpoints.adminCreateTag), 0);
  });

  testWidgets('shows the server message for a duplicate code', (tester) async {
    backend.rejecting[Endpoints.adminCreateTag] = 'Tag already exists';
    await openSheet(tester);
    await addCode(tester, 'A1');
    expect(find.text('Tag already exists'), findsOneWidget);
    expect(find.text(AdminTagStrings.add), findsOneWidget);
    expect(confirmEnabled(tester), isFalse);
  });

  testWidgets('a failed link keeps the sheet and the choice', (tester) async {
    backend.rejecting[Endpoints.adminAssignTag] = 'Tag is taken';
    await openSheet(tester);
    await tester.tap(find.text('A1'));
    await tester.pumpAndSettle();
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    expect(find.text('Tag is taken'), findsOneWidget);
    expect(confirmEnabled(tester), isTrue);
  });

  testWidgets('no free tags invites adding a code', (tester) async {
    backend.tags.clear();
    await openSheet(tester);
    expect(find.text(AdminTagStrings.emptyTitle), findsOneWidget);
    expect(find.text(AdminTagStrings.emptyMessage), findsOneWidget);
    expect(confirmEnabled(tester), isFalse);
    await addCode(tester, 'C1');
    expect(find.text(AdminTagStrings.emptyTitle), findsNothing);
    expect(confirmEnabled(tester), isTrue);
  });

  testWidgets('a failing list shows an error and retries', (tester) async {
    backend.failing.add(Endpoints.adminAvailableTags);
    await openSheet(tester);
    expect(find.text(AppStrings.serverError), findsOneWidget);
    backend.failing.clear();
    await tester.tap(find.text(AppStrings.retry));
    await tester.pumpAndSettle();
    expect(find.text('A1'), findsOneWidget);
  });
}
