import 'package:first_clean/app.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/session/session_expiry.dart';
import 'package:first_clean/core/widgets/admin_bottom_nav.dart';
import 'package:first_clean/core/widgets/customer_bottom_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

const _titles = {
  Routes.splash: 'First Clean',
  Routes.login: 'تسجيل الدخول',
  Routes.register: 'حساب جديد',
  Routes.home: 'الرئيسية',
  '/home/item/1': 'اختار الخدمة',
  Routes.cart: 'السلة',
  '/cart/address/new': 'عنوان جديد',
  '/profile/addresses/new': 'عنوان جديد',
  '/order-success/104': 'طلبك اتسجّل بنجاح',
  Routes.orders: 'طلباتي',
  '/orders/104': 'تفاصيل الطلب',
  Routes.profile: 'حسابي',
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
  setUp(configureDependencies);
  tearDown(getIt.reset);

  testWidgets('every route resolves to its page', (tester) async {
    await tester.pumpWidget(const FirstCleanApp());
    for (final MapEntry(key: route, value: title) in _titles.entries) {
      getIt<GoRouter>().go(route);
      await tester.pumpAndSettle();
      expect(find.widgetWithText(AppBar, title), findsOneWidget, reason: route);
    }
  });

  testWidgets('shells show their own bottom bar in RTL', (tester) async {
    await tester.pumpWidget(const FirstCleanApp());
    getIt<GoRouter>().go(Routes.home);
    await tester.pumpAndSettle();
    expect(find.byType(CustomerBottomNav), findsOneWidget);
    final bar = tester.element(find.byType(CustomerBottomNav));
    expect(Directionality.of(bar), TextDirection.rtl);
    getIt<GoRouter>().go(Routes.adminOrders);
    await tester.pumpAndSettle();
    expect(find.byType(AdminBottomNav), findsOneWidget);
  });

  testWidgets('expired session goes to login', (tester) async {
    await tester.pumpWidget(const FirstCleanApp());
    getIt<GoRouter>().go(Routes.home);
    await tester.pumpAndSettle();
    getIt<SessionExpiry>().notifyExpired();
    await tester.pumpAndSettle();
    expect(find.widgetWithText(AppBar, 'تسجيل الدخول'), findsOneWidget);
  });
}
