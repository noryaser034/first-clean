import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/admin_items_cubit.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/admin_items_header.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/admin_items_result.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminItemsBody extends StatelessWidget {
  const AdminItemsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: context.read<AdminItemsCubit>().load,
      child: const CustomScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
            sliver: SliverToBoxAdapter(child: AdminItemsHeader()),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
            sliver: AdminItemsResult(),
          ),
          SliverPadding(padding: EdgeInsets.only(bottom: AppDimens.s24)),
        ],
      ),
    );
  }
}
