import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/widgets/circle_shape.dart';
import 'package:first_clean/features/catalog/presentation/catalog_dimens.dart';
import 'package:flutter/widgets.dart';

class PromoCircles extends StatelessWidget {
  const PromoCircles({super.key});

  @override
  Widget build(BuildContext context) {
    return const Stack(
      children: [
        Positioned(
          left: CatalogDimens.bannerLargeCircleLeft,
          top: CatalogDimens.bannerLargeCircleTop,
          child: CircleShape(
            diameter: CatalogDimens.bannerLargeCircle,
            color: AppColors.primaryDark,
          ),
        ),
        Positioned(
          left: CatalogDimens.bannerSmallCircleLeft,
          top: CatalogDimens.bannerSmallCircleTop,
          child: CircleShape(
            diameter: CatalogDimens.bannerSmallCircle,
            color: AppColors.primaryAccent,
          ),
        ),
      ],
    );
  }
}
