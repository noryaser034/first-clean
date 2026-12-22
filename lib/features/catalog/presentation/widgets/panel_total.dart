import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:flutter/widgets.dart';

class PanelTotal extends StatelessWidget {
  const PanelTotal({required this.total, this.isDynamic = false, super.key});

  final double total;
  final bool isDynamic;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.total,
          style: AppTextStyles.bodyMeta.copyWith(color: AppColors.textMuted),
        ),
        Text(
          isDynamic ? AppStrings.pricedLater : MoneyFormatter.format(total),
          style: AppTextStyles.totalAmount,
        ),
      ],
    );
  }
}
