import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/sheet_handle.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/order_item_grid.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:flutter/material.dart';

class OrderItemSheet extends StatelessWidget {
  const OrderItemSheet({
    required this.items,
    required this.selectedId,
    super.key,
  });

  final List<Item> items;
  final int selectedId;

  static Future<Item?> show(
    BuildContext context, {
    required List<Item> items,
    required int selectedId,
  }) => showModalBottomSheet<Item>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheet),
    builder: (_) => OrderItemSheet(items: items, selectedId: selectedId),
  );

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      heightFactor: AdminOrderDimens.sheetHeightFactor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SheetHandle(),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppDimens.screenPadding,
              AppDimens.s20,
              AppDimens.screenPadding,
              AppDimens.s12,
            ),
            child: Text(
              OfflineOrderStrings.chooseItem,
              style: AppTextStyles.h3,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimens.screenPadding,
              ),
              child: OrderItemGrid(
                items: items,
                selectedId: selectedId,
                onSelect: (item) => Navigator.of(context).pop(item),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
