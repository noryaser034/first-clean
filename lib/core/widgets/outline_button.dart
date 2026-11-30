import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/button_content.dart';
import 'package:flutter/material.dart';

class OutlineButton extends StatelessWidget {
  const OutlineButton({
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.isDense = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDense;

  bool get _isDisabled => onPressed == null && !isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: isDense ? AppDimens.buttonHeightDense : AppDimens.buttonHeight,
      child: OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: _style(),
        child: ButtonContent(
          label: label,
          isLoading: isLoading,
          color: AppColors.primary,
        ),
      ),
    );
  }

  ButtonStyle _style() => OutlinedButton.styleFrom(
    backgroundColor: AppColors.surface,
    foregroundColor: AppColors.primary,
    disabledForegroundColor: AppColors.textMuted,
    textStyle: AppTextStyles.title,
    side: BorderSide(
      color: _isDisabled ? AppColors.radioOff : AppColors.primary,
      width: AppDimens.focusedBorderWidth,
    ),
    shape: const RoundedRectangleBorder(borderRadius: AppRadius.button),
  );
}
