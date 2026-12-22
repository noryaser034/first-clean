import 'package:first_clean/core/widgets/app_checkbox_row.dart';
import 'package:first_clean/features/cart/presentation/cart_strings.dart';
import 'package:first_clean/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:first_clean/features/cart/presentation/cubits/checkout_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DynamicPricingAgreement extends StatelessWidget {
  const DynamicPricingAgreement({super.key});

  @override
  Widget build(BuildContext context) {
    final hasDynamic = context.select(
      (CartCubit cart) => cart.state.hasDynamicPrice,
    );
    if (!hasDynamic) return const SizedBox.shrink();
    final checkout = context.watch<CheckoutCubit>();
    return AppCheckboxRow(
      label: CartStrings.agreeDynamic,
      isChecked: checkout.state.agreedToDynamicPricing,
      onChanged: (agreed) => checkout.agreeToDynamicPricing(agreed: agreed),
    );
  }
}
