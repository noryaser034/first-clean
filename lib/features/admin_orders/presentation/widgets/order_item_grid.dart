import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/order_item_tile.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:flutter/widgets.dart';

class OrderItemGrid extends StatelessWidget {
  const OrderItemGrid({
    required this.items,
    required this.selectedId,
    required this.onSelect,
    super.key,
  });

  final List<Item> items;
  final int selectedId;
  final ValueChanged<Item> onSelect;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: AdminOrderDimens.sheetColumns,
        crossAxisSpacing: AdminOrderDimens.sheetSpacing,
        mainAxisSpacing: AdminOrderDimens.sheetSpacing,
        childAspectRatio: AdminOrderDimens.sheetTileAspect,
      ),
      itemBuilder: (_, index) {
        final item = items[index];
        return OrderItemTile(
          name: item.itemName,
          isSelected: item.itemID == selectedId,
          onTap: () => onSelect(item),
        );
      },
    );
  }
}
