import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/field_hint.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:flutter/material.dart';

class AppSearchField extends StatelessWidget {
  const AppSearchField({
    required this.hint,
    required this.onChanged,
    this.fillColor,
    super.key,
  });

  final String hint;
  final ValueChanged<String> onChanged;
  final Color? fillColor;

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      style: AppTextStyles.body,
      decoration: InputDecoration(
        hint: FieldHint(text: hint),
        fillColor: fillColor,
        prefixIcon: const SvgIcon(AppAssets.search),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppDimens.fieldHorizontalPadding,
          vertical: AppDimens.searchVerticalPadding,
        ),
        enabledBorder: _border(AppColors.border, AppDimens.borderWidth),
        focusedBorder: _border(AppColors.primary, AppDimens.focusedBorderWidth),
      ),
    );
  }

  OutlineInputBorder _border(Color color, double width) => OutlineInputBorder(
    gapPadding: 0,
    borderRadius: AppRadius.searchField,
    borderSide: BorderSide(color: color, width: width),
  );
}
