import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/presentation/widgets/item_card_content.dart';
import 'package:flutter/material.dart';

class ItemCard extends StatelessWidget {
  const ItemCard({
    required this.item,
    required this.isHighlighted,
    required this.onTap,
    super.key,
  });

  final Item item;
  final bool isHighlighted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.card,
        side: isHighlighted
            ? const BorderSide(
                color: AppColors.primary,
                width: AppDimens.highlightBorderWidth,
              )
            : const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onTap,
        child: ItemCardContent(item: item),
      ),
    );
  }
}
