import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class Segment extends StatelessWidget {
  const Segment({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.isDense = false,
    super.key,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDense;

  BorderRadius get _radius =>
      isDense ? AppRadius.segmentThumbDense : AppRadius.segmentThumb;

  TextStyle get _textStyle => switch ((isDense, isSelected)) {
    (false, true) => AppTextStyles.bodySmallStrong,
    (false, false) => AppTextStyles.bodySmall.copyWith(
      color: AppColors.textMuted,
    ),
    (true, true) => AppTextStyles.labelStrong,
    (true, false) => AppTextStyles.bodyMeta.copyWith(
      color: AppColors.textMuted,
    ),
  };

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.surface : AppColors.transparent,
      borderRadius: _radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: _radius,
        child: Center(child: Text(label, maxLines: 1, style: _textStyle)),
      ),
    );
  }
}
