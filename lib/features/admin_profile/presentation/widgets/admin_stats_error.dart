import 'package:first_clean/core/widgets/error_state.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminStatsError extends StatelessWidget {
  const AdminStatsError({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminOrdersCubit, AdminOrdersState>(
      builder: (context, state) => switch (state) {
        AdminOrdersFailed(:final failure) => ErrorState(
          message: failure.message,
          onRetry: context.read<AdminOrdersCubit>().load,
        ),
        _ => const SizedBox.shrink(),
      },
    );
  }
}
