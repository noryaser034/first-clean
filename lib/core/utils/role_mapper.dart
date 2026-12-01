import 'package:first_clean/core/session/user_role.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/utils/label_style.dart';

abstract final class RoleMapper {
  static const _unknown = LabelStyle(
    label: '',
    foreground: AppColors.textMuted,
    background: AppColors.greyLight,
  );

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

  static LabelStyle styleOf(String roleName) =>
      switch (UserRole.fromApi(roleName)) {
        final role? => style(role),
        null => _unknown.withLabel(roleName),
      };
}
