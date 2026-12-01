import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:flutter/material.dart';

class MenuRowTrailing extends StatelessWidget {
  const MenuRowTrailing({this.value, super.key});

  final String? value;

  @override
  Widget build(BuildContext context) {
    final value = this.value;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (value != null)
          Text(
            value,
            style: AppTextStyles.bodyMeta.copyWith(color: AppColors.textMuted),
          ),
        const SizedBox(width: AppDimens.s4),
        const SvgIcon(
          AppAssets.chevronEnd,
          size: AppDimens.icon,
          color: AppColors.textMuted,
        ),
      ],
    );
  }
}
