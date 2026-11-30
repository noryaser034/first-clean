import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/label_style.dart';
import 'package:first_clean/core/widgets/label_badge.dart';
import 'package:first_clean/core/widgets/profile_avatar.dart';
import 'package:flutter/material.dart';

class ProfileIdentity extends StatelessWidget {
  const ProfileIdentity({
    required this.name,
    required this.phone,
    this.badgeLabel,
    super.key,
  });

  final String name;
  final String phone;
  final String? badgeLabel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.s24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileAvatar(name: name),
          const SizedBox(width: AppDimens.s16),
          Expanded(child: _details()),
        ],
      ),
    );
  }

  Widget _details() {
    final badge = badgeLabel;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppDimens.profileTextGap),
        _line(name, AppTextStyles.profileName, AppColors.surface),
        const SizedBox(height: AppDimens.s4),
        _line(phone, AppTextStyles.bodyMeta, AppColors.primaryOnDarkMuted),
        const SizedBox(height: AppDimens.profileTextGap),
        if (badge != null)
          LabelBadge(
            horizontalPadding: AppDimens.profileBadgePadding,
            style: LabelStyle(
              label: badge,
              foreground: AppColors.primary,
              background: AppColors.surface,
            ),
          ),
      ],
    );
  }

  Widget _line(String text, TextStyle style, Color color) => Text(
    text,
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
    style: style.copyWith(color: color),
  );
}
