import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/widgets/garment_icon.dart';
import 'package:first_clean/core/widgets/icon_tile.dart';
import 'package:first_clean/core/widgets/status_badge.dart';
import 'package:first_clean/features/orders/domain/entities/order_item.dart';
import 'package:first_clean/features/orders/presentation/order_dimens.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_item_text.dart';
import 'package:flutter/widgets.dart';

class OrderItemSummary extends StatelessWidget {
  const OrderItemSummary({required this.item, super.key});

  final OrderItem item;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconTile(
          size: OrderDimens.itemTile,
          borderRadius: AppRadius.iconTileSmall,
          child: GarmentIcon(
            itemName: item.itemName,
            size: OrderDimens.itemTile,
          ),
        ),
        const SizedBox(width: AppDimens.s12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: OrderDimens.itemTextTop),
            child: OrderItemText(item: item),
          ),
        ),
        const SizedBox(width: AppDimens.s8),
        Padding(
          padding: const EdgeInsets.only(top: OrderDimens.itemTextTop),
          child: StatusBadge(statusName: item.statusName),
        ),
      ],
    );
  }
}
