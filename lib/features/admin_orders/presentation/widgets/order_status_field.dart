import 'package:first_clean/core/widgets/field_label.dart';
import 'package:first_clean/core/widgets/on_start.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_state.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_statuses_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/online_statuses_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/order_statuses_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/order_status_picker.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderStatusField extends StatelessWidget {
  const OrderStatusField({required this.state, super.key});

  final AdminOrderLoaded state;

  @override
  Widget build(BuildContext context) {
    final isOnline = state.sheet.details.isOnline;
    final OrderStatusesCubit cubit = isOnline
        ? context.watch<OnlineStatusesCubit>()
        : context.watch<OfflineStatusesCubit>();
    return OnStart(
      action: (_) => cubit.load(),
      child: FieldLabel(
        label: AdminOrderStrings.orderStatus,
        child: OrderStatusPicker(
          statusName: state.sheet.details.statusName,
          statuses: cubit.state.available,
          isPending: state.isOrderPending,
          onUnavailable: cubit.load,
          onSelected: (status) => _change(context, status),
        ),
      ),
    );
  }

  Future<void> _change(BuildContext context, OrderStatus status) async {
    final orders = context.read<AdminOrdersCubit>();
    await context.read<AdminOrderCubit>().changeStatus(status);
    await orders.load();
  }
}
