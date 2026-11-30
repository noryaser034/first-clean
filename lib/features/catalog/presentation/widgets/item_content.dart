import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/catalog/presentation/cubits/item_selection_state.dart';
import 'package:first_clean/features/catalog/presentation/widgets/item_hero.dart';
import 'package:first_clean/features/catalog/presentation/widgets/quantity_row.dart';
import 'package:first_clean/features/catalog/presentation/widgets/service_list.dart';
import 'package:first_clean/features/catalog/presentation/widgets/services_heading.dart';
import 'package:flutter/widgets.dart';

class ItemContent extends StatelessWidget {
  const ItemContent({required this.state, super.key});

  final ItemSelectionState state;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppDimens.screenPadding,
        AppDimens.s8,
        AppDimens.screenPadding,
        AppDimens.s16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ItemHero(itemName: state.item.itemName),
          const SizedBox(height: AppDimens.s14),
          const ServicesHeading(),
          const SizedBox(height: AppDimens.s12),
          ServiceList(services: state.item.services, selected: state.service),
          const SizedBox(height: AppDimens.s10),
          QuantityRow(quantity: state.quantity),
        ],
      ),
    );
  }
}
