import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_orders_result.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_orders_top.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/status_chips.dart';
import 'package:flutter/widgets.dart';

class AdminOrdersScroll extends StatelessWidget {
  const AdminOrdersScroll({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomScrollView(
      physics: AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            AppDimens.screenPadding,
            AdminOrderDimens.listTop,
            AppDimens.screenPadding,
            AppDimens.s14,
          ),
          sliver: SliverToBoxAdapter(child: AdminOrdersTop()),
        ),
        SliverToBoxAdapter(child: StatusChips()),
        SliverPadding(padding: EdgeInsets.only(top: AppDimens.s16)),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
          sliver: AdminOrdersResult(),
        ),
        SliverPadding(
          padding: EdgeInsets.only(bottom: AdminOrderDimens.listBottom),
        ),
      ],
    );
  }
}
