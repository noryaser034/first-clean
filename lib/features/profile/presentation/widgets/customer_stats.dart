import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:first_clean/core/widgets/stat_entry.dart';
import 'package:first_clean/core/widgets/stats_card.dart';
import 'package:first_clean/features/orders/presentation/cubits/orders_cubit.dart';
import 'package:first_clean/features/orders/presentation/cubits/orders_state.dart';
import 'package:first_clean/features/profile/presentation/order_stats.dart';
import 'package:first_clean/features/profile/presentation/profile_strings.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomerStats extends StatelessWidget {
  const CustomerStats({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = switch (context.watch<OrdersCubit>().state) {
      OrdersLoaded(:final orders) => OrderStats(orders),
      _ => null,
    };
    return StatsCard(
      entries: [
        StatEntry(
          value: _text(stats?.count),
          label: ProfileStrings.orders,
          color: AppColors.primary,
        ),
        StatEntry(
          value: _text(stats?.active),
          label: ProfileStrings.activeOrders,
          color: AppColors.info,
        ),
        StatEntry(
          value: stats == null
              ? ProfileStrings.unknownStat
              : MoneyFormatter.format(stats.total),
          label: ProfileStrings.ordersTotal,
          color: AppColors.success,
        ),
      ],
    );
  }

  String _text(int? count) => count?.toString() ?? ProfileStrings.unknownStat;
}
