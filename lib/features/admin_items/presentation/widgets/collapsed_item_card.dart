import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/core/widgets/title_subtitle.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_dimens.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/admin_items_cubit.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/item_tile.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CollapsedItemCard extends StatelessWidget {
  const CollapsedItemCard({required this.item, super.key});

  final Item item;

  @override
  Widget build(BuildContext context) {
    final minPrice = item.minPrice;
    return AppCard(
      onTap: () => context.read<AdminItemsCubit>().toggle(item.itemID),
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.s12),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AdminItemDimens.rowHeight),
        child: Row(
          children: [
            ItemTile(itemName: item.itemName, size: AdminItemDimens.tile),
            const SizedBox(width: AppDimens.s12),
            Expanded(
              child: TitleSubtitle(
                title: item.itemName,
                subtitle: AdminItemStrings.summary(
                  item.services.length,
                  minPrice == null ? null : MoneyFormatter.format(minPrice),
                ),
                titleStyle: AppTextStyles.bodyStrong,
                spacing: AppDimens.s2,
              ),
            ),
            const SvgIcon(AppAssets.chevronDown, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }
}
