import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/app_top_bar.dart';
import 'package:first_clean/core/widgets/back_redirect.dart';
import 'package:first_clean/core/widgets/on_start.dart';
import 'package:first_clean/features/addresses/presentation/cubits/addresses_cubit.dart';
import 'package:first_clean/features/cart/presentation/cubits/checkout_cubit.dart';
import 'package:first_clean/features/cart/presentation/widgets/cart_body.dart';
import 'package:first_clean/features/cart/presentation/widgets/checkout_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<CheckoutCubit>(),
      child: BackRedirect(
        location: Routes.home,
        child: Scaffold(
          appBar: AppTopBar(
            title: AppStrings.cart,
            onBack: () => context.go(Routes.home),
          ),
          body: OnStart(
            action: (context) => context.read<AddressesCubit>().loadIfNeeded(),
            child: const CheckoutListener(child: CartBody()),
          ),
        ),
      ),
    );
  }
}
