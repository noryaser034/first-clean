import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/core/widgets/title_subtitle.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_dimens.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/admin_items_cubit.dart';
import 'package:first_clean/features/admin_items/presentation/item_modals.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/item_icon_button.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/item_tile.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExpandedItemHead extends StatelessWidget {
  const ExpandedItemHead({required this.item, super.key});

  final Item item;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.read<AdminItemsCubit>().toggle(item.itemID),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppDimens.s12,
          AdminItemDimens.headTop,
          AppDimens.s4,
          AdminItemDimens.headBottom,
        ),
        child: Row(
          children: [
            ItemTile(
              itemName: item.itemName,
              size: AdminItemDimens.tileExpanded,
            ),
            const SizedBox(width: AppDimens.s12),
            Expanded(
              child: TitleSubtitle(
                title: item.itemName,
                subtitle: AdminItemStrings.services(item.services.length),
                titleStyle: AppTextStyles.price,
                spacing: AppDimens.s2,
              ),
            ),
            ItemIconButton(
              tooltip: AdminItemStrings.deleteItem,
              icon: const SvgIcon(AppAssets.delete),
              onTap: () => ItemModals.deleteItem(context, item),
            ),
          ],
        ),
      ),
    );
  }
}
