import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_state.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_item_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminItemList extends StatelessWidget {
  const AdminItemList({required this.state, super.key});

  final AdminOrderLoaded state;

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
          ),
      ],
    );
  }
}
