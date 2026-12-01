import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:flutter/material.dart';

class AppSelectBox extends StatelessWidget {
  const AppSelectBox({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppDimens.statusSelectHeight,
      padding: const EdgeInsetsDirectional.only(
        start: AppDimens.s14,
        end: AppDimens.s6,
      ),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: AppRadius.iconTileSmall,
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.rowTitle,
            ),
          ),
          const SvgIcon(AppAssets.chevronDown, color: AppColors.textMuted),
        ],
      ),
    );
  }
}
