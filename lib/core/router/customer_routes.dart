import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/router/customer_shell.dart';
import 'package:first_clean/core/router/fade_page.dart';
import 'package:first_clean/core/router/placeholder_route.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/auth/presentation/widgets/session_logout_button.dart';
import 'package:go_router/go_router.dart';

final customerShellRoute = StatefulShellRoute.indexedStack(
  pageBuilder: (_, state, shell) => FadePage(
    state: state,
    child: CustomerShell(shell: shell),
  ),
  branches: [
    StatefulShellBranch(routes: [_home]),
    StatefulShellBranch(routes: [_orders]),
    StatefulShellBranch(routes: [_cart]),
    StatefulShellBranch(routes: [_profile]),
  ],
);

final _home = placeholderRoute(
  Routes.home,
  AppStrings.home,
  routes: [
    placeholderRoute(
      Routes.itemPath,
      AppStrings.itemServices,
      fullScreen: true,
    ),
  ],
);

final _orders = placeholderRoute(
  Routes.orders,
  AppStrings.myOrders,
  routes: [placeholderRoute(Routes.orderPath, AppStrings.orderDetails)],
);

final _cart = placeholderRoute(
  Routes.cart,
  AppStrings.cart,
  routes: [
    placeholderRoute(
      Routes.cartNewAddressPath,
      AppStrings.newAddress,
      fullScreen: true,
    ),
  ],
);

final _profile = placeholderRoute(
  Routes.profile,
  AppStrings.profile,
  footer: const SessionLogoutButton(),
  routes: [
    placeholderRoute(
      Routes.profileNewAddressPath,
      AppStrings.newAddress,
      fullScreen: true,
    ),
  ],
);
