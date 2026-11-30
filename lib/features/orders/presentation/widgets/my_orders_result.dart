import 'package:first_clean/core/widgets/error_state.dart';
import 'package:first_clean/core/widgets/loading_state.dart';
import 'package:first_clean/features/orders/presentation/cubits/orders_cubit.dart';
import 'package:first_clean/features/orders/presentation/cubits/orders_state.dart';
import 'package:first_clean/features/orders/presentation/widgets/my_orders_empty.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_list.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyOrdersResult extends StatelessWidget {
  const MyOrdersResult({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrdersCubit, OrdersState>(
      builder: (context, state) => switch (state) {
        OrdersLoading() => const SliverFillRemaining(
          hasScrollBody: false,
          child: LoadingState(),
        ),
        OrdersFailed(:final failure) => SliverFillRemaining(
          hasScrollBody: false,
          child: ErrorState(
            message: failure.message,
            onRetry: context.read<OrdersCubit>().load,
          ),
        ),
        OrdersLoaded(:final orders) when orders.isEmpty =>
          const SliverFillRemaining(
            hasScrollBody: false,
            child: MyOrdersEmpty(),
          ),
        OrdersLoaded(:final orders) => OrderList(orders: orders),
      },
    );
  }
}
