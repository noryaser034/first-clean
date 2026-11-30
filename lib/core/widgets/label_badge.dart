import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/label_style.dart';
import 'package:first_clean/core/widgets/pill.dart';
import 'package:flutter/material.dart';

class LabelBadge extends StatelessWidget {
  const LabelBadge({
    required this.style,
    this.horizontalPadding = AppDimens.s12,
    super.key,
  });

  final LabelStyle style;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    return Pill(
      label: style.label,
      textStyle: AppTextStyles.captionStrong.copyWith(color: style.foreground),
      background: style.background,
      height: AppDimens.badgeHeight,
      horizontalPadding: horizontalPadding,
      borderRadius: AppRadius.badge,
    );
  }
}
