import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/source_tag.dart';
import 'package:first_clean/core/widgets/status_badge.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_summary.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_order_card_side.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class AdminOrderCard extends StatelessWidget {
  const AdminOrderCard({
    required this.order,
    required this.showsStatus,
    super.key,
  });

  final AdminOrderSummary order;
  final bool showsStatus;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => context.go(Routes.adminOrder(order.orderID)),
      padding: const EdgeInsets.fromLTRB(
        AppDimens.cardPadding,
        AdminOrderDimens.cardTop,
        AppDimens.cardPadding,
        AdminOrderDimens.cardBottom,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: AdminOrderCardSide(
              text: OrderStrings.title(order.orderID),
              gap: AdminOrderDimens.tagGap,
              alignment: CrossAxisAlignment.start,
              label: SourceTag(isOnline: order.isOnline),
            ),
          ),
          const SizedBox(width: AppDimens.s8),
          AdminOrderCardSide(
            text: MoneyFormatter.format(order.totalAmount),
            gap: AdminOrderDimens.badgeGap,
            alignment: CrossAxisAlignment.end,
            label: showsStatus
                ? StatusBadge(statusName: order.statusName)
                : null,
          ),
        ],
      ),
    );
  }
}
