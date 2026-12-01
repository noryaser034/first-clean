import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/bottom_nav_entry.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:flutter/material.dart';

enum BottomNavLabelSize { regular, small }

class BottomNavItem extends StatelessWidget {
  const BottomNavItem({
    required this.entry,
    required this.isSelected,
    required this.labelSize,
    required this.onTap,
    super.key,
  });

  final BottomNavEntry entry;
  final bool isSelected;
  final BottomNavLabelSize labelSize;
  final VoidCallback onTap;

  Color get _color => isSelected ? AppColors.primary : AppColors.textMuted;

  TextStyle get _labelStyle => switch ((labelSize, isSelected)) {
    (BottomNavLabelSize.regular, true) => AppTextStyles.captionStrong,
    (BottomNavLabelSize.regular, false) => AppTextStyles.caption,
    (BottomNavLabelSize.small, true) => AppTextStyles.tinyStrong,
    (BottomNavLabelSize.small, false) => AppTextStyles.tiny,
  }.copyWith(color: _color);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: isSelected,
      button: true,
      child: InkResponse(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.only(top: AppDimens.s12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgIcon(entry.icon, color: _color),
              const SizedBox(height: AppDimens.s4),
              Text(entry.label, maxLines: 1, style: _labelStyle),
            ],
          ),
        ),
      ),
    );
  }
}
