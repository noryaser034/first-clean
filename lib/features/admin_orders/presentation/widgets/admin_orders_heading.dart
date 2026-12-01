import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/title_subtitle.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_stats.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminOrdersHeading extends StatelessWidget {
  const AdminOrdersHeading({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = AdminOrderStats(switch (context
        .watch<AdminOrdersCubit>()
        .state) {
      AdminOrdersLoaded(:final overview) => overview.orders,
      _ => const [],
    });
    return TitleSubtitle(
      title: AppStrings.orders,
      subtitle: AdminOrderStrings.counts(stats.count, stats.pending),
      titleStyle: AppTextStyles.h1,
      subtitleStyle: AppTextStyles.bodyMeta.copyWith(
        color: AppColors.textMuted,
      ),
      spacing: 0,
    );
  }
}
