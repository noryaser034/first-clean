import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/widgets/app_text_link.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_dimens.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_strings.dart';
import 'package:first_clean/features/admin_coupons/presentation/expiry_choice.dart';
import 'package:first_clean/features/admin_coupons/presentation/widgets/expiry_calendar.dart';
import 'package:flutter/material.dart';

class ExpiryDialog extends StatelessWidget {
  const ExpiryDialog({required this.selected, super.key});

  final DateTime? selected;

  @override
  Widget build(BuildContext context) {
    final navigator = Navigator.of(context);
    return AlertDialog(
      backgroundColor: AppColors.surface,
      surfaceTintColor: AppColors.transparent,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.card),
      contentPadding: const EdgeInsets.all(AppDimens.s8),
      content: SizedBox(
        width: CouponDimens.calendarWidth,
        height: CouponDimens.calendarHeight,
        child: ExpiryCalendar(
          selected: selected,
          onSelected: (day) => navigator.pop(ExpiryChoice(day)),
        ),
      ),
      actions: [
        AppTextLink(
          label: CouponStrings.noExpiry,
          onPressed: () => navigator.pop(const ExpiryChoice(null)),
        ),
        AppTextLink(
          label: CouponStrings.cancel,
          color: AppColors.textMuted,
          onPressed: navigator.pop,
        ),
      ],
    );
  }
}
