import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/catalog/presentation/catalog_strings.dart';
import 'package:first_clean/features/catalog/presentation/widgets/promo_code.dart';
import 'package:flutter/widgets.dart';

class PromoContent extends StatelessWidget {
  const PromoContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          CatalogStrings.promoTitle,
          style: AppTextStyles.h3.copyWith(color: AppColors.surface),
        ),
        const SizedBox(height: AppDimens.s2),
        Text(
          CatalogStrings.promoMessage,
          style: AppTextStyles.bodyMeta.copyWith(
            color: AppColors.primaryOnDarkMuted,
          ),
        ),
        const SizedBox(height: AppDimens.s10),
        const PromoCode(),
      ],
    );
  }
}
