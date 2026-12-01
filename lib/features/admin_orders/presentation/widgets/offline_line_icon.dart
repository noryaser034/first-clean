import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/widgets/garment_icon.dart';
import 'package:first_clean/core/widgets/icon_tile.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:flutter/widgets.dart';

class OfflineLineIcon extends StatelessWidget {
  const OfflineLineIcon({required this.itemName, super.key});

  final String itemName;

  @override
  Widget build(BuildContext context) {
    return IconTile(
      size: AdminOrderDimens.lineTile,
      borderRadius: AppRadius.iconTileSmall,
      child: GarmentIcon(itemName: itemName, size: AdminOrderDimens.lineTile),
    );
  }
}
