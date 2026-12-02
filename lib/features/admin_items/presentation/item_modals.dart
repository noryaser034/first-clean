import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/admin_items_cubit.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/admin_items_state.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/item_action_cubit.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/delete_item_dialog.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/item_action_scope.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/item_picker_sheet.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/service_sheet.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/domain/entities/item_service.dart';
import 'package:first_clean/features/catalog/presentation/cubits/catalog_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract final class ItemModals {
  static Future<void> newItem(BuildContext context) async {
    final items = context.read<AdminItemsCubit>();
    final catalog = context.read<CatalogCubit>();
    final created = await showModalBottomSheet<String>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheet),
      builder: (_) => BlocProvider(
        create: (_) => getIt<ItemActionCubit>(),
        child: ItemPickerSheet(existing: _existingNames(items.state)),
      ),
    );
    if (created == null || !context.mounted) return;
    await Future.wait([items.load(), catalog.load()]);
    if (!context.mounted) return;
    final item = _byName(items.state, created);
    if (item != null) await newService(context, item);
  }

  static Set<String> _existingNames(AdminItemsState state) => switch (state) {
    AdminItemsLoaded(:final items) =>
      items.map((item) => item.itemName).toSet(),
    _ => const {},
  };

  static Item? _byName(AdminItemsState state, String name) => switch (state) {
    AdminItemsLoaded(:final items) =>
      items.where((item) => item.itemName == name).firstOrNull,
    _ => null,
  };

  static Future<void> newService(BuildContext context, Item item) =>
      _sheet(context, ServiceSheet(item: item));

  static Future<void> editService(
    BuildContext context,
    Item item,
    ItemService service,
  ) => _sheet(context, ServiceSheet(item: item, service: service));

  static Future<void> deleteItem(BuildContext context, Item item) =>
      _refreshAfter(
        context,
        showDialog<bool>(
          context: context,
          builder: (_) => ItemActionScope(child: DeleteItemDialog(item: item)),
        ),
      );

  static Future<void> _sheet(BuildContext context, Widget sheet) =>
      _refreshAfter(
        context,
        showModalBottomSheet<bool>(
          context: context,
          useRootNavigator: true,
          isScrollControlled: true,
          useSafeArea: true,
          backgroundColor: AppColors.background,
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheet),
          builder: (_) => ItemActionScope(child: sheet),
        ),
      );

  static Future<void> _refreshAfter(
    BuildContext context,
    Future<bool?> modal,
  ) async {
    final items = context.read<AdminItemsCubit>();
    final catalog = context.read<CatalogCubit>();
    if (await modal ?? false) {
      await Future.wait([items.load(), catalog.load()]);
    }
  }
}
