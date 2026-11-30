import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/widgets/profile_header.dart';
import 'package:first_clean/features/auth/domain/entities/session.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_cubit.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_state.dart';
import 'package:first_clean/features/profile/presentation/widgets/customer_stats.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomerHeader extends StatelessWidget {
  const CustomerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final session = context.select<SessionCubit, Session?>(
      (cubit) => switch (cubit.state) {
        SessionSignedIn(:final session) => session,
        _ => null,
      },
    );
    return ProfileHeader(
      title: AppStrings.profile,
      name: session?.displayName ?? '',
      phone: session?.contact ?? '',
      stats: const CustomerStats(),
    );
  }
}
