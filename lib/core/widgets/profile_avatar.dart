import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({required this.name, super.key});

  final String name;

  String get _initial => name.trim().characters.take(1).string;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppDimens.avatar,
      height: AppDimens.avatar,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        shape: BoxShape.circle,
      ),
      child: Text(
        _initial,
        style: AppTextStyles.avatar.copyWith(color: AppColors.primary),
      ),
    );
  }
}
