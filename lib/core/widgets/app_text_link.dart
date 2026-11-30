import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class AppTextLink extends StatelessWidget {
  const AppTextLink({
    required this.label,
    required this.onPressed,
    this.style,
    this.color = AppColors.primary,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final TextStyle? style;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: color,
        disabledForegroundColor: color,
        textStyle: style ?? AppTextStyles.bodySmallStrong,
        padding: EdgeInsets.zero,
        minimumSize: const Size(0, AppDimens.touchTarget),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Text(label),
    );
  }
}
