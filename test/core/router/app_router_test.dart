import 'package:first_clean/app.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/session/session_expiry.dart';
import 'package:first_clean/core/widgets/admin_bottom_nav.dart';
import 'package:first_clean/core/widgets/customer_bottom_nav.dart';
import 'package:first_clean/features/auth/presentation/pages/login_page.dart';
import 'package:first_clean/features/auth/presentation/pages/register_page.dart';
import 'package:first_clean/features/catalog/presentation/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../support/catalog_fixtures.dart';
import '../../support/fake_token.dart';
import '../../support/stored_values.dart';

const _customerTitles = {
  '/home/item/1': 'قميص',
  '/home/item/99': 'اختار الخدمة',
  Routes.cart: 'السلة',
  '/cart/address/new': 'عنوان جديد',
  '/profile/addresses/new': 'عنوان جديد',
  '/order-success/104': 'طلبك اتسجّل بنجاح',
  Routes.orders: 'طلباتي',
  '/orders/104': 'تفاصيل الطلب',
  Routes.profile: 'حسابي',
};

const _adminTitles = {
  Routes.adminOrders: 'الطلبات',
  '/admin/orders/104': 'تفاصيل الطلب',
  '/admin/orders/offline': 'أوردر أوفلاين جديد',
  Routes.adminItems: 'الأصناف',
  Routes.adminCoupons: 'كوبون جديد',
  Routes.adminUsers: 'المستخدمين',
  '/admin/users/12': 'بيانات المستخدم',
  Routes.adminProfile: 'حسابي',
};

void main() {
  setUp(() {
    configureDependencies();
    useCatalog();
  });
  tearDown(getIt.reset);

  Future<void> open(WidgetTester tester, [String? token]) async {
    FlutterSecureStorage.setMockInitialValues(
      token == null ? {} : storedValues(token),
    );
    await tester.pumpWidget(const FirstCleanApp());
    await tester.pumpAndSettle();
  }

  Future<void> visit(WidgetTester tester, String route) async {
    getIt<GoRouter>().go(route);
    await tester.pumpAndSettle();
  }

  for (final (role, titles) in [
    ('User', _customerTitles),
    ('Admin', _adminTitles),
  ]) {
    testWidgets('$role routes resolve to their pages', (tester) async {
      await open(tester, fakeToken(role));
      for (final MapEntry(key: route, value: title) in titles.entries) {
        await visit(tester, route);
        expect(
          find.widgetWithText(AppBar, title),
          findsOneWidget,
          reason: route,
        );
      }
    });
  }

  testWidgets('guests only reach login and register', (tester) async {
    await open(tester);
    expect(find.byType(LoginPage), findsOneWidget);
    await visit(tester, Routes.adminOrders);
    expect(find.byType(LoginPage), findsOneWidget);
    await visit(tester, Routes.register);
    expect(find.byType(RegisterPage), findsOneWidget);
  });

  testWidgets('customer lands on home and cannot open admin', (tester) async {
    await open(tester, fakeToken('User'));
    final nav = find.byType(CustomerBottomNav);
    expect(find.byType(HomePage), findsOneWidget);
    expect(nav, findsOneWidget);
    expect(Directionality.of(tester.element(nav)), TextDirection.rtl);
    await visit(tester, Routes.adminUsers);
    expect(nav, findsOneWidget);
    await visit(tester, Routes.login);
    expect(nav, findsOneWidget);
  });

  for (final role in ['Admin', 'SuperAdmin']) {
    testWidgets('$role lands on admin orders', (tester) async {
      await open(tester, fakeToken(role));
      expect(find.byType(AdminBottomNav), findsOneWidget);
      await visit(tester, Routes.home);
      expect(find.byType(AdminBottomNav), findsOneWidget);
    });
  }

  testWidgets('expired session goes to login', (tester) async {
    await open(tester, fakeToken('User'));
    getIt<SessionExpiry>().notifyExpired();
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
  });
}
