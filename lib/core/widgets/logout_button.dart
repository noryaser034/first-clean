import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({required this.onPressed, super.key});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AppDimens.logoutHeight,
      child: TextButton.icon(
        onPressed: onPressed,
        icon: Transform.flip(
          flipX: true,
          child: const Icon(Icons.logout_rounded, size: AppDimens.iconMedium),
        ),
        label: const Text(AppStrings.logout),
        style: TextButton.styleFrom(
          backgroundColor: AppColors.dangerLight,
          foregroundColor: AppColors.danger,
          textStyle: AppTextStyles.bodyStrong,
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.button),
        ),
      ),
    );
  }
}
