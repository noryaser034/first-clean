import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_input_theme.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

abstract final class AppTheme {
  static final light = ThemeData(
    useMaterial3: true,
    fontFamily: AppTextStyles.fontFamily,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: _colorScheme,
    inputDecorationTheme: AppInputTheme.light,
    dividerTheme: _dividerTheme,
    appBarTheme: _appBarTheme,
    popupMenuTheme: _popupMenuTheme,
    textSelectionTheme: _selectionTheme,
  );

  static final _colorScheme = ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    primary: AppColors.primary,
    surface: AppColors.surface,
    onSurface: AppColors.text,
    error: AppColors.danger,
  );

  static const _dividerTheme = DividerThemeData(
    color: AppColors.border,
    thickness: AppDimens.borderWidth,
    space: AppDimens.borderWidth,
  );

  static final _appBarTheme = AppBarThemeData(
    backgroundColor: AppColors.background,
    surfaceTintColor: AppColors.transparent,
    elevation: 0,
    scrolledUnderElevation: 0,
    centerTitle: false,
    titleTextStyle: AppTextStyles.h3,
  );

  static final _popupMenuTheme = PopupMenuThemeData(
    color: AppColors.surface,
    surfaceTintColor: AppColors.transparent,
    textStyle: AppTextStyles.bodySmall,
  );

  static const _selectionTheme = TextSelectionThemeData(
    cursorColor: AppColors.primary,
    selectionHandleColor: AppColors.primary,
    selectionColor: AppColors.primaryOnDarkMuted,
  );
}
