import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/widgets/field_label.dart';
import 'package:first_clean/features/cart/presentation/cart_strings.dart';
import 'package:first_clean/features/cart/presentation/cubits/checkout_cubit.dart';
import 'package:first_clean/features/cart/presentation/cubits/coupon_stage.dart';
import 'package:first_clean/features/cart/presentation/widgets/coupon_field.dart';
import 'package:first_clean/features/cart/presentation/widgets/coupon_tag.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CouponSection extends StatelessWidget {
  const CouponSection({super.key});

  @override
  Widget build(BuildContext context) {
    final stage = context.select(
      (CheckoutCubit checkout) => checkout.state.couponStage,
    );
    return FieldLabel(
      label: CartStrings.coupon,
      child: switch (stage) {
        CouponStage.editing => const CouponField(),
        CouponStage.applied => const CouponTag(
          label: CartStrings.couponApplied,
          foreground: AppColors.success,
          background: AppColors.successLight,
        ),
        CouponStage.rejected => const CouponTag(
          label: CartStrings.couponRejected,
          foreground: AppColors.danger,
          background: AppColors.dangerLight,
        ),
      },
    );
  }
}
