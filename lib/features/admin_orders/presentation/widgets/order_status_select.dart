import 'package:first_clean/core/widgets/status_option.dart';
import 'package:first_clean/core/widgets/status_select.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:flutter/widgets.dart';

class OrderStatusSelect extends StatelessWidget {
  const OrderStatusSelect({
    required this.statusName,
    required this.statuses,
    required this.isPending,
    required this.onSelected,
    this.isLarge = false,
    super.key,
  });

  final String statusName;
  final List<OrderStatus> statuses;
  final bool isPending;
  final bool isLarge;
  final ValueChanged<OrderStatus> onSelected;

  @override
  Widget build(BuildContext context) {
    final isEnabled = !isPending && statuses.isNotEmpty;
    return StatusSelect(
      statusName: statusName,
      isLarge: isLarge,
      options: [
        for (final status in statuses)
          StatusOption(id: status.statusID, name: status.statusName),
      ],
      onSelected: isEnabled ? _select : null,
    );
  }

  void _select(StatusOption option) =>
      onSelected(OrderStatus(statusID: option.id, statusName: option.name));
}
