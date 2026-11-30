import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/invoice_card.dart';
import 'package:first_clean/core/widgets/section_header.dart';
import 'package:first_clean/features/orders/domain/entities/order_details.dart';
import 'package:first_clean/features/orders/presentation/order_dimens.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_item_card.dart';
import 'package:flutter/widgets.dart';

class OrderItemsSection extends StatelessWidget {
  const OrderItemsSection({required this.details, super.key});

  final OrderDetails details;

  @override
  Widget build(BuildContext context) {
    final receipt = details.receipt;
    return Column(
      children: [
        const SectionHeader(title: AppStrings.items),
        const SizedBox(height: OrderDimens.headerGap),
        Column(
          spacing: OrderDimens.itemCardGap,
          children: [
            for (final item in details.items) OrderItemCard(item: item),
          ],
        ),
        const SizedBox(height: AppDimens.s16),
        InvoiceCard(
          subTotal: receipt.subTotal,
          discount: receipt.discountAmount,
          total: receipt.totalAmount,
        ),
      ],
    );
  }
}
