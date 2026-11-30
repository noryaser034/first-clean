import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_text_link.dart';
import 'package:first_clean/features/cart/presentation/cart_strings.dart';
import 'package:first_clean/features/cart/presentation/cubits/checkout_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ApplyCouponLink extends StatelessWidget {
  const ApplyCouponLink({super.key});

  @override
  Widget build(BuildContext context) {
    final checkout = context.watch<CheckoutCubit>();
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: AppDimens.s16),
      child: AppTextLink(
        label: CartStrings.applyCoupon,
        style: AppTextStyles.labelStrong,
        onPressed: checkout.state.hasCoupon ? checkout.applyCoupon : null,
      ),
    );
  }
}
