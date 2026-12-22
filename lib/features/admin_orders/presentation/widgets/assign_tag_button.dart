import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_tag_strings.dart';
import 'package:flutter/material.dart';

class AssignTagButton extends StatelessWidget {
  const AssignTagButton({required this.onPressed, super.key});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: const SvgIcon(AppAssets.plus, color: AppColors.primary),
      label: const Text(AdminTagStrings.assign),
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primary,
        disabledForegroundColor: AppColors.radioOff,
        textStyle: AppTextStyles.bodySmallStrong,
        padding: EdgeInsets.zero,
        minimumSize: const Size(0, AppDimens.s32),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}
