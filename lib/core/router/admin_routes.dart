import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/router/admin_order_route.dart';
import 'package:first_clean/core/router/admin_shell.dart';
import 'package:first_clean/core/router/fade_page.dart';
import 'package:first_clean/core/router/navigator_keys.dart';
import 'package:first_clean/core/router/placeholder_route.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/admin_orders/presentation/pages/admin_orders_page.dart';
import 'package:first_clean/features/admin_orders/presentation/pages/offline_order_page.dart';
import 'package:first_clean/features/auth/presentation/widgets/session_logout_button.dart';
import 'package:go_router/go_router.dart';

final adminShellRoute = StatefulShellRoute.indexedStack(
  pageBuilder: (_, state, shell) => FadePage(
    state: state,
    child: AdminShell(shell: shell),
  ),
  branches: [
    StatefulShellBranch(routes: [_orders]),
    StatefulShellBranch(
      routes: [placeholderRoute(Routes.adminItems, AppStrings.items)],
    ),
    StatefulShellBranch(
      routes: [placeholderRoute(Routes.adminCoupons, AppStrings.newCoupon)],
    ),
    StatefulShellBranch(routes: [_users]),
    StatefulShellBranch(
      routes: [
        placeholderRoute(
          Routes.adminProfile,
          AppStrings.profile,
          footer: const SessionLogoutButton(),
        ),
      ],
    ),
  ],
);

final _orders = GoRoute(
  path: Routes.adminOrders,
  builder: (_, _) => const AdminOrdersPage(),
  routes: [
    GoRoute(
      path: Routes.offlineOrderPath,
      parentNavigatorKey: NavigatorKeys.root,
      builder: (_, _) => const OfflineOrderPage(),
    ),
    adminOrderRoute,
  ],
);

final _users = placeholderRoute(
  Routes.adminUsers,
  AppStrings.users,
  routes: [
    placeholderRoute(
      Routes.personPath,
      AppStrings.userDetails,
      fullScreen: true,
    ),
  ],
);
