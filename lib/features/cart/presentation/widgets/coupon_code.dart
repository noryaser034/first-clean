import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/cart/presentation/cubits/checkout_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CouponCode extends StatelessWidget {
  const CouponCode({required this.color, super.key});

  final Color color;

  @override
  Widget build(BuildContext context) {
    final code = context.select(
      (CheckoutCubit checkout) => checkout.state.couponCode,
    );
    return Text(
      code,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: AppTextStyles.bodyStrong.copyWith(color: color),
    );
  }
}
