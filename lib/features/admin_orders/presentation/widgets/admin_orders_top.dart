import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_orders_header.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/source_segments.dart';
import 'package:flutter/widgets.dart';

class AdminOrdersTop extends StatelessWidget {
  const AdminOrdersTop({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        AdminOrdersHeader(),
        SizedBox(height: AdminOrderDimens.headerGap),
        SourceSegments(),
      ],
    );
  }
}
