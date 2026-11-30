import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/invoice_row.dart';
import 'package:first_clean/features/orders/presentation/order_dimens.dart';
import 'package:flutter/widgets.dart';

class OrderSummaryRow extends StatelessWidget {
  const OrderSummaryRow({
    required this.label,
    required this.value,
    this.style,
    this.valueColor,
    super.key,
  });

  final String label;
  final String value;
  final TextStyle? style;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(
        minHeight: OrderDimens.summaryRowHeight,
      ),
      child: InvoiceRow(
        label: label,
        value: value,
        labelStyle:
            style ??
            AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
        valueStyle: style ?? AppTextStyles.bodySmall,
        valueColor: valueColor,
      ),
    );
  }
}
