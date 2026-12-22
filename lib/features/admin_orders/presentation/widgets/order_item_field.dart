import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/widgets/garment_icon.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/order_item_sheet.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:flutter/material.dart';

class OrderItemField extends StatelessWidget {
  const OrderItemField({
    required this.items,
    required this.item,
    required this.onSelected,
    super.key,
  });

  final List<Item> items;
  final Item item;
  final ValueChanged<Item> onSelected;

  Future<void> _open(BuildContext context) async {
    final picked = await OrderItemSheet.show(
      context,
      items: items,
      selectedId: item.itemID,
    );
    if (picked != null) onSelected(picked);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.background,
      shape: const RoundedRectangleBorder(
        borderRadius: AppRadius.iconTileSmall,
        side: BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        borderRadius: AppRadius.iconTileSmall,
        onTap: () => _open(context),
        child: Container(
          height: AppDimens.statusSelectHeight,
          padding: const EdgeInsetsDirectional.only(
            start: AppDimens.s8,
            end: AppDimens.s6,
          ),
          child: Row(
            children: [
              GarmentIcon(
                itemName: item.itemName,
                size: AdminOrderDimens.fieldIcon,
              ),
              const SizedBox(width: AppDimens.s8),
              Expanded(
                child: Text(
                  item.itemName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.rowTitle,
                ),
              ),
              const SvgIcon(AppAssets.chevronDown, color: AppColors.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}
