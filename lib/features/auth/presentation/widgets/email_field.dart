import 'package:first_clean/core/utils/validators.dart';
import 'package:first_clean/core/widgets/app_text_field.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:flutter/material.dart';

class EmailField extends StatelessWidget {
  const EmailField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: AuthStrings.email,
      controller: controller,
      isLatin: true,
      trailingIcon: Icons.mail_outline_rounded,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      validator: Validators.email,
    );
  }
}
