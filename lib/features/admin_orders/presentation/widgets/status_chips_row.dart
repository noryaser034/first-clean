import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/status_chip.dart';
import 'package:flutter/widgets.dart';

class StatusChipsRow extends StatelessWidget {
  const StatusChipsRow({required this.statuses, super.key});

  final List<OrderStatus> statuses;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
      child: Row(
        spacing: AppDimens.s8,
        children: [
          const StatusChip(label: AdminOrderStrings.all),
          for (final status in statuses)
            StatusChip(label: status.statusName, statusId: status.statusID),
        ],
      ),
    );
  }
}
