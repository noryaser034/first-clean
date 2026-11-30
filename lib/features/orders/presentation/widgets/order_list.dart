import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/orders/domain/entities/order_summary.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_card.dart';
import 'package:flutter/widgets.dart';

class OrderList extends StatelessWidget {
  const OrderList({required this.orders, super.key});

  final List<OrderSummary> orders;

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemCount: orders.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppDimens.s12),
      itemBuilder: (_, index) => OrderCard(order: orders[index]),
    );
  }
}
