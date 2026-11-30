import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class AppChip extends StatelessWidget {
  const AppChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  TextStyle get _textStyle => isSelected
      ? AppTextStyles.captionStrong.copyWith(color: AppColors.surface)
      : AppTextStyles.caption.copyWith(color: AppColors.text);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.primary : AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.chip,
        side: BorderSide(
          color: isSelected ? AppColors.primary : AppColors.border,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: AppDimens.chipHeight,
          padding: const EdgeInsets.symmetric(horizontal: AppDimens.s16),
          child: Center(widthFactor: 1, child: Text(label, style: _textStyle)),
        ),
      ),
    );
  }
}
