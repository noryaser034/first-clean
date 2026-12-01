import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:flutter/material.dart';

class StepperButton extends StatelessWidget {
  const StepperButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    super.key,
  });

  final String icon;
  final String tooltip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        child: SizedBox.square(
          dimension: AppDimens.stepperHeight,
          child: Center(
            child: SvgIcon(
              icon,
              size: AppDimens.iconMedium,
              color: onTap == null ? AppColors.radioOff : AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }
}
