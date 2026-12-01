import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/widgets/garment_icon.dart';
import 'package:first_clean/core/widgets/icon_tile.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_item_text.dart';
import 'package:first_clean/features/orders/domain/entities/order_item.dart';
import 'package:flutter/widgets.dart';

class AdminItemSummary extends StatelessWidget {
  const AdminItemSummary({required this.item, super.key});

  final OrderItem item;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconTile(
          size: AdminOrderDimens.itemTile,
          borderRadius: AppRadius.iconTileSmall,
          child: GarmentIcon(
            itemName: item.itemName,
            size: AdminOrderDimens.itemTile,
          ),
        ),
        const SizedBox(width: AppDimens.s12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: AdminOrderDimens.itemTextTop),
            child: AdminItemText(item: item),
          ),
        ),
      ],
    );
  }
}
