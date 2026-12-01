import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/app_snack_bar.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_order_state.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_status.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_messages.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class OfflineOrderListener extends StatelessWidget {
  const OfflineOrderListener({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<OfflineOrderCubit, OfflineOrderState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) => _onStatus(context, state.status),
      child: child,
    );
  }

  void _onStatus(BuildContext context, OfflineStatus status) {
    switch (status) {
      case OfflineCreated(:final orderId):
        context.read<AdminOrdersCubit>().load();
        context.go(Routes.adminOrder(orderId));
      case OfflineFailed(:final failure):
        AppSnackBar.error(context, OfflineOrderMessages.of(failure));
      case OfflineEditing() || OfflineSubmitting():
        break;
    }
  }
}
