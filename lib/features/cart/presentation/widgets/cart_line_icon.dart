import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/widgets/garment_icon.dart';
import 'package:first_clean/core/widgets/icon_tile.dart';
import 'package:first_clean/features/cart/presentation/cart_dimens.dart';
import 'package:flutter/widgets.dart';

class CartLineIcon extends StatelessWidget {
  const CartLineIcon({required this.itemName, super.key});

  final String itemName;

  @override
  Widget build(BuildContext context) {
    return IconTile(
      size: CartDimens.lineTile,
      borderRadius: AppRadius.iconTileSmall,
      child: GarmentIcon(itemName: itemName, size: CartDimens.lineTile),
    );
  }
}
