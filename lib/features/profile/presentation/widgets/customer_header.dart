import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/widgets/profile_header.dart';
import 'package:first_clean/features/auth/presentation/session_context.dart';
import 'package:first_clean/features/profile/presentation/widgets/customer_stats.dart';
import 'package:flutter/widgets.dart';

class CustomerHeader extends StatelessWidget {
  const CustomerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final session = context.watchSession();
    return ProfileHeader(
      title: AppStrings.profile,
      name: session?.displayName ?? '',
      phone: session?.login ?? '',
      stats: const CustomerStats(),
    );
  }
}
