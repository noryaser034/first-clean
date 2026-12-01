import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/persons_cubit.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/admin_users_top.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/persons_result.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminUsersBody extends StatelessWidget {
  const AdminUsersBody({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: context.read<PersonsCubit>().load,
      child: const CustomScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
            sliver: SliverToBoxAdapter(child: AdminUsersTop()),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
            sliver: PersonsResult(),
          ),
          SliverPadding(padding: EdgeInsets.only(bottom: AppDimens.s24)),
        ],
      ),
    );
  }
}
