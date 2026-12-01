import 'package:first_clean/core/widgets/app_chip.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/orders_filter_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StatusChip extends StatelessWidget {
  const StatusChip({required this.label, this.statusId, super.key});

  final String label;
  final int? statusId;

  @override
  Widget build(BuildContext context) {
    final filter = context.watch<OrdersFilterCubit>();
    return AppChip(
      label: label,
      isSelected: filter.state.statusId == statusId,
      onTap: () => filter.selectStatus(statusId),
    );
  }
}
