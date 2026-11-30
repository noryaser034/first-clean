import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/router/fade_page.dart';
import 'package:first_clean/core/router/placeholder_page.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:first_clean/features/orders/presentation/pages/order_success_page.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

final orderSuccessRoute = GoRoute(
  path: Routes.orderSuccessPath,
  pageBuilder: (_, state) => FadePage(state: state, child: _page(state)),
);

Widget _page(GoRouterState state) {
  final orderId = int.tryParse(state.pathParameters[Routes.orderIdParam] ?? '');
  if (orderId == null) {
    return const PlaceholderPage(title: AppStrings.pageNotFound);
  }
  final receipt = state.extra;
  return OrderSuccessPage(
    orderId: orderId,
    receipt: receipt is OrderReceipt ? receipt : null,
  );
}
