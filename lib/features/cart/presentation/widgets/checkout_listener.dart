import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/app_snack_bar.dart';
import 'package:first_clean/features/addresses/presentation/cubits/addresses_cubit.dart';
import 'package:first_clean/features/cart/presentation/checkout_messages.dart';
import 'package:first_clean/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:first_clean/features/cart/presentation/cubits/checkout_cubit.dart';
import 'package:first_clean/features/cart/presentation/cubits/checkout_state.dart';
import 'package:first_clean/features/cart/presentation/cubits/checkout_status.dart';
import 'package:first_clean/features/orders/domain/order_errors.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CheckoutListener extends StatelessWidget {
  const CheckoutListener({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<CheckoutCubit, CheckoutState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) => _onStatus(context, state.status),
      child: child,
    );
  }

  void _onStatus(BuildContext context, CheckoutStatus status) {
    switch (status) {
      case CheckoutPlaced(:final receipt):
        AppSnackBar.dismiss(context);
        context.go(Routes.orderSuccess(receipt.orderID), extra: receipt);
        context.read<CartCubit>().clear();
      case CheckoutFailed(:final failure):
        AppSnackBar.error(context, CheckoutMessages.of(failure));
        _refreshAddresses(context, failure);
      case CheckoutIdle() || CheckoutSubmitting():
        break;
    }
  }

  void _refreshAddresses(BuildContext context, Failure failure) {
    if (failure case ApiFailure(serverMessage: OrderErrors.addressNotFound)) {
      context.read<AddressesCubit>().load();
    }
  }
}
