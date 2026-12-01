import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/widgets/empty_state.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/presentation/catalog_strings.dart';
import 'package:first_clean/features/catalog/presentation/cubits/home_cubit.dart';
import 'package:first_clean/features/catalog/presentation/widgets/items_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemsResult extends StatelessWidget {
  const ItemsResult({required this.items, super.key});

  static const _noItems = SliverToBoxAdapter(
    child: EmptyState(
      icon: AppAssets.shirt,
      title: CatalogStrings.noItemsTitle,
      message: CatalogStrings.noItemsMessage,
    ),
  );

  static const _noMatch = SliverToBoxAdapter(
    child: EmptyState(
      icon: AppAssets.search,
      title: CatalogStrings.noMatchTitle,
      message: CatalogStrings.noMatchMessage,
    ),
  );

  final List<Item> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return _noItems;
    final home = context.watch<HomeCubit>().state;
    final visible = home.visible(items);
    if (visible.isEmpty) return _noMatch;
    return ItemsGrid(items: visible, openedItemId: home.openedItemId);
  }
}
