import 'package:first_clean/core/utils/validators.dart';
import 'package:first_clean/core/widgets/password_field.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:flutter/material.dart';

class LoginPasswordField extends StatelessWidget {
  const LoginPasswordField({
    required this.controller,
    required this.onSubmitted,
    super.key,
  });

  final TextEditingController controller;
  final VoidCallback onSubmitted;

  @override
  Widget build(BuildContext context) {
    return PasswordField(
      label: AuthStrings.password,
      hint: AuthStrings.passwordHint,
      controller: controller,
      textInputAction: TextInputAction.done,
      onSubmitted: onSubmitted,
      validator: Validators.password,
    );
  }
}
