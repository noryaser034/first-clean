import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/title_subtitle.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:flutter/widgets.dart';

class MyOrdersHeading extends StatelessWidget {
  const MyOrdersHeading({super.key});

  @override
  Widget build(BuildContext context) {
    return TitleSubtitle(
      title: AppStrings.myOrders,
      subtitle: OrderStrings.ordersHint,
      titleStyle: AppTextStyles.h1,
      subtitleStyle: AppTextStyles.bodyMeta.copyWith(
        color: AppColors.textMuted,
      ),
      spacing: 0,
    );
  }
}
