import 'package:first_clean/core/widgets/garment_icon.dart';
import 'package:first_clean/core/widgets/icon_tile.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_dimens.dart';
import 'package:flutter/widgets.dart';

class ItemTile extends StatelessWidget {
  const ItemTile({required this.itemName, required this.size, super.key});

  final String itemName;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IconTile(
      size: size,
      child: GarmentIcon(itemName: itemName, size: AdminItemDimens.tile),
    );
  }
}
