import 'package:first_clean/features/admin_items/presentation/admin_item_dimens.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/admin_items_state.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/collapsed_item_card.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/expanded_item_card.dart';
import 'package:flutter/widgets.dart';

class ManagedItems extends StatelessWidget {
  const ManagedItems({required this.state, super.key});

  final AdminItemsLoaded state;

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemCount: state.items.length,
      separatorBuilder: (_, _) =>
          const SizedBox(height: AdminItemDimens.itemGap),
      itemBuilder: (_, index) {
        final item = state.items[index];
        return item.itemID == state.expandedId
            ? ExpandedItemCard(item: item)
            : CollapsedItemCard(item: item);
      },
    );
  }
}
