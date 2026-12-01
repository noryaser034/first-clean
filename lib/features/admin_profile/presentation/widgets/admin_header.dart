import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/utils/role_mapper.dart';
import 'package:first_clean/core/widgets/profile_header.dart';
import 'package:first_clean/features/admin_profile/presentation/widgets/admin_stats.dart';
import 'package:first_clean/features/auth/presentation/session_context.dart';
import 'package:flutter/widgets.dart';

class AdminHeader extends StatelessWidget {
  const AdminHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final session = context.watchSession();
    final role = session?.role;
    return ProfileHeader(
      title: AppStrings.profile,
      name: session?.displayName ?? '',
      phone: session?.login ?? '',
      badgeLabel: role == null ? null : RoleMapper.style(role).label,
      stats: const AdminStats(),
    );
  }
}
