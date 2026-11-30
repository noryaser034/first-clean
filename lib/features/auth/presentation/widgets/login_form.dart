import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:first_clean/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:first_clean/features/auth/presentation/login_controllers.dart';
import 'package:first_clean/features/auth/presentation/widgets/auth_submit_button.dart';
import 'package:first_clean/features/auth/presentation/widgets/login_field.dart';
import 'package:first_clean/features/auth/presentation/widgets/login_mode_link.dart';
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
  final _controllers = LoginControllers();

  @override
  void dispose() {
    _controllers.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    context.read<AuthCubit>().login(_controllers.credentials);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LoginField(controllers: _controllers),
          LoginModeLink(controllers: _controllers),
          LoginPasswordField(
            controller: _controllers.password,
            onSubmitted: _submit,
          ),
          const SizedBox(height: AuthDimens.loginButtonGap),
          AuthSubmitButton(label: AppStrings.login, onPressed: _submit),
        ],
      ),
    );
  }
}
