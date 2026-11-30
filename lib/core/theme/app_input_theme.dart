import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

abstract final class AppInputTheme {
  static const _iconConstraints = BoxConstraints(
    minWidth: AppDimens.fieldIconExtent,
    minHeight: AppDimens.fieldHeight,
    maxHeight: AppDimens.fieldHeight,
  );

  static final light = InputDecorationThemeData(
    isDense: true,
    filled: true,
    fillColor: AppColors.surface,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: AppDimens.fieldHorizontalPadding,
      vertical: AppDimens.fieldVerticalPadding,
    ),
    prefixIconColor: AppColors.textMuted,
    suffixIconColor: AppColors.textMuted,
    prefixIconConstraints: const BoxConstraints(),
    suffixIconConstraints: _iconConstraints,
    hintStyle: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
    errorStyle: AppTextStyles.caption.copyWith(color: AppColors.danger),
    border: _border(AppColors.border, AppDimens.fieldBorderWidth),
    enabledBorder: _border(AppColors.border, AppDimens.fieldBorderWidth),
    disabledBorder: _border(AppColors.border, AppDimens.fieldBorderWidth),
    focusedBorder: _border(AppColors.primary, AppDimens.focusedBorderWidth),
    errorBorder: _border(AppColors.danger, AppDimens.fieldBorderWidth),
    focusedErrorBorder: _border(AppColors.danger, AppDimens.focusedBorderWidth),
  );

  static OutlineInputBorder _border(Color color, double width) =>
      OutlineInputBorder(
        gapPadding: 0,
        borderRadius: AppRadius.field,
        borderSide: BorderSide(color: color, width: width),
      );
}
