import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/validators.dart';
import 'package:first_clean/core/widgets/field_label.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:first_clean/features/auth/presentation/widgets/phone_prefix.dart';
import 'package:flutter/material.dart';

class PhoneField extends StatelessWidget {
  const PhoneField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return FieldLabel(
      label: AuthStrings.phone,
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.phone,
        textInputAction: TextInputAction.next,
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.right,
        validator: Validators.phone,
        style: AppTextStyles.bodyStrong,
        decoration: const InputDecoration(suffixIcon: PhonePrefix()),
      ),
    );
  }
}
