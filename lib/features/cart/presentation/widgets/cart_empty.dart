import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/empty_state.dart';
import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/features/cart/presentation/cart_strings.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CartEmpty extends StatelessWidget {
  const CartEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: AppAssets.cart,
      title: CartStrings.emptyTitle,
      message: CartStrings.emptyMessage,
      action: PrimaryButton(
        label: CartStrings.browse,
        onPressed: () => context.go(Routes.home),
      ),
    );
  }
}
