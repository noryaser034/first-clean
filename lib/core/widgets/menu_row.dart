import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/icon_tile.dart';
import 'package:first_clean/core/widgets/menu_row_trailing.dart';
import 'package:flutter/material.dart';

class MenuRow extends StatelessWidget {
  const MenuRow({
    required this.icon,
    required this.title,
    this.value,
    this.trailing,
    this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final String? value;
  final Widget? trailing;
  final VoidCallback? onTap;

  bool get _isDisabled => onTap == null && trailing == null;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: AppDimens.menuRowHeight,
        padding: EdgeInsetsDirectional.only(
          start: AppDimens.s18,
          end: trailing == null ? AppDimens.s10 : AppDimens.cardPadding,
        ),
        child: Row(
          children: [
            IconTile.small(icon: icon),
            const SizedBox(width: AppDimens.s12),
            Expanded(child: Text(title, style: _titleStyle)),
            trailing ?? MenuRowTrailing(value: value),
          ],
        ),
      ),
    );
  }

  TextStyle get _titleStyle => _isDisabled
      ? AppTextStyles.rowTitle.copyWith(color: AppColors.textMuted)
      : AppTextStyles.rowTitle;
}
