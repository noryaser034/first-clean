import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/widgets/empty_state.dart';
import 'package:first_clean/core/widgets/error_state.dart';
import 'package:first_clean/core/widgets/loading_state.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/presentation/catalog_strings.dart';
import 'package:first_clean/features/catalog/presentation/cubits/catalog_cubit.dart';
import 'package:first_clean/features/catalog/presentation/cubits/catalog_state.dart';
import 'package:first_clean/features/catalog/presentation/widgets/item_selection_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemBody extends StatelessWidget {
  const ItemBody({required this.itemId, required this.state, super.key});

  final int? itemId;
  final CatalogState state;

  @override
  Widget build(BuildContext context) => switch (state) {
    CatalogLoading() => const LoadingState(),
    CatalogFailed(:final failure) => ErrorState(
      message: failure.message,
      onRetry: context.read<CatalogCubit>().load,
    ),
    CatalogLoaded() => _loaded(state.itemById(itemId)),
  };

  Widget _loaded(Item? item) {
    if (item == null) {
      return const EmptyState(
        icon: AppAssets.shirt,
        title: CatalogStrings.missingItemTitle,
        message: CatalogStrings.missingItemMessage,
      );
    }
    if (item.services.isEmpty) {
      return const EmptyState(
        icon: AppAssets.shirt,
        title: CatalogStrings.noServicesTitle,
        message: CatalogStrings.noServicesMessage,
      );
    }
    return ItemSelectionView(key: ValueKey(item), item: item);
  }
}
