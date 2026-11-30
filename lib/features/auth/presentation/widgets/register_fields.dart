import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:first_clean/features/auth/presentation/register_controllers.dart';
import 'package:first_clean/features/auth/presentation/widgets/phone_field.dart';
import 'package:first_clean/features/auth/presentation/widgets/register_name_row.dart';
import 'package:first_clean/features/auth/presentation/widgets/register_password_fields.dart';
import 'package:flutter/widgets.dart';

class RegisterFields extends StatelessWidget {
  const RegisterFields({required this.controllers, super.key});

  final RegisterControllers controllers;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RegisterNameRow(
          firstName: controllers.firstName,
          lastName: controllers.lastName,
        ),
        const SizedBox(height: AuthDimens.nameFieldGap),
        PhoneField(controller: controllers.phone),
        const SizedBox(height: AuthDimens.fieldGap),
        RegisterPasswordFields(
          password: controllers.password,
          confirmation: controllers.confirmation,
        ),
      ],
    );
  }
}
