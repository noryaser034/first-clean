import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:flutter/material.dart';

class PasswordLockIcon extends StatelessWidget {
  const PasswordLockIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsetsDirectional.only(start: AppDimens.s14),
      child: Icon(Icons.lock_outline_rounded, size: AppDimens.icon),
    );
  }
}
