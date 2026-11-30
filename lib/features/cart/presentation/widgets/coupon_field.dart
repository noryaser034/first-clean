import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/field_hint.dart';
import 'package:first_clean/features/cart/presentation/cart_dimens.dart';
import 'package:first_clean/features/cart/presentation/cart_strings.dart';
import 'package:first_clean/features/cart/presentation/cubits/checkout_cubit.dart';
import 'package:first_clean/features/cart/presentation/widgets/apply_coupon_link.dart';
import 'package:first_clean/features/cart/presentation/widgets/coupon_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CouponField extends StatelessWidget {
  const CouponField({super.key});

  @override
  Widget build(BuildContext context) {
    final checkout = context.read<CheckoutCubit>();
    return TextField(
      onChanged: checkout.changeCoupon,
      onSubmitted: (_) => checkout.applyCoupon(),
      autocorrect: false,
      textCapitalization: TextCapitalization.characters,
      textInputAction: TextInputAction.done,
      style: AppTextStyles.body,
      decoration: const InputDecoration(
        hint: FieldHint(text: CartStrings.couponHint),
        prefixIcon: CouponIcon(color: AppColors.textMuted),
        suffixIcon: ApplyCouponLink(),
        contentPadding: EdgeInsets.symmetric(
          vertical: CartDimens.couponVerticalPadding,
        ),
      ),
    );
  }
}
