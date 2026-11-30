import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class TitleSubtitle extends StatelessWidget {
  const TitleSubtitle({
    required this.title,
    required this.subtitle,
    required this.titleStyle,
    super.key,
  });

  final String title;
  final String subtitle;
  final TextStyle titleStyle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      spacing: AppDimens.s4,
      children: [
        Text(title, style: titleStyle),
        Text(subtitle, style: AppTextStyles.caption),
      ],
    );
  }
}
