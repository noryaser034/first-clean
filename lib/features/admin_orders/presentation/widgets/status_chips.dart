import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_statuses_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/online_statuses_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/order_source.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/orders_filter_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/status_chips_bar.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StatusChips extends StatelessWidget {
  const StatusChips({super.key});

  @override
  Widget build(BuildContext context) {
    final source = context.watch<OrdersFilterCubit>().state.source;
    final bar = switch (source) {
      OrderSource.all => null,
      OrderSource.online => const StatusChipsBar<OnlineStatusesCubit>(),
      OrderSource.offline => const StatusChipsBar<OfflineStatusesCubit>(),
    };
    if (bar == null) return const SizedBox.shrink();
    return Padding(
      key: ValueKey(source),
      padding: const EdgeInsets.only(bottom: AppDimens.s16),
      child: bar,
    );
  }
}
