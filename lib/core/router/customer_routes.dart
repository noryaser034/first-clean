import 'package:first_clean/core/router/customer_shell.dart';
import 'package:first_clean/core/router/fade_page.dart';
import 'package:first_clean/core/router/navigator_keys.dart';
import 'package:first_clean/core/router/order_details_route.dart';
import 'package:first_clean/core/router/profile_details_route.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/addresses/presentation/pages/new_address_page.dart';
import 'package:first_clean/features/cart/presentation/pages/cart_page.dart';
import 'package:first_clean/features/catalog/presentation/pages/home_page.dart';
import 'package:first_clean/features/catalog/presentation/pages/item_page.dart';
import 'package:first_clean/features/orders/presentation/pages/my_orders_page.dart';
import 'package:first_clean/features/profile/presentation/pages/my_addresses_page.dart';
import 'package:first_clean/features/profile/presentation/pages/profile_page.dart';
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

final _orders = GoRoute(
  path: Routes.orders,
  builder: (_, _) => const MyOrdersPage(),
  routes: [orderDetailsRoute],
);

final _cart = GoRoute(
  path: Routes.cart,
  builder: (_, _) => const CartPage(),
  routes: [_newAddress(Routes.cartNewAddressPath)],
);

final _profile = GoRoute(
  path: Routes.profile,
  builder: (_, _) => const ProfilePage(),
  routes: [
    profileDetailsRoute(),
    GoRoute(
      path: Routes.profileAddressesPath,
      parentNavigatorKey: NavigatorKeys.root,
      builder: (_, _) => const MyAddressesPage(),
      routes: [_newAddress(Routes.profileNewAddressPath)],
    ),
  ],
);

GoRoute _newAddress(String path) => GoRoute(
  path: path,
  parentNavigatorKey: NavigatorKeys.root,
  builder: (_, _) => const NewAddressPage(),
);
