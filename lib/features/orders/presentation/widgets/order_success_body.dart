import 'package:first_clean/core/widgets/error_state.dart';
import 'package:first_clean/core/widgets/loading_state.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:first_clean/features/orders/presentation/cubits/order_details_cubit.dart';
import 'package:first_clean/features/orders/presentation/cubits/order_details_state.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_success_content.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderSuccessBody extends StatelessWidget {
  const OrderSuccessBody({required this.receipt, super.key});

  final OrderReceipt? receipt;

  @override
  Widget build(BuildContext context) {
    final known = receipt;
    return BlocBuilder<OrderDetailsCubit, OrderDetailsState>(
      builder: (context, state) => switch (state) {
        _ when known != null => OrderSuccessContent(
          receipt: known,
          state: state,
        ),
        OrderDetailsLoading() => const LoadingState(),
        OrderDetailsFailed(:final failure) => ErrorState(
          message: failure.message,
          onRetry: context.read<OrderDetailsCubit>().load,
        ),
        OrderDetailsLoaded(:final details) => OrderSuccessContent(
          receipt: details.receipt,
          state: state,
        ),
      },
    );
  }
}
