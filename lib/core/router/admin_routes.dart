import 'package:first_clean/core/router/admin_order_route.dart';
import 'package:first_clean/core/router/admin_shell.dart';
import 'package:first_clean/core/router/admin_user_route.dart';
import 'package:first_clean/core/router/fade_page.dart';
import 'package:first_clean/core/router/navigator_keys.dart';
import 'package:first_clean/core/router/profile_details_route.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/admin_coupons/presentation/pages/coupon_page.dart';
import 'package:first_clean/features/admin_items/presentation/pages/admin_items_page.dart';
import 'package:first_clean/features/admin_orders/presentation/pages/admin_orders_page.dart';
import 'package:first_clean/features/admin_orders/presentation/pages/offline_order_page.dart';
import 'package:first_clean/features/admin_profile/presentation/pages/admin_profile_page.dart';
import 'package:first_clean/features/admin_users/presentation/pages/admin_users_page.dart';
import 'package:go_router/go_router.dart';

final adminShellRoute = StatefulShellRoute.indexedStack(
  pageBuilder: (_, state, shell) => FadePage(
    state: state,
    child: AdminShell(shell: shell),
  ),
  branches: [
    StatefulShellBranch(routes: [_orders]),
    StatefulShellBranch(
      routes: [
        GoRoute(
          path: Routes.adminItems,
          builder: (_, _) => const AdminItemsPage(),
        ),
      ],
    ),
    StatefulShellBranch(
      routes: [
        GoRoute(
          path: Routes.adminCoupons,
          builder: (_, _) => const CouponPage(),
        ),
      ],
    ),
    StatefulShellBranch(routes: [_users]),
    StatefulShellBranch(
      routes: [
        GoRoute(
          path: Routes.adminProfile,
          builder: (_, _) => const AdminProfilePage(),
          routes: [profileDetailsRoute()],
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

final _users = GoRoute(
  path: Routes.adminUsers,
  builder: (_, _) => const AdminUsersPage(),
  routes: [adminUserRoute],
);
