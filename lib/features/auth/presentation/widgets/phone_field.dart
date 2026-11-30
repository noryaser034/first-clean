import 'package:first_clean/core/utils/validators.dart';
import 'package:first_clean/core/widgets/app_text_field.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:flutter/material.dart';

class PhoneField extends StatelessWidget {
  const PhoneField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: AuthStrings.phone,
      controller: controller,
      isLatin: true,
      trailingIcon: Icons.phone_iphone_rounded,
      keyboardType: TextInputType.phone,
      textInputAction: TextInputAction.next,
      validator: Validators.phone,
    );
  }
}
