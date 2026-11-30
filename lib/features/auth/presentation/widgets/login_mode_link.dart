import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_text_link.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:first_clean/features/auth/presentation/login_controllers.dart';
import 'package:first_clean/features/auth/presentation/login_mode.dart';
import 'package:flutter/widgets.dart';

class LoginModeLink extends StatelessWidget {
  const LoginModeLink({required this.controllers, super.key});

  final LoginControllers controllers;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: controllers.mode,
      builder: (_, mode, _) => AppTextLink(
        label: switch (mode) {
          LoginMode.phone => AuthStrings.useEmail,
          LoginMode.email => AuthStrings.usePhone,
        },
        style: AppTextStyles.labelStrong,
        onPressed: controllers.toggleMode,
      ),
    );
  }
}
