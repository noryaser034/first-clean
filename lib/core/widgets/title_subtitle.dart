import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:flutter/widgets.dart';

class TitleSubtitle extends StatelessWidget {
  const TitleSubtitle({
    required this.title,
    required this.subtitle,
    required this.titleStyle,
    this.subtitleStyle,
    this.spacing = AppDimens.s4,
    super.key,
  });

  final String title;
  final String subtitle;
  final TextStyle titleStyle;
  final TextStyle? subtitleStyle;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      spacing: spacing,
      children: [
        Text(title, style: titleStyle),
        Text(subtitle, style: subtitleStyle ?? AppTextStyles.caption),
      ],
    );
  }
}
