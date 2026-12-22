import 'package:first_clean/core/widgets/on_start.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/order_statuses_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/order_statuses_state.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/status_chips_failed.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/status_chips_loading.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/status_chips_row.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StatusChipsBar<C extends OrderStatusesCubit> extends StatelessWidget {
  const StatusChipsBar({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<C>();
    return OnStart(
      action: (_) => cubit.load(),
      child: BlocBuilder<C, OrderStatusesState>(
        builder: (_, state) => switch (state) {
          OrderStatusesLoaded(:final statuses) => StatusChipsRow(
            statuses: statuses,
          ),
          OrderStatusesFailed() => StatusChipsFailed(onRetry: cubit.load),
          _ => const StatusChipsLoading(),
        },
      ),
    );
  }
}
