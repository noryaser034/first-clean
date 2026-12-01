import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/error_state.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_driver.dart';
import '../../support/auth_driver.dart';
import '../../support/offline.dart';

void main() {
  tearDown(getIt.reset);

  final screens = {
    'User': [
      Routes.home,
      Routes.item(1),
      Routes.orders,
      Routes.order(104),
      Routes.profile,
      Routes.profileAddresses,
    ],
    'Admin': [
      Routes.adminOrders,
      Routes.adminOrder(104),
      Routes.adminOfflineOrder,
      Routes.adminItems,
      Routes.adminUsers,
      Routes.adminUser(12),
      Routes.adminProfile,
    ],
  };

  for (final MapEntry(key: role, value: routes) in screens.entries) {
    for (final route in routes) {
      testWidgets('$role $route shows the error and retries', (tester) async {
        configureOffline(role);
        await open(tester);
        await visit(tester, route);
        expect(find.byType(ErrorState), findsWidgets);
        expect(find.text(AppStrings.networkError), findsWidgets);
        await tester.ensureVisible(find.text(AppStrings.retry).first);
        await tester.tap(find.text(AppStrings.retry).first);
        await tester.pumpAndSettle();
        expect(find.text(AppStrings.networkError), findsWidgets);
        expect(tester.takeException(), isNull);
      });
    }
  }
}
