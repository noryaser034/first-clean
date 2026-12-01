import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/core/widgets/app_snack_bar.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_state.dart';
import 'package:first_clean/features/orders/presentation/order_messages.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminOrderListener extends StatelessWidget {
  const AdminOrderListener({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AdminOrderCubit, AdminOrderState>(
      listenWhen: (previous, current) =>
          _failure(current) != null && _failure(previous) == null,
      listener: (context, state) =>
          AppSnackBar.error(context, OrderMessages.of(_failure(state)!)),
      child: child,
    );
  }

  Failure? _failure(AdminOrderState state) => switch (state) {
    AdminOrderLoaded(:final actionFailure) => actionFailure,
    _ => null,
  };
}
