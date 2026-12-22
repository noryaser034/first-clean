import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/utils/days_formatter.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:first_clean/core/widgets/radio_card.dart';
import 'package:first_clean/features/catalog/domain/entities/item_service.dart';
import 'package:first_clean/features/catalog/presentation/catalog_strings.dart';
import 'package:first_clean/features/catalog/presentation/cubits/item_selection_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServiceList extends StatelessWidget {
  const ServiceList({
    required this.services,
    required this.selected,
    super.key,
  });

  final List<ItemService> services;
  final ItemService selected;

  @override
  Widget build(BuildContext context) {
    final selection = context.read<ItemSelectionCubit>();
    return Column(
      spacing: AppDimens.s12,
      children: [
        for (final service in services)
          RadioCard(
            title: service.serviceName,
            subtitle: CatalogStrings.readyWithin(
              DaysFormatter.format(service.durationDays),
            ),
            trailingText: service.isDynamicPrice
                ? CatalogStrings.dynamicPrice
                : MoneyFormatter.format(service.price),
            isSelected: service == selected,
            onTap: () => selection.select(service),
          ),
      ],
    );
  }
}
