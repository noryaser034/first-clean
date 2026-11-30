import 'package:first_clean/core/widgets/error_state.dart';
import 'package:first_clean/features/orders/presentation/cubits/orders_cubit.dart';
import 'package:first_clean/features/orders/presentation/cubits/orders_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileOrdersError extends StatelessWidget {
  const ProfileOrdersError({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrdersCubit, OrdersState>(
      builder: (context, state) => switch (state) {
        OrdersFailed(:final failure) => ErrorState(
          message: failure.message,
          onRetry: context.read<OrdersCubit>().load,
        ),
        _ => const SizedBox.shrink(),
      },
    );
  }
}
