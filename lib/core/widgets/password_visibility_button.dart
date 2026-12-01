import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PasswordVisibilityButton extends StatelessWidget {
  const PasswordVisibilityButton({
    required this.isObscured,
    required this.onPressed,
    super.key,
  });

  final bool isObscured;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ExcludeFocus(
      child: IconButton(
        onPressed: onPressed,
        padding: EdgeInsets.zero,
        iconSize: AppDimens.icon,
        tooltip: isObscured ? AppStrings.showPassword : AppStrings.hidePassword,
        icon: SvgPicture.asset(
          isObscured ? AppAssets.eye : AppAssets.eyeOff,
          width: AppDimens.icon,
          height: AppDimens.icon,
        ),
      ),
    );
  }
}
