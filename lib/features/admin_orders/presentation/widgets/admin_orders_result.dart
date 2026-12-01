import 'package:first_clean/core/widgets/error_state.dart';
import 'package:first_clean/core/widgets/loading_state.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_state.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/filtered_orders.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminOrdersResult extends StatelessWidget {
  const AdminOrdersResult({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminOrdersCubit, AdminOrdersState>(
      builder: (context, state) => switch (state) {
        AdminOrdersLoading() => const SliverToBoxAdapter(child: LoadingState()),
        AdminOrdersFailed(:final failure) => SliverToBoxAdapter(
          child: ErrorState(
            message: failure.message,
            onRetry: context.read<AdminOrdersCubit>().load,
          ),
        ),
        AdminOrdersLoaded(:final overview) => FilteredOrders(
          orders: overview.orders,
        ),
      },
    );
  }
}
