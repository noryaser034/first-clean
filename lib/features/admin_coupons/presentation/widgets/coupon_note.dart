import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_dimens.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_strings.dart';
import 'package:flutter/widgets.dart';

class CouponNote extends StatelessWidget {
  const CouponNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: CouponDimens.noteHeight),
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.cardPadding),
      decoration: const BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: AppRadius.button,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: CouponDimens.noteGap,
        children: [
          Text(
            CouponStrings.usesNote,
            style: AppTextStyles.captionStrong.copyWith(
              color: AppColors.primaryDark,
            ),
          ),
          Text(
            CouponStrings.expiryNote,
            style: AppTextStyles.caption.copyWith(color: AppColors.primaryDark),
          ),
        ],
      ),
    );
  }
}
