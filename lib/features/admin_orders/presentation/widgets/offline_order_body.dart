import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/widgets/empty_state.dart';
import 'package:first_clean/core/widgets/error_state.dart';
import 'package:first_clean/core/widgets/loading_state.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/offline_order_form.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/presentation/cubits/catalog_cubit.dart';
import 'package:first_clean/features/catalog/presentation/cubits/catalog_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OfflineOrderBody extends StatelessWidget {
  const OfflineOrderBody({super.key});

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogCubit>();
    return switch (catalog.state) {
      CatalogLoading() => const LoadingState(),
      CatalogFailed(:final failure) => ErrorState(
        message: failure.message,
        onRetry: catalog.load,
      ),
      CatalogLoaded(:final items) => _loaded([
        for (final item in items)
          if (item.services.isNotEmpty) item,
      ]),
    };
  }

  Widget _loaded(List<Item> items) => items.isEmpty
      ? const EmptyState(
          icon: AppAssets.shirt,
          title: OfflineOrderStrings.noServicesTitle,
          message: OfflineOrderStrings.noServicesMessage,
        )
      : OfflineOrderForm(items: items);
}
