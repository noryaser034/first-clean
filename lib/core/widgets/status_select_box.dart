import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/label_style.dart';
import 'package:first_clean/core/widgets/dot.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:flutter/material.dart';

class StatusSelectBox extends StatelessWidget {
  const StatusSelectBox({
    required this.style,
    required this.isLarge,
    super.key,
  });

  final LabelStyle style;
  final bool isLarge;

  TextStyle get _textStyle =>
      (isLarge ? AppTextStyles.title : AppTextStyles.bodySmallStrong).copyWith(
        color: style.foreground,
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      height: isLarge
          ? AppDimens.statusSelectHeightLarge
          : AppDimens.statusSelectHeight,
      padding: const EdgeInsetsDirectional.only(
        start: AppDimens.s14,
        end: AppDimens.s8,
      ),
      decoration: BoxDecoration(
        color: style.background,
        borderRadius: AppRadius.field,
        border: Border.all(
          color: style.foreground,
          width: AppDimens.fieldBorderWidth,
        ),
      ),
      child: Row(
        children: [
          Dot(size: AppDimens.statusDot, color: style.foreground),
          const SizedBox(width: AppDimens.s8),
          Expanded(child: Text(style.label, style: _textStyle)),
          SvgIcon(AppAssets.chevronDown, color: style.foreground),
        ],
      ),
    );
  }
}
