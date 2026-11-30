import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/login_id.dart';
import 'package:first_clean/core/utils/validators.dart';
import 'package:first_clean/core/widgets/field_label.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:first_clean/features/auth/presentation/widgets/email_icon.dart';
import 'package:first_clean/features/auth/presentation/widgets/phone_prefix.dart';
import 'package:flutter/material.dart';

class LoginField extends StatelessWidget {
  const LoginField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (_, value, _) => _field(isEmail: LoginId.isEmail(value.text)),
    );
  }

  Widget _field({required bool isEmail}) => FieldLabel(
    label: isEmail ? AuthStrings.email : AuthStrings.phone,
    child: TextFormField(
      controller: controller,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      autocorrect: false,
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.right,
      validator: Validators.login,
      style: AppTextStyles.bodyStrong,
      decoration: InputDecoration(
        suffixIcon: isEmail ? const EmailIcon() : const PhonePrefix(),
      ),
    ),
  );
}
