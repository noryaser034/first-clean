import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:flutter/material.dart';

class AppCheckboxMark extends StatelessWidget {
  const AppCheckboxMark({required this.isChecked, super.key});

  final bool isChecked;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppDimens.checkbox,
      height: AppDimens.checkbox,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isChecked ? AppColors.primary : AppColors.surface,
        borderRadius: AppRadius.checkbox,
        border: Border.all(
          color: isChecked ? AppColors.primary : AppColors.radioOff,
          width: AppDimens.focusedBorderWidth,
        ),
      ),
      child: isChecked
          ? const SvgIcon(
              AppAssets.check,
              size: AppDimens.s16,
              color: AppColors.surface,
            )
          : null,
    );
  }
}
