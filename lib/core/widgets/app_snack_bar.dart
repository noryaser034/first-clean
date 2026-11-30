import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

abstract final class AppSnackBar {
  static void error(BuildContext context, String message) =>
      _show(context, message, AppColors.danger);

  static void success(BuildContext context, String message) =>
      _show(context, message, AppColors.success);

  static void dismiss(BuildContext context) =>
      ScaffoldMessenger.of(context).removeCurrentSnackBar();

  static void _show(BuildContext context, String message, Color color) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: AppTextStyles.bodySmallStrong.copyWith(
              color: AppColors.surface,
            ),
          ),
          backgroundColor: color,
          behavior: SnackBarBehavior.floating,
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.field),
        ),
      );
  }
}
