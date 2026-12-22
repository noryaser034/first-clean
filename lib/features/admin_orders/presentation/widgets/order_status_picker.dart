import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/utils/status_mapper.dart';
import 'package:first_clean/core/widgets/status_option.dart';
import 'package:first_clean/core/widgets/status_picker_sheet.dart';
import 'package:first_clean/core/widgets/status_select_box.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:flutter/material.dart';

class OrderStatusPicker extends StatelessWidget {
  const OrderStatusPicker({
    required this.statusName,
    required this.statuses,
    required this.isPending,
    required this.onSelected,
    this.onUnavailable,
    super.key,
  });

  final String statusName;
  final List<OrderStatus> statuses;
  final bool isPending;
  final ValueChanged<OrderStatus> onSelected;
  final VoidCallback? onUnavailable;

  bool get _isEnabled =>
      !isPending && (statuses.isNotEmpty || onUnavailable != null);

  Future<void> _open(BuildContext context) async {
    if (statuses.isEmpty) return onUnavailable?.call();
    final picked = await StatusPickerSheet.show(
      context,
      currentName: statusName,
      options: [
        for (final status in statuses)
          StatusOption(id: status.statusID, name: status.statusName),
      ],
    );
    if (picked == null) return;
    onSelected(OrderStatus(statusID: picked.id, statusName: picked.name));
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: AppRadius.field,
      onTap: _isEnabled ? () => _open(context) : null,
      child: StatusSelectBox(
        style: StatusMapper.style(statusName),
        isLarge: true,
      ),
    );
  }
}
