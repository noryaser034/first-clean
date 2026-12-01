import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_driver.dart';
import '../../support/auth_driver.dart';
import '../../support/cart_driver.dart';

void main() {
  tearDown(getIt.reset);

  for (final route in ['/orders/x', '/order-success/x', '/nowhere']) {
    testWidgets('customer $route is not found', (tester) async {
      configureCheckout();
      await open(tester);
      await visit(tester, route);
      expect(find.text(AppStrings.pageNotFound), findsWidgets);
    });
  }

  for (final route in ['/admin/orders/x', '/admin/users/x']) {
    testWidgets('admin $route is not found', (tester) async {
      configureAdmin();
      await open(tester);
      await visit(tester, route);
      expect(find.text(AppStrings.pageNotFound), findsWidgets);
    });
  }
}
