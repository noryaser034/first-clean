import 'package:first_clean/core/widgets/app_snack_bar.dart';
import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/features/cart/domain/entities/cart_line.dart';
import 'package:first_clean/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:first_clean/features/catalog/presentation/catalog_strings.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AddToCartButton extends StatelessWidget {
  const AddToCartButton({required this.line, super.key});

  final CartLine line;

  @override
  Widget build(BuildContext context) {
    return PrimaryButton(
      label: CatalogStrings.addToCart,
      isDense: true,
      onPressed: () => _add(context),
    );
  }

  void _add(BuildContext context) {
    context.read<CartCubit>().add(line);
    AppSnackBar.success(context, CatalogStrings.addedToCart);
    context.pop();
  }
}
