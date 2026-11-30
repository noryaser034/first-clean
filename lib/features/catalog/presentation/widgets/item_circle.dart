import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/widgets/garment_icon.dart';
import 'package:first_clean/features/catalog/presentation/catalog_dimens.dart';
import 'package:flutter/widgets.dart';

class ItemCircle extends StatelessWidget {
  const ItemCircle({
    required this.itemName,
    this.diameter = CatalogDimens.itemCircle,
    this.iconSize = CatalogDimens.itemIcon,
    this.color = AppColors.primaryLight,
    super.key,
  });

  final String itemName;
  final double diameter;
  final double iconSize;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: GarmentIcon(itemName: itemName, size: iconSize),
    );
  }
}
