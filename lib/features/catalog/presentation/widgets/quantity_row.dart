import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/quantity_stepper.dart';
import 'package:first_clean/features/catalog/presentation/catalog_strings.dart';
import 'package:first_clean/features/catalog/presentation/cubits/item_selection_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuantityRow extends StatelessWidget {
  const QuantityRow({required this.quantity, super.key});

  final int quantity;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(CatalogStrings.quantity, style: AppTextStyles.title),
        QuantityStepper(
          quantity: quantity,
          onChanged: context.read<ItemSelectionCubit>().changeQuantity,
        ),
      ],
    );
  }
}
