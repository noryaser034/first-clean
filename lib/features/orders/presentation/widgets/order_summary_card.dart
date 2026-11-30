import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:first_clean/features/orders/presentation/order_dimens.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_summary_row.dart';
import 'package:flutter/material.dart';

class OrderSummaryCard extends StatelessWidget {
  const OrderSummaryCard({required this.receipt, super.key});

  final OrderReceipt receipt;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.fromLTRB(
        AppDimens.s20,
        OrderDimens.summaryTop,
        AppDimens.s20,
        AppDimens.s14,
      ),
      child: Column(
        children: [
          OrderSummaryRow(
            label: OrderStrings.orderNumber,
            value: OrderStrings.number(receipt.orderID),
          ),
          const Divider(),
          OrderSummaryRow(
            label: AppStrings.subTotal,
            value: MoneyFormatter.format(receipt.subTotal),
          ),
          const Divider(),
          OrderSummaryRow(
            label: OrderStrings.discount,
            value: MoneyFormatter.discount(receipt.discountAmount),
            valueColor: AppColors.success,
          ),
          const Divider(),
          OrderSummaryRow(
            label: AppStrings.total,
            value: MoneyFormatter.format(receipt.totalAmount),
            style: AppTextStyles.bodyStrong,
          ),
        ],
      ),
    );
  }
}
