import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/utils/status_mapper.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_state.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/status_chip.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StatusChips extends StatelessWidget {
  const StatusChips({super.key});

  @override
  Widget build(BuildContext context) {
    final statuses = switch (context.watch<AdminOrdersCubit>().state) {
      AdminOrdersLoaded(:final overview) => overview.statuses,
      _ => const <OrderStatus>[],
    };
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
      child: Row(
        spacing: AppDimens.s8,
        children: [
          const StatusChip(label: AdminOrderStrings.allStatuses),
          for (final status in statuses)
            StatusChip(
              label: StatusMapper.style(status.statusName).label,
              statusId: status.statusID,
            ),
        ],
      ),
    );
  }
}
