import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_dimens.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/admin_items/presentation/item_modals.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:flutter/material.dart';

class AddServiceButton extends StatelessWidget {
  const AddServiceButton({required this.item, super.key});

  final Item item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppDimens.cardPadding,
        AdminItemDimens.addTop,
        AppDimens.cardPadding,
        AdminItemDimens.addBottom,
      ),
      child: Material(
        color: AppColors.primaryLight,
        clipBehavior: Clip.antiAlias,
        borderRadius: AppRadius.iconTileSmall,
        child: InkWell(
          onTap: () => ItemModals.newService(context, item),
          child: Container(
            constraints: const BoxConstraints(
              minHeight: AdminItemDimens.addHeight,
            ),
            alignment: Alignment.center,
            child: Text(
              AdminItemStrings.addService,
              style: AppTextStyles.labelStrong.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
