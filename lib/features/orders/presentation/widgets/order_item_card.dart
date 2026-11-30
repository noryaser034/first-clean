import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/features/orders/domain/entities/order_item.dart';
import 'package:first_clean/features/orders/presentation/order_dimens.dart';
import 'package:first_clean/features/orders/presentation/widgets/item_delivery.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_item_summary.dart';
import 'package:flutter/widgets.dart';

class OrderItemCard extends StatelessWidget {
  const OrderItemCard({required this.item, super.key});

  final OrderItem item;

  @override
  Widget build(BuildContext context) {
    final date = item.expectedDeliveryDate;
    return AppCard(
      padding: const EdgeInsetsDirectional.fromSTEB(
        OrderDimens.itemTop,
        OrderDimens.itemTop,
        AppDimens.cardPadding,
        AppDimens.s8,
      ),
      child: Column(
        spacing: AppDimens.s6,
        children: [
          OrderItemSummary(item: item),
          if (date != null) ItemDelivery(date: date),
        ],
      ),
    );
  }
}
