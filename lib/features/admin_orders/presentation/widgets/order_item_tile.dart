import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/garment_icon.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:flutter/material.dart';

class OrderItemTile extends StatelessWidget {
  const OrderItemTile({
    required this.name,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final String name;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      isSelected: isSelected,
      onTap: onTap,
      padding: const EdgeInsets.all(AppDimens.s8),
      child: LayoutBuilder(
        builder: (_, constraints) => Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SizedBox(width: constraints.maxWidth, child: _content),
          ),
        ),
      ),
    );
  }

  Widget get _content => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: AdminOrderDimens.sheetIconBox,
        height: AdminOrderDimens.sheetIconBox,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.surface : AppColors.primaryLight,
          borderRadius: AppRadius.iconTile,
        ),
        child: GarmentIcon(itemName: name, size: AdminOrderDimens.sheetIcon),
      ),
      const SizedBox(height: AppDimens.s6),
      Text(
        name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.bodySmallStrong,
      ),
    ],
  );
}
