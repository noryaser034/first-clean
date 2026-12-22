import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_item.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_state.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_item_card.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/item_price_sheet.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/item_tag_sheet.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminItemList extends StatelessWidget {
  const AdminItemList({required this.state, super.key});

  final AdminOrderLoaded state;

  Future<void> _editPrice(BuildContext context, AdminOrderItem item) async {
    final order = context.read<AdminOrderCubit>();
    final orders = context.read<AdminOrdersCubit>();
    final saved = await ItemPriceSheet.show(
      context,
      orderId: order.orderId,
      item: item.item,
    );
    if (saved != true) return;
    await Future.wait([order.load(), orders.load()]);
  }

  Future<void> _assignTag(BuildContext context, AdminOrderItem item) async {
    final order = context.read<AdminOrderCubit>();
    final assigned = await ItemTagSheet.show(
      context,
      orderItemId: item.orderItemID,
    );
    if (assigned == true) await order.load();
  }

  @override
  Widget build(BuildContext context) {
    final order = context.read<AdminOrderCubit>();
    return Column(
      spacing: AppDimens.s12,
      children: [
        for (final item in state.sheet.details.items)
          AdminItemCard(
            item: item,
            statuses: state.sheet.itemStatuses,
            isPending: state.pendingItems.contains(item.orderItemID),
            onSelected: (status) =>
                order.changeItemStatus(item.orderItemID, status),
            onEditPrice: state.sheet.dynamicItemIds.contains(item.orderItemID)
                ? () => _editPrice(context, item)
                : null,
            onAssignTag: () => _assignTag(context, item),
          ),
      ],
    );
  }
}
