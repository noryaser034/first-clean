import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/button_content.dart';
import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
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

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: isDense ? AppDimens.buttonHeightDense : AppDimens.buttonHeight,
      child: FilledButton(
        onPressed: isLoading ? null : onPressed,
        style: _style(),
        child: ButtonContent(
          label: label,
          isLoading: isLoading,
          color: AppColors.surface,
        ),
      ),
    );
  }

  ButtonStyle _style() => FilledButton.styleFrom(
    backgroundColor: AppColors.primary,
    foregroundColor: AppColors.surface,
    disabledBackgroundColor: isLoading ? AppColors.primary : AppColors.radioOff,
    disabledForegroundColor: AppColors.surface,
    textStyle: AppTextStyles.title,
    shape: const RoundedRectangleBorder(borderRadius: AppRadius.button),
  );
}
