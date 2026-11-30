import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:first_clean/core/widgets/title_subtitle.dart';
import 'package:first_clean/features/orders/domain/entities/order_summary.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:flutter/widgets.dart';

class OrderCardText extends StatelessWidget {
  const OrderCardText({required this.order, super.key});

  final OrderSummary order;

  @override
  Widget build(BuildContext context) {
    return TitleSubtitle(
      title: OrderStrings.title(order.orderID),
      subtitle: OrderStrings.total(MoneyFormatter.format(order.totalAmount)),
      titleStyle: AppTextStyles.title,
      subtitleStyle: AppTextStyles.bodyMeta.copyWith(
        color: AppColors.textMuted,
      ),
    );
  }
}
