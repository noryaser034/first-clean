import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/status_mapper.dart';
import 'package:first_clean/core/widgets/title_subtitle.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_summary.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminOrdersHeading extends StatelessWidget {
  const AdminOrdersHeading({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = switch (context.watch<AdminOrdersCubit>().state) {
      AdminOrdersLoaded(:final overview) => overview.orders,
      _ => const <AdminOrderSummary>[],
    };
    return TitleSubtitle(
      title: AppStrings.orders,
      subtitle: AdminOrderStrings.counts(
        orders.length,
        orders.where(_isPending).length,
      ),
      titleStyle: AppTextStyles.h1,
      subtitleStyle: AppTextStyles.bodyMeta.copyWith(
        color: AppColors.textMuted,
      ),
      spacing: 0,
    );
  }

  bool _isPending(AdminOrderSummary order) =>
      StatusMapper.apiName(order.statusName) == StatusMapper.pending;
}
