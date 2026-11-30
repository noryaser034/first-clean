import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/features/cart/presentation/widgets/cancel_coupon_link.dart';
import 'package:first_clean/features/cart/presentation/widgets/coupon_icon.dart';
import 'package:first_clean/features/cart/presentation/widgets/coupon_label.dart';
import 'package:flutter/widgets.dart';

class CouponTag extends StatelessWidget {
  const CouponTag({
    required this.label,
    required this.foreground,
    required this.background,
    super.key,
  });

  final String label;
  final Color foreground;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: AppRadius.field,
        border: Border.all(
          color: foreground,
          width: AppDimens.fieldBorderWidth,
        ),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.only(end: AppDimens.s16),
        child: Row(
          children: [
            CouponIcon(color: foreground),
            Expanded(
              child: CouponLabel(label: label, color: foreground),
            ),
            const CancelCouponLink(),
          ],
        ),
      ),
    );
  }
}
