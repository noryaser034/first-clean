import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/section_header.dart';
import 'package:first_clean/features/addresses/presentation/widgets/address_picker.dart';
import 'package:first_clean/features/cart/presentation/cart_dimens.dart';
import 'package:first_clean/features/cart/presentation/cart_strings.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class CartAddresses extends StatelessWidget {
  const CartAddresses({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionHeader(
          title: CartStrings.deliveryAddress,
          actionLabel: CartStrings.newAddress,
          onAction: () => context.go(Routes.cartNewAddress),
        ),
        const SizedBox(height: CartDimens.headerGap),
        const AddressPicker(),
      ],
    );
  }
}
