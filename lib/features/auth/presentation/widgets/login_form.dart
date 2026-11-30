import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/utils/phone_number.dart';
import 'package:first_clean/features/auth/domain/entities/credentials.dart';
import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:first_clean/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:first_clean/features/auth/presentation/widgets/auth_submit_button.dart';
import 'package:first_clean/features/auth/presentation/widgets/login_password_field.dart';
import 'package:first_clean/features/auth/presentation/widgets/phone_field.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _phone = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _phone.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    context.read<AuthCubit>().login(
      Credentials(
        phone: PhoneNumber.toLocal(_phone.text)!,
        password: _password.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          PhoneField(controller: _phone),
          const SizedBox(height: AuthDimens.loginFieldGap),
          LoginPasswordField(controller: _password, onSubmitted: _submit),
          const SizedBox(height: AppDimens.s24),
          AuthSubmitButton(label: AppStrings.login, onPressed: _submit),
        ],
      ),
    );
  }
}
