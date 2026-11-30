import 'package:first_clean/features/auth/domain/entities/registration.dart';
import 'package:flutter/widgets.dart';

class RegisterControllers {
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final password = TextEditingController();
  final confirmation = TextEditingController();

  Registration get registration => Registration(
    firstName: firstName.text.trim(),
    lastName: lastName.text.trim(),
    email: email.text.trim(),
    phoneNumber: phone.text.trim(),
    password: password.text,
  );

  void dispose() {
    for (final controller in [
      firstName,
      lastName,
      email,
      phone,
      password,
      confirmation,
    ]) {
      controller.dispose();
    }
  }
}
