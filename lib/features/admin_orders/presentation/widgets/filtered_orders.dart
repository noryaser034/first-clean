import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_summary.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/order_source.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/orders_filter_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_order_card.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_orders_empty.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FilteredOrders extends StatelessWidget {
  const FilteredOrders({required this.orders, super.key});

  final List<AdminOrderSummary> orders;

  @override
  Widget build(BuildContext context) {
    final filter = context.watch<OrdersFilterCubit>().state;
    final visible = filter.apply(orders);
    if (visible.isEmpty) {
      return SliverToBoxAdapter(
        child: AdminOrdersEmpty(hasOrders: orders.isNotEmpty),
      );
    }
    return SliverList.separated(
      itemCount: visible.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppDimens.s10),
      itemBuilder: (_, index) => AdminOrderCard(
        order: visible[index],
        showsStatus: filter.source != OrderSource.all,
      ),
    );
  }
}
