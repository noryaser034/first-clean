import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/validators.dart';
import 'package:first_clean/core/widgets/field_label.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:first_clean/features/auth/presentation/login_controllers.dart';
import 'package:first_clean/features/auth/presentation/login_mode.dart';
import 'package:first_clean/features/auth/presentation/widgets/email_icon.dart';
import 'package:first_clean/features/auth/presentation/widgets/phone_prefix.dart';
import 'package:flutter/material.dart';

class LoginField extends StatelessWidget {
  const LoginField({required this.controllers, super.key});

  final LoginControllers controllers;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: controllers.mode,
      builder: (_, mode, _) => _field(isEmail: mode == LoginMode.email),
    );
  }

  Widget _field({required bool isEmail}) => FieldLabel(
    label: isEmail ? AuthStrings.email : AuthStrings.phone,
    child: TextFormField(
      key: controllers.loginKey,
      controller: controllers.login,
      focusNode: controllers.loginFocus,
      keyboardType: isEmail ? TextInputType.emailAddress : TextInputType.phone,
      textInputAction: TextInputAction.next,
      autocorrect: false,
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.right,
      validator: isEmail ? Validators.email : Validators.phone,
      style: AppTextStyles.bodyStrong,
      decoration: InputDecoration(
        suffixIcon: isEmail ? const EmailIcon() : const PhonePrefix(),
      ),
    ),
  );
}
