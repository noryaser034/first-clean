import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:flutter/material.dart';

class EmailIcon extends StatelessWidget {
  const EmailIcon({super.key});

  @override
  Widget build(BuildContext context) =>
      const Icon(Icons.mail_outline_rounded, size: AppDimens.icon);
}
