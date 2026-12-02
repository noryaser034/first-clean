import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/garment_icon.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_dimens.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/item_exists_badge.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/item_picker_check.dart';
import 'package:flutter/material.dart';

class ItemPickerTile extends StatelessWidget {
  const ItemPickerTile({
    required this.name,
    required this.exists,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final String name;
  final bool exists;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: exists ? AdminItemDimens.disabledOpacity : 1,
      child: AppCard(
        isSelected: isSelected,
        onTap: exists ? null : onTap,
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimens.s8,
          vertical: AppDimens.s4,
        ),
        child: Stack(
          children: [
            LayoutBuilder(
              builder: (_, constraints) => Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: SizedBox(width: constraints.maxWidth, child: _content),
                ),
              ),
            ),
            if (isSelected)
              const PositionedDirectional(
                top: 0,
                start: 0,
                child: ItemPickerCheck(),
              ),
          ],
        ),
      ),
    );
  }

  Widget get _content => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: AdminItemDimens.pickerIconBox,
        height: AdminItemDimens.pickerIconBox,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.surface : AppColors.primaryLight,
          borderRadius: AppRadius.iconTile,
        ),
        child: GarmentIcon(itemName: name, size: AdminItemDimens.pickerIcon),
      ),
      const SizedBox(height: AppDimens.s6),
      Text(
        name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.bodySmallStrong.copyWith(
          height: AdminItemDimens.pickerLineHeight,
        ),
      ),
      if (exists) ...[
        const SizedBox(height: AppDimens.s2),
        const ItemExistsBadge(),
      ],
    ],
  );
}
