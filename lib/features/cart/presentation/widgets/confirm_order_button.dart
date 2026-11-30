import 'package:first_clean/core/widgets/app_snack_bar.dart';
import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/features/addresses/presentation/cubits/addresses_cubit.dart';
import 'package:first_clean/features/cart/domain/entities/cart_line.dart';
import 'package:first_clean/features/cart/presentation/cart_strings.dart';
import 'package:first_clean/features/cart/presentation/cubits/checkout_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ConfirmOrderButton extends StatelessWidget {
  const ConfirmOrderButton({required this.lines, super.key});

  final List<CartLine> lines;

  @override
  Widget build(BuildContext context) {
    return PrimaryButton(
      label: CartStrings.confirm,
      isLoading: context.select((CheckoutCubit cubit) => cubit.state.isBusy),
      onPressed: () => _confirm(context),
    );
  }

  void _confirm(BuildContext context) {
    final addressId = context.read<AddressesCubit>().state.selectedAddressId;
    if (addressId == null) {
      return AppSnackBar.error(context, CartStrings.chooseAddress);
    }
    FocusScope.of(context).unfocus();
    context.read<CheckoutCubit>().placeOrder(lines, addressId);
  }
}
