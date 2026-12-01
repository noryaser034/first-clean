import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/widgets/stat_entry.dart';
import 'package:first_clean/core/widgets/stats_card.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_stats.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_state.dart';
import 'package:first_clean/features/admin_profile/presentation/admin_profile_strings.dart';
import 'package:first_clean/features/profile/presentation/profile_strings.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminStats extends StatelessWidget {
  const AdminStats({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = switch (context.watch<AdminOrdersCubit>().state) {
      AdminOrdersLoaded(:final overview) => AdminOrderStats(overview.orders),
      _ => null,
    };
    return StatsCard(
      entries: [
        StatEntry(
          value: _text(stats?.count),
          label: AdminProfileStrings.allOrders,
          color: AppColors.primary,
        ),
        StatEntry(
          value: _text(stats?.pending),
          label: AdminProfileStrings.pending,
          color: AppColors.textMuted,
        ),
        StatEntry(
          value: _text(stats?.online),
          label: AppStrings.online,
          color: AppColors.success,
        ),
      ],
    );
  }

  String _text(int? count) => count?.toString() ?? ProfileStrings.unknownStat;
}
