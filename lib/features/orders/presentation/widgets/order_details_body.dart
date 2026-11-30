import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/widgets/error_state.dart';
import 'package:first_clean/core/widgets/loading_state.dart';
import 'package:first_clean/features/orders/presentation/cubits/order_details_cubit.dart';
import 'package:first_clean/features/orders/presentation/cubits/order_details_state.dart';
import 'package:first_clean/features/orders/presentation/order_messages.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_details_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderDetailsBody extends StatelessWidget {
  const OrderDetailsBody({super.key});

  @override
  Widget build(BuildContext context) {
    final load = context.read<OrderDetailsCubit>().load;
    return BlocBuilder<OrderDetailsCubit, OrderDetailsState>(
      builder: (_, state) => switch (state) {
        OrderDetailsLoading() => const LoadingState(),
        OrderDetailsFailed(:final failure) => ErrorState(
          message: OrderMessages.of(failure),
          onRetry: load,
        ),
        OrderDetailsLoaded(:final details) => RefreshIndicator(
          color: AppColors.primary,
          onRefresh: load,
          child: OrderDetailsContent(details: details),
        ),
      },
    );
  }
}
