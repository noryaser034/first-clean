import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_cubit.dart';
import 'package:first_clean/features/admin_profile/presentation/widgets/admin_header.dart';
import 'package:first_clean/features/admin_profile/presentation/widgets/admin_menu.dart';
import 'package:first_clean/features/admin_profile/presentation/widgets/admin_stats_error.dart';
import 'package:first_clean/features/profile/presentation/profile_dimens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminProfileBody extends StatelessWidget {
  const AdminProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: context.read<AdminOrdersCubit>().load,
      child: const SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            AdminHeader(),
            AdminStatsError(),
            SizedBox(height: ProfileDimens.groupGap),
            AdminMenu(),
            SizedBox(height: AppDimens.s24),
          ],
        ),
      ),
    );
  }
}
