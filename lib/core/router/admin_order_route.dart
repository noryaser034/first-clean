import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/router/navigator_keys.dart';
import 'package:first_clean/core/router/placeholder_page.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/admin_orders/presentation/pages/admin_order_page.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

final adminOrderRoute = GoRoute(
  path: Routes.orderPath,
  parentNavigatorKey: NavigatorKeys.root,
  builder: (_, state) {
    final orderId = int.tryParse(
      state.pathParameters[Routes.orderIdParam] ?? '',
    );
    return orderId == null
        ? const PlaceholderPage(title: AppStrings.pageNotFound)
        : AdminOrderPage(key: ValueKey(orderId), orderId: orderId);
  },
);
