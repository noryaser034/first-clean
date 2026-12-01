import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_search_field.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/orders_filter_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_orders_heading.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/search_toggle.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminOrdersHeader extends StatelessWidget {
  const AdminOrdersHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final filter = context.read<OrdersFilterCubit>();
    final isSearching = context.select(
      (OrdersFilterCubit cubit) => cubit.state.isSearching,
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: isSearching
              ? AppSearchField(
                  hint: AdminOrderStrings.searchHint,
                  onChanged: filter.search,
                )
              : const AdminOrdersHeading(),
        ),
        const SizedBox(width: AppDimens.s12),
        const Padding(
          padding: EdgeInsets.only(top: AdminOrderDimens.searchButtonTop),
          child: SearchToggle(),
        ),
      ],
    );
  }
}
