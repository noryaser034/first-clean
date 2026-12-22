import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/pill.dart';
import 'package:flutter/widgets.dart';

class ItemTagBadge extends StatelessWidget {
  const ItemTagBadge({required this.tagCode, super.key});

  final String tagCode;

  @override
  Widget build(BuildContext context) {
    return Pill(
      label: tagCode,
      textStyle: AppTextStyles.tinyStrong.copyWith(color: AppColors.primary),
      background: AppColors.primaryLight,
      height: AppDimens.tagHeight,
      horizontalPadding: AppDimens.s12,
      borderRadius: AppRadius.tag,
    );
  }
}
