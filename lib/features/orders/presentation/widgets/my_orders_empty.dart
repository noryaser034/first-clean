import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/widgets/empty_state.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:flutter/material.dart';

class MyOrdersEmpty extends StatelessWidget {
  const MyOrdersEmpty({super.key});

  @override
  Widget build(BuildContext context) => const EmptyState(
    icon: AppAssets.orders,
    title: OrderStrings.emptyTitle,
    message: OrderStrings.emptyMessage,
  );
}
