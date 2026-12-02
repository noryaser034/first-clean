import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_dimens.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:flutter/widgets.dart';

class ItemExistsBadge extends StatelessWidget {
  const ItemExistsBadge({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(
      horizontal: AppDimens.s8,
      vertical: AppDimens.s2,
    ),
    decoration: const BoxDecoration(
      color: AppColors.greyLight,
      borderRadius: AppRadius.badge,
    ),
    child: Text(
      AdminItemStrings.exists,
      style: AppTextStyles.tinyStrong.copyWith(
        color: AppColors.textMuted,
        height: AdminItemDimens.pickerLineHeight,
      ),
    ),
  );
}
