import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_item.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_item_summary.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/edit_price_button.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/item_tag_row.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/order_status_select.dart';
import 'package:flutter/widgets.dart';

class AdminItemCard extends StatelessWidget {
  const AdminItemCard({
    required this.item,
    required this.statuses,
    required this.isPending,
    required this.onSelected,
    this.onEditPrice,
    this.onAssignTag,
    super.key,
  });

  final AdminOrderItem item;
  final List<OrderStatus> statuses;
  final bool isPending;
  final ValueChanged<OrderStatus> onSelected;
  final VoidCallback? onEditPrice;
  final VoidCallback? onAssignTag;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.fromLTRB(
        AppDimens.cardPadding,
        AppDimens.s14,
        AppDimens.cardPadding,
        AppDimens.s12,
      ),
      child: Column(
        spacing: AppDimens.s12,
        children: [
          AdminItemSummary(item: item.item),
          if (onEditPrice case final edit?)
            EditPriceButton(onPressed: isPending ? null : edit),
          ItemTagRow(
            tagCode: item.tagCode,
            onAssign: isPending ? null : onAssignTag,
          ),
          OrderStatusSelect(
            statusName: item.item.statusName,
            statuses: statuses,
            isPending: isPending,
            onSelected: onSelected,
          ),
        ],
      ),
    );
  }
}
