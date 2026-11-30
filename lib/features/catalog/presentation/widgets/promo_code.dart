import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/catalog/presentation/catalog_dimens.dart';
import 'package:first_clean/features/catalog/presentation/catalog_strings.dart';
import 'package:flutter/widgets.dart';

class PromoCode extends StatelessWidget {
  const PromoCode({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: CatalogDimens.bannerCodeWidth,
      height: CatalogDimens.bannerCodeHeight,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.promoCode,
      ),
      child: Text(
        CatalogStrings.promoCode,
        maxLines: 1,
        style: AppTextStyles.labelStrong.copyWith(color: AppColors.primary),
      ),
    );
  }
}
