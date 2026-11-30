import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/status_mapper.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/status_badge.dart';
import 'package:first_clean/core/widgets/title_subtitle.dart';
import 'package:first_clean/features/orders/presentation/order_dimens.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:flutter/widgets.dart';

class OrderStatusCard extends StatelessWidget {
  const OrderStatusCard({required this.statusName, super.key});

  final String statusName;

  @override
  Widget build(BuildContext context) {
    final style = StatusMapper.style(statusName);
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.s20),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minHeight: OrderDimens.statusCardHeight,
        ),
        child: Row(
          children: [
            Expanded(
              child: TitleSubtitle(
                title: OrderStrings.orderStatus,
                subtitle: style.label,
                titleStyle: AppTextStyles.bodyMeta.copyWith(
                  color: AppColors.textMuted,
                ),
                subtitleStyle: AppTextStyles.h2.copyWith(
                  color: style.foreground,
                ),
              ),
            ),
            const SizedBox(width: AppDimens.s8),
            StatusBadge(statusName: statusName),
          ],
        ),
      ),
    );
  }
}
