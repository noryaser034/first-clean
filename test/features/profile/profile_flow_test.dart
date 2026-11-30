import 'package:dio/dio.dart';
import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/session/user_role.dart';
import 'package:first_clean/core/widgets/menu_row.dart';
import 'package:first_clean/features/addresses/presentation/pages/new_address_page.dart';
import 'package:first_clean/features/auth/domain/entities/session.dart';
import 'package:first_clean/features/auth/presentation/pages/login_page.dart';
import 'package:first_clean/features/profile/presentation/profile_strings.dart';
import 'package:first_clean/features/profile/presentation/widgets/saved_address_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../support/auth_driver.dart';
import '../../support/catalog_fixtures.dart';
import '../../support/fake_token.dart';
import '../../support/orders_backend.dart';
import '../../support/stored_values.dart';

void main() {
  late OrdersBackend backend;

  setUp(() {
    configureDependencies();
    useCatalog();
    backend = OrdersBackend();
    getIt<Dio>().httpClientAdapter = backend.adapter;
    FlutterSecureStorage.setMockInitialValues(
      storedValues(fakeToken('User', name: 'محمد'), lastName: 'علي'),
    );
  });
  tearDown(getIt.reset);

  Future<void> openProfile(WidgetTester tester) async {
    await open(tester);
    getIt<GoRouter>().go(Routes.profile);
    await tester.pumpAndSettle();
  }

  testWidgets('shows the customer and the stats', (tester) async {
    await openProfile(tester);
    for (final text in ['محمد علي', '01012345678', '3', '2', '1,240 ج']) {
      expect(find.text(text), findsWidgets, reason: text);
    }
  });

  testWidgets('keeps actions without an API disabled', (tester) async {
    await openProfile(tester);
    for (final title in [
      ProfileStrings.personalInfo,
      ProfileStrings.changePassword,
      ProfileStrings.notifications,
      ProfileStrings.language,
    ]) {
      final row = tester.widget<MenuRow>(find.widgetWithText(MenuRow, title));
      expect(row.onTap, isNull, reason: title);
    }
  });

  testWidgets('opens the addresses and the new address form', (tester) async {
    await openProfile(tester);
    await tester.tap(find.text(ProfileStrings.addresses));
    await tester.pumpAndSettle();
    expect(find.byType(SavedAddressCard), findsNWidgets(2));
    expect(find.text('عمارة 12 · شقة 4 · مترو'), findsOneWidget);
    await tester.tap(find.text(ProfileStrings.addAddress));
    await tester.pumpAndSettle();
    expect(find.byType(NewAddressPage), findsOneWidget);
  });

  testWidgets('logs out', (tester) async {
    await openProfile(tester);
    await tester.ensureVisible(find.text(AppStrings.logout));
    await tester.tap(find.text(AppStrings.logout));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
  });

  testWidgets('hides unknown stats and stays usable after an error', (
    tester,
  ) async {
    backend.status = 500;
    await openProfile(tester);
    expect(find.text(ProfileStrings.unknownStat), findsNWidgets(3));
    expect(find.text(AppStrings.serverError), findsOneWidget);
  });

  testWidgets('fits a small screen with large text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await openProfile(tester);
    tester.view.physicalSize = const Size(320, 568);
    for (final route in [Routes.profile, Routes.profileAddresses]) {
      getIt<GoRouter>().go(route);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: route);
    }
  });

  test('hides the internal email from the customer', () {
    for (final (login, contact) in [
      ('01012345678@firstclean.invalid', '01012345678'),
      ('01012345678', '01012345678'),
      ('a@b.com', 'a@b.com'),
    ]) {
      final session = Session(role: UserRole.user, login: login);
      expect(session.contact, contact);
      expect(session.displayName, contact);
    }
  });
}
