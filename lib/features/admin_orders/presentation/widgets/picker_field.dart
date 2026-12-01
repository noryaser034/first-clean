import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:flutter/widgets.dart';

class PickerField extends StatelessWidget {
  const PickerField({required this.label, required this.child, super.key});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AdminOrderDimens.pickerLabelGap,
      children: [
        Text(label, style: AppTextStyles.captionLabel),
        child,
      ],
    );
  }
}
