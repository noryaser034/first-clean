import 'package:first_clean/core/utils/validators.dart';
import 'package:first_clean/core/widgets/app_text_field.dart';
import 'package:first_clean/core/widgets/half_width_row.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:flutter/material.dart';

class RegisterNameRow extends StatelessWidget {
  const RegisterNameRow({
    required this.firstName,
    required this.lastName,
    super.key,
  });

  final TextEditingController firstName;
  final TextEditingController lastName;

  @override
  Widget build(BuildContext context) {
    return HalfWidthRow(
      start: AppTextField(
        label: AuthStrings.firstName,
        controller: firstName,
        textInputAction: TextInputAction.next,
        validator: Validators.firstName,
      ),
      end: AppTextField(
        label: AuthStrings.lastName,
        controller: lastName,
        textInputAction: TextInputAction.next,
        validator: Validators.lastName,
      ),
    );
  }
}
