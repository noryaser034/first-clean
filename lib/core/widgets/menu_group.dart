import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:flutter/material.dart';

class MenuGroup extends StatelessWidget {
  const MenuGroup({required this.title, required this.rows, super.key});

  final String title;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: AppTextStyles.bodySmallStrong.copyWith(
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: AppDimens.s4),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (final (index, row) in rows.indexed) ...[
                if (index > 0)
                  const Divider(
                    height: 0,
                    indent: AppDimens.cardPadding,
                    endIndent: AppDimens.cardPadding,
                  ),
                row,
              ],
            ],
          ),
        ),
      ],
    );
  }
}
