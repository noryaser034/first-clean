import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/admin_users/presentation/admin_user_dimens.dart';
import 'package:flutter/widgets.dart';

class UserGroupTitle extends StatelessWidget {
  const UserGroupTitle({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: AdminUserDimens.groupTop,
        bottom: AppDimens.s6,
      ),
      child: Text(
        title,
        style: AppTextStyles.bodySmallStrong.copyWith(
          color: AppColors.textMuted,
        ),
      ),
    );
  }
}
