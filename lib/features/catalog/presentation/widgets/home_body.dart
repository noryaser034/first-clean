import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/catalog/presentation/cubits/catalog_cubit.dart';
import 'package:first_clean/features/catalog/presentation/widgets/home_items.dart';
import 'package:first_clean/features/catalog/presentation/widgets/home_top.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: context.read<CatalogCubit>().load,
      child: const CustomScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              AppDimens.screenPadding,
              AppDimens.s12,
              AppDimens.screenPadding,
              0,
            ),
            sliver: SliverToBoxAdapter(child: HomeTop()),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
            sliver: HomeItems(),
          ),
          SliverPadding(padding: EdgeInsets.only(bottom: AppDimens.s24)),
        ],
      ),
    );
  }
}
