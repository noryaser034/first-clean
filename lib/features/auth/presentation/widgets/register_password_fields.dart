import 'package:first_clean/core/utils/validators.dart';
import 'package:first_clean/core/widgets/password_field.dart';
import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:flutter/material.dart';

class RegisterPasswordFields extends StatelessWidget {
  const RegisterPasswordFields({
    required this.password,
    required this.confirmation,
    super.key,
  });

  final TextEditingController password;
  final TextEditingController confirmation;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AuthDimens.registerFieldGap,
      children: [
        PasswordField(
          label: AuthStrings.password,
          hint: AuthStrings.passwordHint,
          controller: password,
          textInputAction: TextInputAction.next,
          validator: Validators.newPassword,
        ),
        PasswordField(
          label: AuthStrings.confirmPassword,
          hint: AuthStrings.passwordHint,
          controller: confirmation,
          textInputAction: TextInputAction.done,
          validator: (value) => Validators.confirmation(value, password.text),
        ),
      ],
    );
  }
}
