import 'package:first_clean/core/session/user_role.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/utils/label_style.dart';

abstract final class RoleMapper {
  static LabelStyle style(UserRole role) => switch (role) {
    UserRole.user => const LabelStyle(
      label: 'عميل',
      foreground: AppColors.primary,
      background: AppColors.primaryLight,
    ),
    UserRole.admin => const LabelStyle(
      label: 'أدمن',
      foreground: AppColors.purple,
      background: AppColors.purpleLight,
    ),
    UserRole.superAdmin => const LabelStyle(
      label: 'سوبر أدمن',
      foreground: AppColors.warning,
      background: AppColors.warningLight,
    ),
  };
}
