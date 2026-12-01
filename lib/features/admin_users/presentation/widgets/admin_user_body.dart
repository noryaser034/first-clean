import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/widgets/error_state.dart';
import 'package:first_clean/core/widgets/loading_state.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/person_cubit.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/person_state.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/admin_user_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminUserBody extends StatelessWidget {
  const AdminUserBody({super.key});

  @override
  Widget build(BuildContext context) {
    final load = context.read<PersonCubit>().load;
    return BlocBuilder<PersonCubit, PersonState>(
      builder: (_, state) => switch (state) {
        PersonLoading() => const LoadingState(),
        PersonFailed(:final failure) => ErrorState(
          message: failure.message,
          onRetry: load,
        ),
        PersonLoaded(:final person) => RefreshIndicator(
          color: AppColors.primary,
          onRefresh: load,
          child: AdminUserContent(person: person),
        ),
      },
    );
  }
}
