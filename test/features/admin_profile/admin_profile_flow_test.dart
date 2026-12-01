import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/label_badge.dart';
import 'package:first_clean/core/widgets/menu_row.dart';
import 'package:first_clean/core/widgets/stat_cell.dart';
import 'package:first_clean/features/admin_coupons/presentation/pages/coupon_page.dart';
import 'package:first_clean/features/admin_items/presentation/pages/admin_items_page.dart';
import 'package:first_clean/features/admin_profile/presentation/admin_profile_strings.dart';
import 'package:first_clean/features/admin_users/presentation/pages/admin_users_page.dart';
import 'package:first_clean/features/auth/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_driver.dart';
import '../../support/auth_driver.dart';

void main() {
  setUp(configureAdmin);
  tearDown(getIt.reset);

  Future<void> openProfile(WidgetTester tester) async {
    await open(tester);
    await visit(tester, Routes.adminProfile);
  }

  testWidgets('shows the admin, the role and the stats', (tester) async {
    await openProfile(tester);
    expect(find.widgetWithText(LabelBadge, 'أدمن'), findsOneWidget);
    final stats = tester.widgetList<StatCell>(find.byType(StatCell));
    expect([for (final cell in stats) cell.entry.value], ['5', '2', '3']);
    expect(find.byType(MenuRow), findsNWidgets(4));
    expect(find.text('الإعدادات'), findsNothing);
    expect(find.text('تغيير كلمة السر'), findsNothing);
  });

  testWidgets('the shortcuts open their tabs', (tester) async {
    for (final (title, page) in [
      (AdminProfileStrings.itemsAndServices, AdminItemsPage),
      (AppStrings.newCoupon, CouponPage),
      (AppStrings.users, AdminUsersPage),
    ]) {
      await openProfile(tester);
      await tester.ensureVisible(find.widgetWithText(MenuRow, title));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(MenuRow, title));
      await tester.pumpAndSettle();
      expect(find.byType(page), findsOneWidget, reason: title);
    }
  });

  testWidgets('logs out', (tester) async {
    await openProfile(tester);
    await tester.ensureVisible(find.text(AppStrings.logout));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppStrings.logout));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
  });

  testWidgets('every admin tab fits a small screen with large text', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await open(tester);
    tester.view.physicalSize = const Size(320, 568);
    for (final route in [
      Routes.adminItems,
      Routes.adminCoupons,
      Routes.adminUsers,
      Routes.adminUser(12),
      Routes.adminProfile,
      Routes.adminProfileDetails,
    ]) {
      await visit(tester, route);
      expect(tester.takeException(), isNull, reason: route);
    }
  });
}
