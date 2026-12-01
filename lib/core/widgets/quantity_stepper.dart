import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/stepper_button.dart';
import 'package:flutter/material.dart';

class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    required this.quantity,
    required this.onChanged,
    this.minimum = 1,
    super.key,
  });

  final int quantity;
  final ValueChanged<int> onChanged;
  final int minimum;

  @override
  Widget build(BuildContext context) {
    final canDecrease = quantity > minimum;
    return Material(
      color: AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: AppRadius.stepper,
        side: BorderSide(
          color: AppColors.border,
          width: AppDimens.fieldBorderWidth,
        ),
      ),
      child: SizedBox(
        width: AppDimens.stepperWidth,
        height: AppDimens.stepperHeight,
        child: Row(
          children: [
            StepperButton(
              icon: AppAssets.plus,
              tooltip: AppStrings.increase,
              onTap: () => onChanged(quantity + 1),
            ),
            Expanded(
              child: Center(
                child: Text('$quantity', style: AppTextStyles.title),
              ),
            ),
            StepperButton(
              icon: AppAssets.minus,
              tooltip: AppStrings.decrease,
              onTap: canDecrease ? () => onChanged(quantity - 1) : null,
            ),
          ],
        ),
      ),
    );
  }
}
