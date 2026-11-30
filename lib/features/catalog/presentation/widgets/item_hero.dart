import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/features/catalog/presentation/catalog_dimens.dart';
import 'package:first_clean/features/catalog/presentation/widgets/item_circle.dart';
import 'package:flutter/widgets.dart';

class ItemHero extends StatelessWidget {
  const ItemHero({required this.itemName, super.key});

  final String itemName;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: CatalogDimens.heroHeight,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: AppRadius.hero,
      ),
      child: ItemCircle(
        itemName: itemName,
        diameter: CatalogDimens.heroCircle,
        iconSize: CatalogDimens.heroIcon,
        color: AppColors.surface,
      ),
    );
  }
}
