import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    required this.title,
    this.actionLabel,
    this.onAction,
    this.isLarge = false,
    super.key,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool isLarge;

  @override
  Widget build(BuildContext context) {
    final action = actionLabel;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Expanded(
          child: Text(
            title,
            style: isLarge ? AppTextStyles.h3 : AppTextStyles.title,
          ),
        ),
        if (action != null)
          InkWell(
            onTap: onAction,
            child: Text(
              action,
              style: AppTextStyles.labelStrong.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
      ],
    );
  }
}
