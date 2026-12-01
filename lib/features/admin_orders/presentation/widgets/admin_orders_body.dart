import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_orders_scroll.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/new_offline_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminOrdersBody extends StatelessWidget {
  const AdminOrdersBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        RefreshIndicator(
          color: AppColors.primary,
          onRefresh: context.read<AdminOrdersCubit>().load,
          child: const AdminOrdersScroll(),
        ),
        const PositionedDirectional(
          start: AppDimens.screenPadding,
          end: AppDimens.screenPadding,
          bottom: AdminOrderDimens.fabBottom,
          child: Align(
            alignment: AlignmentDirectional.centerEnd,
            child: NewOfflineButton(),
          ),
        ),
      ],
    );
  }
}
