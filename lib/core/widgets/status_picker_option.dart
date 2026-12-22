import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/status_mapper.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/dot.dart';
import 'package:first_clean/core/widgets/status_option.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:flutter/material.dart';

class StatusPickerOption extends StatelessWidget {
  const StatusPickerOption({
    required this.option,
    required this.isCurrent,
    required this.onTap,
    super.key,
  });

  final StatusOption option;
  final bool isCurrent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final style = StatusMapper.style(option.name);
    return AppCard(
      isSelected: isCurrent,
      onTap: onTap,
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.cardPadding,
        vertical: AppDimens.s14,
      ),
      child: Row(
        children: [
          Dot(size: AppDimens.statusDot, color: style.foreground),
          const SizedBox(width: AppDimens.s12),
          Expanded(child: Text(style.label, style: AppTextStyles.title)),
          if (isCurrent)
            const SvgIcon(AppAssets.check, color: AppColors.primary),
        ],
      ),
    );
  }
}
