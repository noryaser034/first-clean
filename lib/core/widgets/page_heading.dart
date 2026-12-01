import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/title_subtitle.dart';
import 'package:flutter/widgets.dart';

class PageHeading extends StatelessWidget {
  const PageHeading({
    required this.title,
    required this.subtitle,
    this.isLarge = false,
    super.key,
  });

  final String title;
  final String subtitle;
  final bool isLarge;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: isLarge ? AppDimens.headingTopLarge : AppDimens.headingTop,
        bottom: AppDimens.headingBottom,
      ),
      child: TitleSubtitle(
        title: title,
        subtitle: subtitle,
        titleStyle: isLarge ? AppTextStyles.h1 : AppTextStyles.h2,
        subtitleStyle: AppTextStyles.bodyMeta.copyWith(
          color: AppColors.textMuted,
        ),
        spacing: 0,
      ),
    );
  }
}
