import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/pill.dart';
import 'package:flutter/material.dart';

class SourceTag extends StatelessWidget {
  const SourceTag({required this.isOnline, super.key});

  final bool isOnline;

  @override
  Widget build(BuildContext context) {
    return Pill(
      label: isOnline ? AppStrings.online : AppStrings.offline,
      textStyle: AppTextStyles.tinyStrong.copyWith(
        color: isOnline ? AppColors.primary : AppColors.textMuted,
      ),
      background: isOnline ? AppColors.primaryLight : AppColors.greyLight,
      height: AppDimens.tagHeight,
      horizontalPadding: AppDimens.s12,
      borderRadius: AppRadius.tag,
    );
  }
}
