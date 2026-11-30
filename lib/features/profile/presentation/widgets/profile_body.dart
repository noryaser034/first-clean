import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/addresses/presentation/cubits/addresses_cubit.dart';
import 'package:first_clean/features/orders/presentation/cubits/orders_cubit.dart';
import 'package:first_clean/features/profile/presentation/profile_dimens.dart';
import 'package:first_clean/features/profile/presentation/widgets/customer_header.dart';
import 'package:first_clean/features/profile/presentation/widgets/profile_menu.dart';
import 'package:first_clean/features/profile/presentation/widgets/profile_orders_error.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: () => Future.wait([
        context.read<OrdersCubit>().load(),
        context.read<AddressesCubit>().load(),
      ]),
      child: const SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            CustomerHeader(),
            ProfileOrdersError(),
            SizedBox(height: ProfileDimens.groupGap),
            ProfileMenu(),
            SizedBox(height: AppDimens.s24),
          ],
        ),
      ),
    );
  }
}
