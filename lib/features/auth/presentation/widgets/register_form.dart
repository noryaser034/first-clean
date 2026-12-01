import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/utils/validators.dart';
import 'package:first_clean/core/widgets/app_checkbox_field.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:first_clean/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:first_clean/features/auth/presentation/register_controllers.dart';
import 'package:first_clean/features/auth/presentation/widgets/auth_submit_button.dart';
import 'package:first_clean/features/auth/presentation/widgets/register_fields.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _controllers = RegisterControllers();

  @override
  void dispose() {
    _controllers.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    context.read<AuthCubit>().register(_controllers.registration);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      autovalidateMode: AutovalidateMode.onUserInteractionIfError,
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RegisterFields(controllers: _controllers),
          const SizedBox(height: AppDimens.s18),
          const AppCheckboxField(
            label: AuthStrings.terms,
            validator: Validators.terms,
          ),
          const SizedBox(height: AppDimens.s14),
          AuthSubmitButton(
            label: AuthStrings.createAccount,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
