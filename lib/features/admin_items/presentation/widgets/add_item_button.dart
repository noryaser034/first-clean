import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_dimens.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/admin_items/presentation/item_modals.dart';
import 'package:flutter/material.dart';

class AddItemButton extends StatelessWidget {
  const AddItemButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: AdminItemStrings.newItem,
      child: Material(
        color: AppColors.primary,
        clipBehavior: Clip.antiAlias,
        borderRadius: AppRadius.iconTile,
        child: InkWell(
          onTap: () => ItemModals.newItem(context),
          child: const SizedBox.square(
            dimension: AdminItemDimens.addButton,
            child: Icon(Icons.add_rounded, color: AppColors.surface),
          ),
        ),
      ),
    );
  }
}
