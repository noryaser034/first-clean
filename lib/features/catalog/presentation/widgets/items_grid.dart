import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/app_snack_bar.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/presentation/catalog_dimens.dart';
import 'package:first_clean/features/catalog/presentation/cubits/home_cubit.dart';
import 'package:first_clean/features/catalog/presentation/widgets/item_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ItemsGrid extends StatelessWidget {
  const ItemsGrid({required this.items, required this.openedItemId, super.key});

  final List<Item> items;
  final int? openedItemId;

  @override
  Widget build(BuildContext context) {
    return SliverGrid.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: CatalogDimens.gridColumns,
        mainAxisSpacing: CatalogDimens.gridSpacing,
        crossAxisSpacing: CatalogDimens.gridSpacing,
        mainAxisExtent: _cardHeight(context),
      ),
      itemCount: items.length,
      itemBuilder: (context, index) => ItemCard(
        item: items[index],
        isHighlighted: items[index].itemID == openedItemId,
        onTap: () => _open(context, items[index].itemID),
      ),
    );
  }

  double _cardHeight(BuildContext context) {
    const textHeight = CatalogDimens.itemCardTextHeight;
    final scaled = MediaQuery.textScalerOf(context).scale(textHeight);
    return CatalogDimens.itemCardHeight + scaled - textHeight;
  }

  void _open(BuildContext context, int itemId) {
    AppSnackBar.dismiss(context);
    context.read<HomeCubit>().open(itemId);
    context.go(Routes.item(itemId));
  }
}
