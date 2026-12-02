import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:flutter/widgets.dart';

class ItemPickerCheck extends StatelessWidget {
  const ItemPickerCheck({super.key});

  @override
  Widget build(BuildContext context) => Container(
    width: AppDimens.checkbox,
    height: AppDimens.checkbox,
    alignment: Alignment.center,
    decoration: const BoxDecoration(
      color: AppColors.primary,
      shape: BoxShape.circle,
    ),
    child: const SvgIcon(
      AppAssets.check,
      size: AppDimens.s12,
      color: AppColors.surface,
    ),
  );
}
