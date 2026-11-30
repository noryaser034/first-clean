import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/orders/domain/entities/order_details.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_items_section.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_status_section.dart';
import 'package:flutter/widgets.dart';

class OrderDetailsContent extends StatelessWidget {
  const OrderDetailsContent({required this.details, super.key});

  final OrderDetails details;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(top: AppDimens.s8, bottom: AppDimens.s24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          OrderStatusSection(statusName: details.statusName),
          const SizedBox(height: AppDimens.s24),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimens.screenPadding,
            ),
            child: OrderItemsSection(details: details),
          ),
        ],
      ),
    );
  }
}
