import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/icon_tile.dart';
import 'package:first_clean/core/widgets/status_badge.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/orders/domain/entities/order_summary.dart';
import 'package:first_clean/features/orders/presentation/order_dimens.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_card_text.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({required this.order, super.key});

  final OrderSummary order;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => context.go(Routes.order(order.orderID)),
      padding: const EdgeInsetsDirectional.only(
        start: AppDimens.s12,
        end: OrderDimens.orderCardEnd,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minHeight: OrderDimens.orderCardHeight,
        ),
        child: Row(
          children: [
            const IconTile(child: SvgIcon(AppAssets.orders)),
            const SizedBox(width: AppDimens.s12),
            Expanded(child: OrderCardText(order: order)),
            const SizedBox(width: AppDimens.s8),
            StatusBadge(statusName: order.statusName),
            const SizedBox(width: AppDimens.s4),
            const Icon(
              Icons.chevron_right_rounded,
              size: AppDimens.icon,
              color: AppColors.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}
