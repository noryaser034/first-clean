import 'package:first_clean/core/widgets/invoice_card.dart';
import 'package:first_clean/features/cart/presentation/cart_strings.dart';
import 'package:first_clean/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:first_clean/features/cart/presentation/cubits/checkout_cubit.dart';
import 'package:first_clean/features/cart/presentation/cubits/coupon_stage.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartInvoice extends StatelessWidget {
  const CartInvoice({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.select((CartCubit cart) => cart.state);
    final estimate = cart.estimateTotal;
    final stage = context.select(
      (CheckoutCubit checkout) => checkout.state.couponStage,
    );
    return InvoiceCard(
      subTotal: estimate,
      discount: 0,
      total: estimate,
      totalNote: cart.hasDynamicPrice ? CartStrings.pendingPrices : null,
      discountText: stage == CouponStage.applied
          ? CartStrings.discountPending
          : null,
    );
  }
}
