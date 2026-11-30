import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class Segment extends StatelessWidget {
  const Segment({
    required this.label,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  TextStyle get _textStyle => isSelected
      ? AppTextStyles.bodySmallStrong
      : AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.surface : AppColors.transparent,
      borderRadius: AppRadius.segmentThumb,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.segmentThumb,
        child: Center(child: Text(label, style: _textStyle)),
      ),
    );
  }
}
