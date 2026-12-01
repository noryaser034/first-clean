import 'package:first_clean/core/utils/phone_number.dart';
import 'package:first_clean/features/auth/domain/entities/credentials.dart';
import 'package:flutter/widgets.dart';

class LoginControllers {
  final phone = TextEditingController();
  final password = TextEditingController();

  Credentials get credentials => Credentials(
    login: PhoneNumber.toLocal(phone.text)!,
    password: password.text,
  );

  void dispose() {
    phone.dispose();
    password.dispose();
  }
}
