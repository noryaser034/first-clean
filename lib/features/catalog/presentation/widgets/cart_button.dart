import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/catalog/presentation/catalog_dimens.dart';
import 'package:first_clean/features/catalog/presentation/widgets/cart_count_badge.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CartButton extends StatelessWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: AppStrings.cart,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Material(
            color: AppColors.surface,
            clipBehavior: Clip.antiAlias,
            shape: const RoundedRectangleBorder(
              borderRadius: AppRadius.iconTile,
              side: BorderSide(color: AppColors.border),
            ),
            child: InkWell(
              onTap: () => context.go(Routes.cart),
              child: const SizedBox.square(
                dimension: CatalogDimens.cartButton,
                child: Center(child: SvgIcon(AppAssets.cart)),
              ),
            ),
          ),
          const Positioned(
            top: CatalogDimens.badgeTop,
            left: CatalogDimens.badgeLeft,
            child: CartCountBadge(),
          ),
        ],
      ),
    );
  }
}
