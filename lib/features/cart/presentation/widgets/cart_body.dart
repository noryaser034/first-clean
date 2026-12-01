import 'package:first_clean/core/widgets/bottom_action.dart';
import 'package:first_clean/core/widgets/loading_state.dart';
import 'package:first_clean/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:first_clean/features/cart/presentation/cubits/checkout_cubit.dart';
import 'package:first_clean/features/cart/presentation/widgets/cart_content.dart';
import 'package:first_clean/features/cart/presentation/widgets/cart_empty.dart';
import 'package:first_clean/features/cart/presentation/widgets/confirm_order_button.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartBody extends StatelessWidget {
  const CartBody({super.key});

  @override
  Widget build(BuildContext context) {
    final lines = context.select((CartCubit cart) => cart.state).lines;
    final isBusy = context.select((CheckoutCubit cubit) => cubit.state.isBusy);
    if (lines.isEmpty) return isBusy ? const LoadingState() : const CartEmpty();
    return BottomAction(
      action: ConfirmOrderButton(lines: lines),
      child: AbsorbPointer(
        absorbing: isBusy,
        child: CartContent(lines: lines),
      ),
    );
  }
}
