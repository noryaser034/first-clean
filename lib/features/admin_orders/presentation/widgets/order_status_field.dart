import 'package:first_clean/core/widgets/field_label.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_state.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/order_status_select.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderStatusField extends StatelessWidget {
  const OrderStatusField({required this.state, super.key});

  final AdminOrderLoaded state;

  @override
  Widget build(BuildContext context) {
    return FieldLabel(
      label: AdminOrderStrings.orderStatus,
      child: OrderStatusSelect(
        statusName: state.sheet.details.statusName,
        statuses: state.sheet.orderStatuses,
        isLarge: true,
        isPending: state.isOrderPending,
        onSelected: (status) => _change(context, status),
      ),
    );
  }

  Future<void> _change(BuildContext context, OrderStatus status) async {
    final orders = context.read<AdminOrdersCubit>();
    await context.read<AdminOrderCubit>().changeStatus(status);
    await orders.load();
  }
}
