import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/persons_cubit.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/persons_filter_cubit.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/admin_users_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminUsersPage extends StatelessWidget {
  const AdminUsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<PersonsCubit>()..load()),
        BlocProvider(create: (_) => getIt<PersonsFilterCubit>()),
      ],
      child: const Scaffold(
        body: SafeArea(bottom: false, child: AdminUsersBody()),
      ),
    );
  }
}
