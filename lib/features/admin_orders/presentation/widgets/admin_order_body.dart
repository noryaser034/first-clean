import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/widgets/error_state.dart';
import 'package:first_clean/core/widgets/loading_state.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_state.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_order_content.dart';
import 'package:first_clean/features/orders/presentation/order_messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminOrderBody extends StatelessWidget {
  const AdminOrderBody({super.key});

  @override
  Widget build(BuildContext context) {
    final load = context.read<AdminOrderCubit>().load;
    return BlocBuilder<AdminOrderCubit, AdminOrderState>(
      builder: (_, state) => switch (state) {
        AdminOrderLoading() => const LoadingState(),
        AdminOrderFailed(:final failure) => ErrorState(
          message: OrderMessages.of(failure),
          onRetry: load,
        ),
        final AdminOrderLoaded loaded => RefreshIndicator(
          color: AppColors.primary,
          onRefresh: load,
          child: AdminOrderContent(state: loaded),
        ),
      },
    );
  }
}
