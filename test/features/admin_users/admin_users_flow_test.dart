import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/admin_users/presentation/admin_user_strings.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/contact_row.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/person_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_backend.dart';
import '../../support/admin_driver.dart';
import '../../support/auth_driver.dart';
import '../../support/checkout_fixtures.dart';

void main() {
  late AdminBackend backend;

  setUp(() => backend = configureAdmin());
  tearDown(getIt.reset);

  Future<void> openUsers(WidgetTester tester) async {
    await open(tester);
    await visit(tester, Routes.adminUsers);
  }

  testWidgets('lists, filters and searches people', (tester) async {
    await openUsers(tester);
    expect(find.byType(PersonCard), findsNWidgets(3));
    expect(find.textContaining('firstclean.invalid'), findsNothing);
    expect(find.text('sara@example.com'), findsOneWidget);
    await tester.tap(find.text(AdminUserStrings.customers));
    await tester.pump();
    expect(find.byType(PersonCard), findsNWidgets(2));
    await tester.enterText(find.byType(TextField), '0115');
    await tester.pump();
    expect(find.byType(PersonCard), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'xyz');
    await tester.pump();
    expect(find.text(AdminUserStrings.noMatchTitle), findsOneWidget);
  });

  testWidgets('opens a person without the internal email', (tester) async {
    backend.addresses.add(addressJson(6, landmark: 'مترو'));
    await openUsers(tester);
    await tester.tap(find.text('محمد علي'));
    await tester.pumpAndSettle();
    expect(find.text('رقم الحساب 12'), findsOneWidget);
    expect(find.byType(ContactRow), findsOneWidget);
    expect(find.textContaining('firstclean.invalid'), findsNothing);
    expect(find.text('العناوين (2)'), findsOneWidget);
    expect(find.text('مترو · 01012345678'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(PersonCard), findsNWidgets(3));
  });

  testWidgets('shows an error and retries', (tester) async {
    backend.failing.add(Endpoints.adminPersons);
    await openUsers(tester);
    expect(find.text(AppStrings.serverError), findsOneWidget);
    backend.failing.clear();
    await tester.ensureVisible(find.text(AppStrings.retry));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppStrings.retry));
    await tester.pumpAndSettle();
    expect(find.byType(PersonCard), findsNWidgets(3));
  });
}
