import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class InvoiceRow extends StatelessWidget {
  const InvoiceRow({
    required this.label,
    required this.value,
    this.labelStyle,
    this.valueStyle,
    this.valueColor,
    super.key,
  });

  final String label;
  final String value;
  final TextStyle? labelStyle;
  final TextStyle? valueStyle;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style:
                labelStyle ??
                AppTextStyles.bodyMeta.copyWith(color: AppColors.textMuted),
          ),
        ),
        Text(
          value,
          style: (valueStyle ?? AppTextStyles.bodyMeta).copyWith(
            color: valueColor,
          ),
        ),
      ],
    );
  }
}
