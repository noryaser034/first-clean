import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/features/catalog/presentation/catalog_dimens.dart';
import 'package:first_clean/features/catalog/presentation/widgets/promo_circles.dart';
import 'package:first_clean/features/catalog/presentation/widgets/promo_content.dart';
import 'package:flutter/widgets.dart';

class PromoBanner extends StatelessWidget {
  const PromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: AppRadius.banner,
      child: ColoredBox(
        color: AppColors.primary,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: double.infinity,
            minHeight: CatalogDimens.bannerHeight,
          ),
          child: const Stack(
            children: [
              Positioned.fill(child: PromoCircles()),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppDimens.s20,
                  AppDimens.s16,
                  AppDimens.s20,
                  AppDimens.s10,
                ),
                child: PromoContent(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
