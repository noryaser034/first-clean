import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/radio_mark.dart';
import 'package:first_clean/core/widgets/title_subtitle.dart';
import 'package:flutter/material.dart';

class RadioCard extends StatelessWidget {
  const RadioCard({
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
    this.titleStyle,
    this.trailingText,
    super.key,
  });

  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback? onTap;
  final TextStyle? titleStyle;
  final String? trailingText;

  @override
  Widget build(BuildContext context) {
    final trailing = trailingText;
    return AppCard(
      isSelected: isSelected,
      onTap: onTap,
      padding: EdgeInsetsDirectional.fromSTEB(
        AppDimens.radioCardStart,
        AppDimens.s10,
        trailing == null ? AppDimens.s14 : AppDimens.s20,
        AppDimens.s10,
      ),
      child: Row(
        children: [
          RadioMark(isSelected: isSelected),
          const SizedBox(width: AppDimens.radioCardGap),
          Expanded(
            child: TitleSubtitle(
              title: title,
              subtitle: subtitle,
              titleStyle: titleStyle ?? AppTextStyles.title,
            ),
          ),
          if (trailing != null)
            ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppDimens.radioTrailingMaxWidth,
              ),
              child: Text(trailing, style: _trailingStyle),
            ),
        ],
      ),
    );
  }

  TextStyle get _trailingStyle => AppTextStyles.price.copyWith(
    color: isSelected ? AppColors.primary : AppColors.text,
  );
}
