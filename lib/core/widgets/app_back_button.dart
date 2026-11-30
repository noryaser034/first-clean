import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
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
        icon: const Icon(
          Icons.arrow_back_ios_new_rounded,
          size: AppDimens.iconSmall,
        ),
      ),
    );
  }
}
