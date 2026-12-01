import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/icon_tile.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:flutter/material.dart';

class MessageState extends StatelessWidget {
  const MessageState({
    required this.icon,
    required this.title,
    required this.message,
    this.action,
    super.key,
  });

  final String icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final action = this.action;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimens.s24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconTile(
              size: AppDimens.iconTileLarge,
              borderRadius: AppRadius.iconTile,
              child: SvgIcon(
                icon,
                size: AppDimens.iconLarge,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: AppDimens.s16),
            Text(title, textAlign: TextAlign.center, style: AppTextStyles.h3),
            const SizedBox(height: AppDimens.s4),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textMuted,
              ),
            ),
            if (action != null) ...[
              const SizedBox(height: AppDimens.s20),
              action,
            ],
          ],
        ),
      ),
    );
  }
}
