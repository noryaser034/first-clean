import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/widgets/empty_state.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:flutter/material.dart';

class AdminOrdersEmpty extends StatelessWidget {
  const AdminOrdersEmpty({required this.hasOrders, super.key});

  final bool hasOrders;

  @override
  Widget build(BuildContext context) => EmptyState(
    icon: AppAssets.orders,
    title: hasOrders
        ? AdminOrderStrings.noMatchTitle
        : AdminOrderStrings.emptyTitle,
    message: hasOrders
        ? AdminOrderStrings.noMatchMessage
        : AdminOrderStrings.emptyMessage,
  );
}
