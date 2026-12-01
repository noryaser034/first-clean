import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:flutter/material.dart';

class AppBackButton extends StatelessWidget {
  const AppBackButton({this.onBack, super.key});

  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: AppDimens.s12),
      child: IconButton(
        onPressed: onBack ?? () => Navigator.of(context).maybePop(),
        padding: EdgeInsets.zero,
        tooltip: AppStrings.back,
        color: AppColors.text,
        icon: const SvgIcon(AppAssets.back),
      ),
    );
  }
}
