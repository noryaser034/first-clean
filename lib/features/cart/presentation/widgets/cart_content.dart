import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/cart/domain/entities/cart_line.dart';
import 'package:first_clean/features/cart/presentation/cart_dimens.dart';
import 'package:first_clean/features/cart/presentation/widgets/cart_addresses.dart';
import 'package:first_clean/features/cart/presentation/widgets/cart_invoice.dart';
import 'package:first_clean/features/cart/presentation/widgets/cart_lines.dart';
import 'package:first_clean/features/cart/presentation/widgets/coupon_section.dart';
import 'package:first_clean/features/cart/presentation/widgets/dynamic_pricing_agreement.dart';
import 'package:flutter/widgets.dart';

class CartContent extends StatelessWidget {
  const CartContent({required this.lines, super.key});

  final List<CartLine> lines;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: CartDimens.firstHeaderTop),
        CartLines(lines: lines),
        const SizedBox(height: CartDimens.sectionTop),
        const CartAddresses(),
        const SizedBox(height: CartDimens.couponTop),
        const CouponSection(),
        const SizedBox(height: AppDimens.s12),
        const CartInvoice(),
        const DynamicPricingAgreement(),
        const SizedBox(height: AppDimens.s16),
      ],
    );
  }
}
