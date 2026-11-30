import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/router/placeholder_page.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/orders/presentation/pages/order_details_page.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

final orderDetailsRoute = GoRoute(
  path: Routes.orderPath,
  builder: (_, state) {
    final orderId = int.tryParse(
      state.pathParameters[Routes.orderIdParam] ?? '',
    );
    return orderId == null
        ? const PlaceholderPage(title: AppStrings.pageNotFound)
        : OrderDetailsPage(key: ValueKey(orderId), orderId: orderId);
  },
);
