import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/catalog/presentation/catalog_strings.dart';
import 'package:flutter/widgets.dart';

class ServicesHeading extends StatelessWidget {
  const ServicesHeading({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(CatalogStrings.serviceQuestion, style: AppTextStyles.h3),
        const SizedBox(height: AppDimens.s2),
        Text(
          CatalogStrings.serviceHint,
          style: AppTextStyles.bodyMeta.copyWith(color: AppColors.textMuted),
        ),
      ],
    );
  }
}
