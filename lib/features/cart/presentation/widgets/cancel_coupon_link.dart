import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_text_link.dart';
import 'package:first_clean/features/cart/presentation/cart_strings.dart';
import 'package:first_clean/features/cart/presentation/cubits/checkout_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CancelCouponLink extends StatelessWidget {
  const CancelCouponLink({super.key});

  @override
  Widget build(BuildContext context) {
    return AppTextLink(
      label: CartStrings.cancelCoupon,
      style: AppTextStyles.labelStrong,
      color: AppColors.danger,
      onPressed: context.read<CheckoutCubit>().cancelCoupon,
    );
  }
}
