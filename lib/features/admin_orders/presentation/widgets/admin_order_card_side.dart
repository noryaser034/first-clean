import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:flutter/widgets.dart';

class AdminOrderCardSide extends StatelessWidget {
  const AdminOrderCardSide({
    required this.text,
    required this.gap,
    required this.alignment,
    required this.label,
    super.key,
  });

  final String text;
  final double gap;
  final CrossAxisAlignment alignment;
  final Widget label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignment,
      spacing: gap,
      children: [
        Text(text, style: AppTextStyles.bodyStrong),
        label,
      ],
    );
  }
}
