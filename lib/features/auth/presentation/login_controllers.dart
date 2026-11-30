import 'package:first_clean/core/utils/login_id.dart';
import 'package:first_clean/features/auth/domain/entities/credentials.dart';
import 'package:first_clean/features/auth/presentation/login_mode.dart';
import 'package:flutter/widgets.dart';

class LoginControllers {
  LoginControllers() {
    login.addListener(_detectEmail);
  }

  final login = TextEditingController();
  final password = TextEditingController();
  final loginFocus = FocusNode();
  final loginKey = GlobalKey<FormFieldState<String>>();
  final mode = ValueNotifier(LoginMode.phone);

  Credentials get credentials => Credentials(
    login: LoginId.normalize(login.text)!,
    password: password.text,
  );

  void toggleMode() {
    loginKey.currentState?.reset();
    loginFocus.unfocus();
    mode.value = mode.value == LoginMode.phone
        ? LoginMode.email
        : LoginMode.phone;
    WidgetsBinding.instance.addPostFrameCallback((_) => _focusLogin());
  }

  void _focusLogin() {
    if (loginKey.currentState != null) loginFocus.requestFocus();
  }

  void _detectEmail() {
    if (LoginId.isEmail(login.text)) mode.value = LoginMode.email;
  }

  void dispose() {
    login.dispose();
    password.dispose();
    loginFocus.dispose();
    mode.dispose();
  }
}
