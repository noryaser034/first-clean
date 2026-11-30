import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/features/auth/domain/entities/credentials.dart';
import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:first_clean/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:first_clean/features/auth/presentation/widgets/auth_submit_button.dart';
import 'package:first_clean/features/auth/presentation/widgets/email_field.dart';
import 'package:first_clean/features/auth/presentation/widgets/forgot_password_link.dart';
import 'package:first_clean/features/auth/presentation/widgets/login_password_field.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    context.read<AuthCubit>().login(
      Credentials(email: _email.text.trim(), password: _password.text),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          EmailField(controller: _email),
          const SizedBox(height: AuthDimens.loginFieldGap),
          LoginPasswordField(controller: _password, onSubmitted: _submit),
          const ForgotPasswordLink(),
          AuthSubmitButton(label: AppStrings.login, onPressed: _submit),
        ],
      ),
    );
  }
}
