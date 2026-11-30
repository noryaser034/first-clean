import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:flutter/widgets.dart';

class SuccessHeading extends StatelessWidget {
  const SuccessHeading({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppDimens.s4,
      children: [
        Text(
          AppStrings.orderSuccess,
          textAlign: TextAlign.center,
          style: AppTextStyles.h1,
        ),
        Text(
          OrderStrings.successHint,
          textAlign: TextAlign.center,
          style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
        ),
      ],
    );
  }
}
