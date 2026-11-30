import 'package:first_clean/core/utils/phone_number.dart';
import 'package:first_clean/features/auth/domain/entities/registration.dart';
import 'package:flutter/widgets.dart';

class RegisterControllers {
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final phone = TextEditingController();
  final password = TextEditingController();
  final confirmation = TextEditingController();

  Registration get registration => Registration(
    firstName: firstName.text.trim(),
    lastName: lastName.text.trim(),
    phone: PhoneNumber.toLocal(phone.text)!,
    password: password.text,
  );

  void dispose() {
    for (final controller in [
      firstName,
      lastName,
      phone,
      password,
      confirmation,
    ]) {
      controller.dispose();
    }
  }
}
