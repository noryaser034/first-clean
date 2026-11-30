import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/cart/presentation/widgets/coupon_code.dart';
import 'package:flutter/widgets.dart';

class CouponLabel extends StatelessWidget {
  const CouponLabel({required this.label, required this.color, super.key});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Flexible(child: CouponCode(color: color)),
        const SizedBox(width: AppDimens.s8),
        Text(label, style: AppTextStyles.labelStrong.copyWith(color: color)),
      ],
    );
  }
}
