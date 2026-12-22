import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/invoice_row.dart';
import 'package:flutter/material.dart';

class InvoiceCard extends StatelessWidget {
  const InvoiceCard({
    required this.subTotal,
    required this.discount,
    required this.total,
    this.discountText,
    this.totalNote,
    super.key,
  });

  final num subTotal;
  final num discount;
  final num total;
  final String? discountText;
  final String? totalNote;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.cardPadding,
        vertical: AppDimens.s12,
      ),
      child: Column(
        children: [
          InvoiceRow(
            label: AppStrings.subTotal,
            value: MoneyFormatter.format(subTotal),
          ),
          const SizedBox(height: AppDimens.s4),
          InvoiceRow(
            label: AppStrings.couponDiscount,
            value: discountText ?? MoneyFormatter.discount(discount),
            valueColor: AppColors.success,
          ),
          const SizedBox(height: AppDimens.s8),
          const Divider(),
          const SizedBox(height: AppDimens.s8),
          InvoiceRow(
            label: AppStrings.total,
            value: MoneyFormatter.format(total),
            labelStyle: AppTextStyles.bodyStrong,
            valueStyle: AppTextStyles.bodyStrong,
          ),
          if (totalNote case final note?)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(note, style: AppTextStyles.caption),
            ),
        ],
      ),
    );
  }
}
