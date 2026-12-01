import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'admin_driver.dart';
import 'auth_driver.dart';

Future<void> openCoupon(WidgetTester tester) async {
  await open(tester);
  await visit(tester, Routes.adminCoupons);
}

Future<void> saveCoupon(WidgetTester tester) async {
  await tester.ensureVisible(find.byType(PrimaryButton));
  await tester.pumpAndSettle();
  await tester.tap(find.byType(PrimaryButton));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
}

Future<void> openCalendar(WidgetTester tester) async {
  await tester.ensureVisible(find.byType(TextFormField).at(3));
  await tester.pumpAndSettle();
  await tester.tap(find.byType(TextFormField).at(3));
  await tester.pumpAndSettle();
}
