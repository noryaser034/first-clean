import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/widgets/segmented_control.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/order_source.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/orders_filter_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SourceSegments extends StatelessWidget {
  const SourceSegments({super.key});

  static const _labels = [
    AdminOrderStrings.all,
    AppStrings.online,
    AppStrings.offline,
  ];

  @override
  Widget build(BuildContext context) {
    final filter = context.watch<OrdersFilterCubit>();
    return SegmentedControl(
      labels: _labels,
      selectedIndex: filter.state.source.index,
      onSelected: (index) => filter.selectSource(OrderSource.values[index]),
    );
  }
}
