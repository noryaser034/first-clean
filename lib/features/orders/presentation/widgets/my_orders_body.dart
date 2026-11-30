import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/orders/presentation/cubits/orders_cubit.dart';
import 'package:first_clean/features/orders/presentation/order_dimens.dart';
import 'package:first_clean/features/orders/presentation/widgets/my_orders_heading.dart';
import 'package:first_clean/features/orders/presentation/widgets/my_orders_result.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyOrdersBody extends StatelessWidget {
  const MyOrdersBody({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: context.read<OrdersCubit>().load,
      child: const CustomScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              AppDimens.screenPadding,
              OrderDimens.listTop,
              AppDimens.screenPadding,
              OrderDimens.listHeaderGap,
            ),
            sliver: SliverToBoxAdapter(child: MyOrdersHeading()),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
            sliver: MyOrdersResult(),
          ),
          SliverPadding(padding: EdgeInsets.only(bottom: AppDimens.s24)),
        ],
      ),
    );
  }
}
