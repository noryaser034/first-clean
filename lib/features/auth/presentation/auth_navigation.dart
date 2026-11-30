import 'package:first_clean/core/router/routes.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

extension AuthNavigation on BuildContext {
  void openRegister() => push(Routes.register);

  void backToLogin() => canPop() ? pop() : go(Routes.login);
}
