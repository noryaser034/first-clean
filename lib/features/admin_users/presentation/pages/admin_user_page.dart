import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/widgets/app_top_bar.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/person_cubit.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/admin_user_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminUserPage extends StatelessWidget {
  const AdminUserPage({required this.personId, super.key});

  final int personId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PersonCubit>(param1: personId)..load(),
      child: const Scaffold(
        appBar: AppTopBar(title: AppStrings.userDetails),
        body: AdminUserBody(),
      ),
    );
  }
}
