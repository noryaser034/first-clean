import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:flutter/material.dart';

class IconTile extends StatelessWidget {
  const IconTile({
    required this.child,
    this.size = AppDimens.iconTile,
    this.borderRadius = AppRadius.iconTile,
    super.key,
  });

  IconTile.small({required IconData icon, super.key})
    : child = Icon(icon),
      size = AppDimens.iconTileSmall,
      borderRadius = AppRadius.iconTileSmall;

  final Widget child;
  final double size;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: borderRadius,
      ),
      child: IconTheme.merge(
        data: const IconThemeData(
          color: AppColors.primary,
          size: AppDimens.icon,
        ),
        child: child,
      ),
    );
  }
}
