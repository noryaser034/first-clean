import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/router/customer_shell.dart';
import 'package:first_clean/core/router/fade_page.dart';
import 'package:first_clean/core/router/navigator_keys.dart';
import 'package:first_clean/core/router/placeholder_route.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/addresses/presentation/pages/new_address_page.dart';
import 'package:first_clean/features/auth/presentation/widgets/session_logout_button.dart';
import 'package:first_clean/features/cart/presentation/pages/cart_page.dart';
import 'package:first_clean/features/catalog/presentation/pages/home_page.dart';
import 'package:first_clean/features/catalog/presentation/pages/item_page.dart';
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

final _home = GoRoute(
  path: Routes.home,
  builder: (_, _) => const HomePage(),
  routes: [
    GoRoute(
      path: Routes.itemPath,
      parentNavigatorKey: NavigatorKeys.root,
      builder: (_, state) => ItemPage(
        itemId: int.tryParse(state.pathParameters[Routes.itemIdParam] ?? ''),
      ),
    ),
  ],
);

final _orders = placeholderRoute(
  Routes.orders,
  AppStrings.myOrders,
  routes: [placeholderRoute(Routes.orderPath, AppStrings.orderDetails)],
);

final _cart = GoRoute(
  path: Routes.cart,
  builder: (_, _) => const CartPage(),
  routes: [_newAddress(Routes.cartNewAddressPath)],
);

final _profile = placeholderRoute(
  Routes.profile,
  AppStrings.profile,
  footer: const SessionLogoutButton(),
  routes: [_newAddress(Routes.profileNewAddressPath)],
);

GoRoute _newAddress(String path) => GoRoute(
  path: path,
  parentNavigatorKey: NavigatorKeys.root,
  builder: (_, _) => const NewAddressPage(),
);
